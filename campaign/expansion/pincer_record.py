#!/usr/bin/env python3
"""PincerRecord (Tier 1, structural #2).

Standard two-sided squeeze record:
  {claim_id, lab, lower_witness, upper_obstruction, gap_metric, stamp}
- lower_witness: {kind, value (int/str exact), provenance} — a constructed
  object attaining the lower side.
- upper_obstruction: {kind, value, provenance} — a certified bound/obstruction
  on the upper side.
- gap_metric: computed, never asserted: gap = upper - lower (exact ints when
  both values are ints), relative_gap = gap/upper when upper > 0.
Consumers: Collatz two-sided S_k squeeze; Prize incumbent vs per-puzzle
lower bounds (true optimality gap). A record whose gap is 0 is CLOSED;
gap < 0 is INVALID (sides crossed — a fault, not a result).

Usage: pincer_record.py --self-test | --check RECORD.json
Exit: 0 valid, 2 invalid/crossed, 3 unreadable.
MIT, (c) Us.
"""
import json, sys
from pathlib import Path

REQUIRED = ("claim_id", "lab", "lower_witness", "upper_obstruction")

def validate(rec):
    errs = [f"missing {k}" for k in REQUIRED if k not in rec]
    if errs:
        return errs, None
    for side in ("lower_witness", "upper_obstruction"):
        w = rec[side]
        if not isinstance(w, dict) or "kind" not in w or "value" not in w or "provenance" not in w:
            return [f"{side} must carry kind/value/provenance"], None
    lo, hi = rec["lower_witness"]["value"], rec["upper_obstruction"]["value"]
    gap = None
    if isinstance(lo, int) and isinstance(hi, int):
        gap = {"gap": hi - lo, "closed": hi == lo,
               "relative_gap": (hi - lo) / hi if hi > 0 else None}
        if hi < lo:
            return ["sides crossed: upper < lower"], gap
    return [], gap

def self_test():
    rec = {"claim_id": "PRIZE-INCUMBENT-GAP-DEMO", "lab": "prize",
           "lower_witness": {"kind": "per-puzzle lower bound sum", "value": 200000, "provenance": "demo"},
           "upper_obstruction": {"kind": "incumbent total", "value": 228691, "provenance": "Prize lab state Dec 25, 2026 (frozen receipt, run 903)"}}
    errs, gap = validate(rec)
    assert not errs and gap["gap"] == 28691 and not gap["closed"], (errs, gap)
    closed = dict(rec); closed["upper_obstruction"] = dict(rec["upper_obstruction"], value=200000)
    errs, gap = validate(closed); assert not errs and gap["closed"], (errs, gap)
    crossed = dict(rec); crossed["lower_witness"] = dict(rec["lower_witness"], value=300000)
    errs, gap = validate(crossed); assert errs, (errs, gap)
    print("self-test PASS: gap=28691 open, gap=0 closed, crossed rejected")
    return 0

if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    if "--check" in sys.argv:
        try:
            rec = json.loads(Path(sys.argv[sys.argv.index("--check") + 1]).read_text())
        except Exception as e:
            print(f"unreadable: {e}"); sys.exit(3)
        errs, gap = validate(rec)
        if errs:
            print("INVALID:", "; ".join(errs)); sys.exit(2)
        print("valid; gap_metric:", json.dumps(gap)); sys.exit(0)
    print("usage: pincer_record.py --self-test | --check RECORD.json"); sys.exit(3)
