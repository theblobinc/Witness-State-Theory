import json, sys
sys.path.insert(0, "src")
from aut_sl2census import analyse531

EXPECTED = {"brute": {"2": 24, "3": 24}, "conj": {"2": 6, "3": 24, "5": 120, "7": 336}, "iso_maps_p2": 24, "explicit_iso_ok": True, "summary": {"records": 7, "brute_p2": 24, "brute_p3": 24, "conj_p2": 6, "conj_p3": 24, "conj_p5": 120, "conj_p7": 336, "extra_p2": 18, "iso_maps_p2": 24, "explicit_iso_ok": 1}}
fails = 0
got = analyse531()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
