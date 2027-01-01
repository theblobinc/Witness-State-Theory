"""WCAS work-order admission and receipt contract; no executor or queue."""
from __future__ import annotations
from dataclasses import dataclass
from hashlib import sha256
from typing import Callable, Mapping, Protocol
import json
import re

SCHEMA = "wcas-work-order-v1"
RECEIPT_SCHEMA = "wcas-work-order-receipt-v1"
ID = re.compile(r"[a-zA-Z0-9][a-zA-Z0-9_.-]{0,95}\Z")
HEX = re.compile(r"[0-9a-f]{64}\Z")
TARGETS = {"prod3", "vm1"}
KINDS = {"LAB_TEST", "API_REQUEST"}
STATUS = {"UNQUALIFIED", "SMOKE_QUALIFIED", "INSTRUMENT_ADOPTED"}

class ContractError(ValueError): pass

def canonical(obj) -> bytes:
    """Single wire serialization; integers only; no aliases, NaN, floats."""
    def check(x, depth=0):
        if depth > 24: raise ContractError("JSON too deep")
        if x is None or type(x) in (bool, str): return
        if type(x) is int:
            if abs(x) >= 2**53: raise ContractError("integer exceeds portable range; use decimal string")
            return
        if type(x) is list:
            for y in x: check(y, depth+1)
            return
        if type(x) is dict:
            for k, y in x.items():
                if type(k) is not str: raise ContractError("non-string key")
                check(y, depth+1)
            return
        raise ContractError("unsupported wire type")
    check(obj)
    try:
        data = json.dumps(obj, sort_keys=True, ensure_ascii=True, separators=(",",":"), allow_nan=False).encode("ascii")
    except (ValueError, UnicodeError, RecursionError) as exc:
        raise ContractError("invalid wire JSON") from exc
    if len(data) > 262144: raise ContractError("JSON too large")
    return data

def decode_wire(data: bytes):
    """API route parser: reject duplicate keys before a work order is admitted."""
    if type(data) is not bytes or len(data) > 262144: raise ContractError("invalid wire size")
    def pairs(items):
        obj = {}
        for k, v in items:
            if k in obj: raise ContractError("duplicate key")
            obj[k] = v
        return obj
    try:
        obj = json.loads(data.decode("utf-8"), object_pairs_hook=pairs)
        canonical(obj)
    except (ValueError, UnicodeError, RecursionError) as exc:
        raise ContractError("invalid wire JSON") from exc
    return obj

def digest(obj) -> str: return sha256(canonical(obj)).hexdigest()
def name(x, label):
    if type(x) is not str or not ID.fullmatch(x): raise ContractError("invalid "+label)
    return x
def fields(x, exact):
    if type(x) is not dict or set(x) != set(exact): raise ContractError("unexpected or missing fields")

@dataclass(frozen=True)
class Instrument:
    provenance: str
    verifier_version: str
    license: str
    status: str
    kinds: frozenset[str]
    targets: frozenset[str]
    sandbox: str
    validate: Callable[[dict], None]
    smoke_validate: Callable[[dict], None]
    verify: Callable[[dict, bytes], bool]
    smoke_verify: Callable[[dict, bytes], bool]

@dataclass(frozen=True)
class Ack:
    work_id: str
    order_hash: str
    receipt_path: str
    created: bool

class ExistingQueue(Protocol):
    def get(self, key: str) -> bytes | None:
        """Read immutable existing order; None if absent."""
    def put_if_absent(self, key: str, canonical_order: bytes) -> tuple[bytes, bool]:
        """Single durable transaction in EXISTING queue.
        Return immutable stored order and created flag. No dispatch twice.
        Key is scoped to authenticated requester's stable identity.
        Unique index/atomic reservation required; no check-then-insert.
        """

def admit(req: dict, *, principal: str, registry: Mapping[str, Instrument], queue: ExistingQueue) -> Ack:
    fields(req, {"work_id","kind","instrument","payload","target","smoke"})
    if type(principal) is not str or not principal or len(principal) > 512:
        raise ContractError("invalid authenticated principal")
    wid = name(req["work_id"], "work id")
    instid = name(req["instrument"], "instrument")
    if type(req["kind"]) is not str or req["kind"] not in KINDS: raise ContractError("invalid request kind")
    if type(req["target"]) is not str or req["target"] not in TARGETS: raise ContractError("invalid backend")
    if type(req["smoke"]) is not bool: raise ContractError("smoke must be boolean")
    if type(req["payload"]) is not dict: raise ContractError("payload must be object")
    payload = json.loads(canonical(req["payload"]))
    key = digest([principal, wid])
    intent = {"work_id": wid, "requester": principal, "kind": req["kind"],
              "instrument": instid, "payload": payload, "target": req["target"], "smoke": req["smoke"]}
    existing = queue.get(key)
    if existing is not None:
        return acknowledge(existing, digest(intent), wid, False)
    try: inst = registry[instid]
    except KeyError as exc: raise ContractError("unknown instrument") from exc
    if inst.status not in STATUS or req["kind"] not in inst.kinds or req["target"] not in inst.targets:
        raise ContractError("instrument policy mismatch")
    if req["smoke"]:
        if req["kind"] != "LAB_TEST" or inst.sandbox != "ephemeral-no-network":
            raise ContractError("unqualified smoke limited to isolated lab tests")
        inst.smoke_validate(json.loads(canonical(payload)))
    else:
        if inst.status != "INSTRUMENT_ADOPTED": raise ContractError("instrument not adopted")
        inst.validate(json.loads(canonical(payload)))
    # Receipt paths, verifier and payload hash are server-owned; never accept arbitrary filesystem paths.
    receipt_path = "wcas-receipts/" + key + ".json"
    order = {**intent, "schema": SCHEMA, "payload_hash": digest(payload),
             "intent_hash": digest(intent), "receipt_path": receipt_path,
             "verdict_condition": "registered-smoke-verifier" if req["smoke"] else "registered-instrument-verifier",
             "instrument_provenance": inst.provenance, "verifier_version": inst.verifier_version, "instrument_license": inst.license,
             "instrument_status": inst.status, "sandbox": inst.sandbox}
    stored, created = queue.put_if_absent(key, canonical(order))
    return acknowledge(stored, order["intent_hash"], wid, created)

def acknowledge(stored, intent_hash, wid, created):
    old = json.loads(stored)
    # The same intent remains idempotent if registry metadata changes after admission.
    if canonical(old) != stored or old.get("schema") != SCHEMA: raise ContractError("corrupt stored order")
    if old.get("intent_hash") != intent_hash:
        raise ContractError("work_id collision: distinct operation")
    return Ack(wid, sha256(stored).hexdigest(), old["receipt_path"], created)

def reflect(order_wire: bytes, receipt: dict, *, output: bytes, authenticated_backend: str, active_attempt: str,
            registry: Mapping[str, Instrument]) -> bool:
    """Called by reflector; never trusts a worker-provided verdict. Read output from receipt store."""
    fields(receipt, {"schema","order_hash","backend","attempt","exit_code","output_hash","timed_out"})
    order = json.loads(order_wire)
    if canonical(order) != order_wire or order.get("schema") != SCHEMA: raise ContractError("bad order")
    if receipt["schema"] != RECEIPT_SCHEMA or receipt["order_hash"] != sha256(order_wire).hexdigest():
        raise ContractError("receipt does not bind order")
    if authenticated_backend not in TARGETS or authenticated_backend != order["target"] or receipt["backend"] != authenticated_backend:
        raise ContractError("wrong backend")
    name(receipt["attempt"], "attempt id")
    if receipt["attempt"] != name(active_attempt, "leased attempt id"):
        raise ContractError("receipt does not bind active attempt")
    if type(receipt["exit_code"]) is not int or type(receipt["timed_out"]) is not bool:
        raise ContractError("invalid receipt status")
    if type(receipt["output_hash"]) is not str or not HEX.fullmatch(receipt["output_hash"]) or sha256(output).hexdigest() != receipt["output_hash"]:
        raise ContractError("output hash mismatch")
    if receipt["exit_code"] != 0 or receipt["timed_out"]: return False
    try: inst = registry[order["instrument"]]
    except KeyError as exc: raise ContractError("instrument withdrawn") from exc
    if (inst.provenance != order["instrument_provenance"] or inst.verifier_version != order["verifier_version"] or inst.license != order["instrument_license"] or
        inst.sandbox != order["sandbox"] or order["target"] not in inst.targets or order["kind"] not in inst.kinds):
        raise ContractError("instrument metadata changed; requalification required")
    if not order["smoke"] and inst.status != "INSTRUMENT_ADOPTED": raise ContractError("instrument no longer adopted")
    verify = inst.smoke_verify if order["smoke"] else inst.verify
    # Smoke success is not automatic promotion or user operation success.
    return verify(order["payload"], output) is True
