import json, sys
sys.path.insert(0, "src")
from centroid_census import analyse533

EXPECTED = {"sl2_cent": {"2": 3, "3": 1, "5": 1, "7": 1}, "h3_cent": {"2": 3, "3": 3, "5": 3, "7": 3}, "aut_h3": {"2": 24, "3": 432}, "summary": {"records": 9, "sl2_cent_p2": 3, "sl2_cent_odd": 1, "h3_cent_all": 3, "agree_p2": 1, "disagree_odd": 1, "aut_h3_p2": 24, "aut_h3_p3": 432, "formula_p2_ok": 1, "formula_p3_ok": 1}}
fails = 0
got = analyse533()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
