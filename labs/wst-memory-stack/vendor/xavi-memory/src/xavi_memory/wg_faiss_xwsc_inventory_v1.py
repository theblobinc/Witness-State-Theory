# SPDX-License-Identifier: MIT
"""Bounded peer inventory transcript. Authentication is delegated to existing
transport authority; no self-issued trust or implicit admission.
"""
import json
from .wg_faiss_v1 import _canon
from .wg_faiss_xwsc_reference_v1 import _ref

VERSION = "1.0.0"
SCHEMA = "xavi-memory/xwsc-peer-inventory/v1"
MAX_IDS = 256
MAX_WIRE = 65536
MAX_TTL = 300

def _context(peer,session,challenge,archive):
    if not all(_ref(x) for x in (peer,session,challenge)):
        raise ValueError("inventory_context")
    return dict(schema=SCHEMA,peer_ref=peer,session_ref=session,challenge_ref=challenge,
                scope_ref=archive.scope_ref,space_ref=archive.space_ref,
                descriptor_ref=archive.descriptor_ref)

def _time(issued,expires,now):
    if any(type(x) is not int or x<0 for x in (issued,expires,now)):
        raise ValueError("inventory_clock")
    if not issued<=now<expires or not 0<expires-issued<=MAX_TTL:
        raise ValueError("inventory_expired")

def build_inventory(*,archive,locators,peer,session,challenge,now,ttl=60):
    """Returns canonical bytes to be signed by the existing peer authority."""
    ctx=_context(peer,session,challenge,archive)
    if type(now) is not int or type(ttl) is not int:
        raise ValueError("inventory_clock")
    _time(now,now+ttl,now)
    ids=sorted(archive.inventory(locators))
    if len(ids)>MAX_IDS or not all(_ref(x) for x in ids):
        raise ValueError("inventory_ids")
    raw=_canon(dict(ctx,issued_at=now,expires_at=now+ttl,reference_ids=ids))
    if len(raw)>MAX_WIRE: raise ValueError("inventory_wire_budget")
    return raw

def verify_inventory(raw,proof,*,archive,peer,session,challenge,now,verify_peer):
    """Require externally authenticated peer transcript and expected context.
    verify_peer(peer, canonical_bytes, proof) must validate against the pinned
    peer authority. Caller owns one-use challenge consumption and session
    lifecycle. The returned IDs are availability hints, not witness authority.
    """
    ctx=_context(peer,session,challenge,archive)
    if type(raw) is not bytes or not 0<len(raw)<=MAX_WIRE or not callable(verify_peer):
        raise ValueError("inventory_wire_or_verifier")
    try:
        data=json.loads(raw)
    except (UnicodeError,ValueError,RecursionError) as exc:
        raise ValueError("inventory_json") from exc
    if (type(data) is not dict or set(data)!=set(ctx)|{"issued_at","expires_at","reference_ids"}
        or any(data.get(k)!=v for k,v in ctx.items())):
        raise ValueError("inventory_binding")
    _time(data["issued_at"],data["expires_at"],now)
    ids=data["reference_ids"]
    if (type(ids) is not list or len(ids)>MAX_IDS or not all(_ref(x) for x in ids)
        or ids!=sorted(set(ids)) or _canon(data)!=raw):
        raise ValueError("inventory_canonical")
    if verify_peer(peer,raw,proof) is not True:
        raise ValueError("inventory_authentication")
    return frozenset(ids)
