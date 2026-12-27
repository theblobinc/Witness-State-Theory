import json, sys
sys.path.insert(0, "src")
from h2_sl3_census import analyse535

EXPECTED = {"sl3_h2": {"2": [8, 8, 0], "3": [14, 8, 6], "5": [8, 8, 0], "7": [8, 8, 0]}, "restricted": {"sl2@2": [8, 0], "sl2@3": [27, 0], "h3@2": [8, 0], "h3@3": [27, 0], "sl3@2": [256, 0], "sl3@3": [6561, 0]}, "summary": {"records": 10, "sl3_z2_p2": 8, "sl3_b2_all": 8, "sl3_h2_p2": 0, "sl3_h2_p3": 6, "sl3_h2_p5": 0, "sl3_h2_p7": 0, "restricted_total": 6887, "restricted_failures": 0, "jacobson_witness": 1}}
fails = 0
got = analyse535()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
