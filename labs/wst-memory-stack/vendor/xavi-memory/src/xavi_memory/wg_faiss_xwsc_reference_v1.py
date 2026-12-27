# SPDX-License-Identifier: MIT
"""XWSC reference discovery, not witness admission or peer authentication.

The caller supplies a scope-bound, authenticated peer inventory and an archive
resolver. FAISS results are candidate hints, never reference authority.
"""
from dataclasses import dataclass
from hashlib import shake_256
import re
import json

from .wg_representation_space_v1 import validate

VERSION = "1.0.2"
_REF = re.compile(r"shake256-512:[a-f0-9]{128}\Z")
MAX_RAW = 32 * 1024 * 1024
MAX_DESCRIPTOR = 4096

def _ref(value):
    return isinstance(value, str) and _REF.fullmatch(value) is not None

@dataclass(frozen=True)
class Reference:
    scope_ref: str
    space_ref: str
    object_ref: str
    witness_ref: str
    descriptor: bytes
    raw: bytes

    def identity(self):
        fields = (self.scope_ref, self.space_ref, self.object_ref, self.witness_ref)
        if not all(_ref(v) for v in fields):
            raise ValueError("reference_identity_fields")
        if type(self.descriptor) is not bytes or not 0 < len(self.descriptor) <= MAX_DESCRIPTOR:
            raise ValueError("reference_descriptor")
        if type(self.raw) is not bytes or not 0 < len(self.raw) <= MAX_RAW:
            raise ValueError("reference_bytes")
        h = shake_256(b"XAVI/WSC/EXACT-REFERENCE/v1" + bytes([0]))
        for part in (*[v.encode("ascii") for v in fields], self.descriptor, self.raw):
            h.update(len(part).to_bytes(8, "big"))
            h.update(part)
        return "shake256-512:" + h.hexdigest(64)

@dataclass(frozen=True)
class Selection:
    payload: object
    reference_id: str | None = None
    object_ref: str | None = None
    witness_ref: str | None = None

def select_reference(*, index, transport, space, vector, raw, descriptor,
                     scope_ref, peer_reference_ids, resolve, k=4,
                     reference_wire_overhead=512, max_reference_bytes=64*1024*1024,
                     row_bytes=0, element_width=0, integer_values=False,
                     signed_integer=False):
    """Pick a reference only when total estimated wire cost beats checkpoint.

    resolve(object_ref, witness_ref, expected_bytes) must return a Reference
    from a caller-authorized archive or None. It must bound reads to the
    requested length. peer_reference_ids must come from an authenticated
    inventory for this scope/session; this function does not authenticate it.
    """
    from xavi_wsc import inspect
    s = validate(space)
    if not _ref(scope_ref) or type(peer_reference_ids) is not frozenset:
        raise ValueError("scope_or_peer_inventory")
    if len(peer_reference_ids) > 65536 or any(not _ref(v) for v in peer_reference_ids):
        raise ValueError("peer_inventory_budget")
    if type(k) is not int or not 1 <= k <= 16:
        raise ValueError("candidate_budget")
    if type(reference_wire_overhead) is not int or not 0 <= reference_wire_overhead <= 4096:
        raise ValueError("reference_wire_overhead")
    if type(max_reference_bytes) is not int or not 0 <= max_reference_bytes <= 64*1024*1024:
        raise ValueError("reference_byte_budget")
    opts = dict(descriptor=descriptor, row_bytes=row_bytes, element_width=element_width,
                integer_values=integer_values, signed_integer=signed_integer)
    baseline = transport.pack(raw, **opts)
    best = Selection(baseline)
    if not transport.references or not peer_reference_ids or not raw:
        return best
    if len(raw) > max_reference_bytes or len(raw) < transport.min_bytes:
        return best
    try:
        hits = index.search(s, vector, k=k)
    except (ValueError, KeyError, OSError):
        return best
    if (type(hits) is not dict or hits.get("schema") != "xavi-wg/multi-space-candidates/v2"
        or hits.get("space_ref") != s["space_ref"]
        or hits.get("namespace") != index.namespace or hits.get("split") != index.split
        or type(hits.get("candidates")) is not list or len(hits["candidates"]) > k):
        return best
    remaining = max_reference_bytes
    best_cost = len(baseline.data)
    seen = set()
    for hit in hits["candidates"]:
        if remaining < len(raw):
            break
        if type(hit) is not dict:
            continue
        obj, wit = hit.get("object_ref"), hit.get("witness_ref")
        if not _ref(obj) or not _ref(wit) or (obj, wit) in seen:
            continue
        seen.add((obj, wit))
        remaining -= len(raw)
        try:
            ref = resolve(obj, wit, len(raw))
            if not isinstance(ref, Reference):
                continue
            if (ref.scope_ref != scope_ref or ref.space_ref != s["space_ref"]
                or ref.object_ref != obj or ref.witness_ref != wit
                or ref.descriptor != descriptor or type(ref.raw) is not bytes
                or len(ref.raw) != len(raw)):
                continue
            identity = ref.identity()
            if identity not in peer_reference_ids:
                continue
            p = transport.pack(raw, reference=ref.raw, **opts)
            if p.codec == "none" or not inspect(p.data)["has_reference"]:
                continue
            locator_bytes = len(json.dumps({"reference_id":identity,"object_ref":obj,"witness_ref":wit}, separators=(",",":")).encode("ascii"))
            cost = len(p.data) + max(reference_wire_overhead, locator_bytes)
            if cost + transport.min_savings <= best_cost:
                best = Selection(p, identity, obj, wit)
                best_cost = cost
        except (OSError, ValueError, KeyError, TypeError):
            continue
    return best



def unpack_selection(selection, *, transport, space, descriptor, scope_ref, resolve):
    """Reconstruct on the receiving peer using its own scoped archive.

    Missing or mismatched reference is a hard error; the caller must request
    an independent retransmission. The enclosing authenticated transport
    must bind the reference ID and record identity fields to the exchange.
    """
    from xavi_wsc import inspect
    from xavi_wsc.transport import Payload, CAPABILITY
    s = validate(space)
    if not isinstance(selection, Selection) or not _ref(scope_ref):
        raise ValueError("selection_or_scope")
    if selection.reference_id is None:
        if selection.object_ref is not None or selection.witness_ref is not None:
            raise ValueError("unexpected_reference_metadata")
        return transport.unpack(selection.payload, descriptor=descriptor)
    if not transport.references or not all(_ref(v) for v in (
        selection.reference_id, selection.object_ref, selection.witness_ref)):
        raise ValueError("reference_not_negotiated")
    p = selection.payload
    if (not isinstance(p, Payload) or type(p.data) is not bytes
        or type(p.raw_bytes) is not int or not 0 < p.raw_bytes <= transport.max_raw
        or len(p.data) >= p.raw_bytes or p.codec != CAPABILITY
        or not inspect(p.data)["has_reference"]):
        raise ValueError("reference_frame_required")
    ref = resolve(selection.object_ref, selection.witness_ref, p.raw_bytes)
    if (not isinstance(ref, Reference) or ref.scope_ref != scope_ref
        or ref.space_ref != s["space_ref"] or ref.object_ref != selection.object_ref
        or ref.witness_ref != selection.witness_ref or ref.descriptor != descriptor
        or type(ref.raw) is not bytes or len(ref.raw) != p.raw_bytes
        or ref.identity() != selection.reference_id):
        raise ValueError("exact_reference_unavailable")
    return transport.unpack(p, descriptor=descriptor, reference=ref.raw)
