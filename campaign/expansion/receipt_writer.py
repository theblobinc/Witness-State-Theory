#!/usr/bin/env python3
"""Drop-in receipt writer for lab receipt-writer rollout (Tier 0a/0d, WST Expansion).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.

A lab's receipt writer calls this at its next receipt write instead of
hand-rolling a stamp:

  receipt_writer.py write --lab prize --run-id 925 \
      --ledger DIR/<lab>.jsonl --input-file STATE.md [--input-file ...] \
      --receipt-out receipt.json [--git-sha X] [--extra k=v ...]

It computes input_hash = sha256 over the concatenated input files (in the
order given), builds the Tier 0a stamp, appends the full receipt to the
per-lab JSONL ledger, writes the receipt JSON, then runs the stale-carrier
check against the previous ledger entry for that lab.

Exit codes: 0 ok (receipt written, no fault), 2 STALE-CARRIER FAULT
(receipt still written and ledgered -- the fault must be visible, not
hidden), 3 malformed usage / unreadable input.
Self-test: receipt_writer.py selftest  (uses a temp dir; touches no lab data)
"""
import argparse, hashlib, json, os, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stale_carrier import stamp, check, SCHEMA_VERSION

def hash_inputs(paths):
    h = hashlib.sha256()
    for p in paths:
        with open(p, "rb") as f:
            for chunk in iter(lambda: f.read(1 << 20), b""):
                h.update(chunk)
    return h.hexdigest()

def read_ledger(path):
    if not os.path.exists(path):
        return []
    out = []
    with open(path) as f:
        for line in f:
            line = line.strip()
            if line:
                out.append(json.loads(line))
    return out

def write_receipt(lab, run_id, ledger, input_files, receipt_out, git_sha="unknown", extra=None, timestamp=None):
    ih = hash_inputs(input_files)
    st = stamp(lab, run_id, ih, git_sha, timestamp=timestamp)
    receipt = {"lab": lab, "stamp": st, "input_files": list(input_files)}
    if extra:
        receipt.update(extra)
    prev = read_ledger(ledger)
    prev_stamps = [r.get("stamp", r) for r in prev if r.get("stamp", r).get("lab") == lab]
    os.makedirs(os.path.dirname(os.path.abspath(ledger)), exist_ok=True)
    with open(ledger, "a") as f:
        f.write(json.dumps(receipt) + "\n")
    if receipt_out:
        with open(receipt_out, "w") as f:
            json.dump(receipt, f, indent=1)
    if prev_stamps:
        code, msgs = check(prev_stamps + [st])
        for m in msgs:
            print(m)
        return code
    print(f"OK: first ledgered receipt for lab={lab} run={run_id} input_hash={ih[:12]}...")
    return 0

def selftest():
    with tempfile.TemporaryDirectory() as d:
        inp = os.path.join(d, "in.txt")
        with open(inp, "w") as f: f.write("v1")
        led = os.path.join(d, "prize.jsonl"); out = os.path.join(d, "r.json")
        # run 925 fresh -> 0
        assert write_receipt("prize", 925, led, [inp], out) == 0
        # run 926, same input but FRESH timestamp -> plateau, not a fault -> 0
        assert write_receipt("prize", 926, led, [inp], out, timestamp="2026-12-25T11:00:01.000Z") == 0
        # simulate frozen carrier: forge a receipt whose stamp copies run 926's
        rows = read_ledger(led)
        frozen_stamp = dict(rows[-1]["stamp"]); frozen_stamp["monotonic_run_id"] = 927
        code, msgs = check([r["stamp"] for r in rows] + [frozen_stamp])
        assert code == 2 and "STALE-CARRIER FAULT" in msgs[0], msgs
        # changed input -> 0
        with open(inp, "w") as f: f.write("v2")
        assert write_receipt("prize", 928, led, [inp], out) == 0
        print("selftest PASS: fresh rc0, same-input/fresh-ts plateau rc0, forged frozen stamp rc2, changed-input rc0")
    return 0

def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    w = sub.add_parser("write")
    w.add_argument("--lab", required=True); w.add_argument("--run-id", required=True, type=int)
    w.add_argument("--ledger", required=True); w.add_argument("--input-file", action="append", required=True)
    w.add_argument("--receipt-out"); w.add_argument("--git-sha", default="unknown")
    w.add_argument("--extra", action="append", default=[])
    sub.add_parser("selftest")
    a = ap.parse_args()
    if a.cmd == "selftest":
        return selftest()
    extra = {}
    for kv in a.extra:
        if "=" not in kv: print(f"malformed --extra {kv!r} (want k=v)"); return 3
        k, v = kv.split("=", 1); extra[k] = v
    try:
        return write_receipt(a.lab, a.run_id, a.ledger, a.input_file, a.receipt_out, a.git_sha, extra)
    except (OSError, json.JSONDecodeError) as e:
        print(f"ERROR: {e}"); return 3

if __name__ == "__main__":
    sys.exit(main())
