import json, sys
sys.path.insert(0, "src")
from der_census import analyse532

EXPECTED = {"sl2_der": {"2": 6, "3": 3, "5": 3, "7": 3}, "sl2_inner": {"2": 2, "3": 3, "5": 3, "7": 3}, "h3_der": {"2": 6, "3": 6, "5": 6, "7": 6}, "h3_inner": {"2": 2, "3": 2, "5": 2, "7": 2}, "outer_flat": [1, 0, 0, 0, 1, 0, 0, 0, 0], "summary": {"records": 9, "sl2_der_p2": 6, "sl2_der_p3": 3, "sl2_der_p5": 3, "sl2_der_p7": 3, "sl2_inner_p2": 2, "sl2_outer_p2": 4, "sl2_outer_odd": 0, "h3_der_all": 6, "h3_inner_all": 2, "h3_outer_all": 4, "agree_p2": 1, "outer_explicit_ok": 1, "outer_flat": [1, 0, 0, 0, 1, 0, 0, 0, 0]}}
fails = 0
got = analyse532()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
