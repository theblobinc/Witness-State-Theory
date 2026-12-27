import json, sys
sys.path.insert(0, "src")
from h2_census import analyse534

EXPECTED = {"sl2_h2": {"2": [3, 1, 2], "3": [3, 3, 0], "5": [3, 3, 0], "7": [3, 3, 0]}, "h3_h2": {"2": [3, 1, 2], "3": [3, 1, 2], "5": [3, 1, 2], "7": [3, 1, 2]}, "sl3": {"2": [0, 8, 0], "3": [1, 8, 0], "5": [0, 8, 8], "7": [0, 8, 8], "11": [0, 8, 8]}, "summary": {"records": 10, "z2_all": 3, "sl2_h2_p2": 2, "sl2_h2_odd": 0, "h3_h2_all": 2, "h2_agree_p2": 1, "h2_disagree_odd": 1, "sl3_centre_p3": 1, "sl3_centre_other": 0, "sl3_derived_all": 8, "sl3_killing_small": 0, "sl3_killing_large": 8}}
fails = 0
got = analyse534()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
