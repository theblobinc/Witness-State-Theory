#!/usr/bin/env python3
"""Stale-Carrier receipt stamping + fault detection (Tier 0a, WST Expansion Programme).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.

Every lab receipt SHOULD carry a stamp:
  {git_sha, schema_version, monotonic_run_id, input_hash, timestamp_utc}
Fault rule: a run whose monotonic_run_id ADVANCES while timestamp_utc AND
input_hash are BOTH identical to the previous receipt for the same lab
raises a Stale-Carrier Fault (the carrier is replaying a frozen receipt --
the Prize fleet-receipt freeze since run 903 and the Projection step-594
stale engine are the live examples this exists to catch).

Usage:
  stale_carrier.py stamp --lab prize --run-id 925 --input-hash <hex> [--git-sha X] [--schema 1]
  stale_carrier.py check RECEIPT.json [OLDER_RECEIPT.json ...]   # newest first or any order
  stale_carrier.py selftest
Exit codes: 0 ok, 2 STALE-CARRIER FAULT, 3 malformed/missing stamp fields.
"""
import argparse, hashlib, json, sys, datetime

SCHEMA_VERSION = "1"
REQUIRED = ("git_sha", "schema_version", "monotonic_run_id", "input_hash", "timestamp_utc")

def now_iso():
    # Millisecond resolution (2026-12-25 rollout fix): second resolution made
    # two fast consecutive writes share a timestamp and false-trigger the fault.
    return datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%f")[:-3] + "Z"

def stamp(lab, run_id, input_hash, git_sha="unknown", timestamp=None):
    return {"lab": lab, "git_sha": git_sha, "schema_version": SCHEMA_VERSION,
            "monotonic_run_id": int(run_id), "input_hash": input_hash,
            "timestamp_utc": timestamp or now_iso()}

def input_hash_of(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def check(receipts):
    """receipts: list of dicts for ONE lab. Returns (status, messages)."""
    msgs = []
    for r in receipts:
        missing = [k for k in REQUIRED if k not in r]
        if missing:
            return 3, [f"MALFORMED stamp (lab={r.get('lab','?')} run={r.get('monotonic_run_id','?')}): missing {missing}"]
    rs = sorted(receipts, key=lambda r: r["monotonic_run_id"])
    for prev, cur in zip(rs, rs[1:]):
        if cur["monotonic_run_id"] > prev["monotonic_run_id"] and \
           cur["timestamp_utc"] == prev["timestamp_utc"] and \
           cur["input_hash"] == prev["input_hash"]:
            msgs.append(f"STALE-CARRIER FAULT lab={cur.get('lab')} run {prev['monotonic_run_id']}->{cur['monotonic_run_id']}: "
                        f"run_id advanced but timestamp_utc and input_hash are identical (frozen carrier).")
    if msgs:
        return 2, msgs
    return 0, [f"OK: {len(rs)} receipt(s), no stale-carrier fault."]

def selftest():
    base = stamp("prize", 903, "abc123")
    frozen = dict(base); frozen["monotonic_run_id"] = 924  # frozen receipt replayed
    code, msgs = check([base, frozen])
    assert code == 2 and "STALE-CARRIER FAULT" in msgs[0], msgs
    fresh = stamp("prize", 925, "def456")
    code, msgs = check([base, fresh])
    assert code == 0, msgs
    code, msgs = check([{"lab": "x"}])
    assert code == 3, msgs
    print("selftest PASS: frozen-carrier detected (903->924 identical stamp), fresh receipt OK, malformed stamp rc=3")
    return 0

def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("stamp"); s.add_argument("--lab", required=True); s.add_argument("--run-id", required=True, type=int)
    s.add_argument("--input-hash", required=True); s.add_argument("--git-sha", default="unknown"); s.add_argument("--schema", default=SCHEMA_VERSION)
    c = sub.add_parser("check"); c.add_argument("files", nargs="+")
    sub.add_parser("selftest")
    sub.add_parser("hash"); 
    a = ap.parse_args()
    if a.cmd == "selftest":
        return selftest()
    if a.cmd == "stamp":
        print(json.dumps(stamp(a.lab, a.run_id, a.input_hash, a.git_sha), indent=1)); return 0
    if a.cmd == "check":
        receipts = [json.load(open(f)) for f in a.files]
        # accept either a bare stamp or a receipt dict containing a "stamp" object
        receipts = [r.get("stamp", r) for r in receipts]
        code, msgs = check(receipts)
        for m in msgs: print(m)
        return code
    return 1

if __name__ == "__main__":
    sys.exit(main())
