import json, sys
sys.path.insert(0, "src")
from aut_sl2_aff_cohom import analyse538

EXPECTED = {"aut_sl2": {"3": 24, "5": 120, "7": 336}, "aff_h1": {"2": [0, 2, 2, 0], "3": [0, 2, 2, 0], "5": [0, 2, 2, 0], "7": [0, 2, 2, 0]}, "aff_h2": {"2": [1, 1, 0], "3": [1, 1, 0], "5": [1, 1, 0], "7": [1, 1, 0]}, "summary": {"records": 8, "aut_sl2_p3": 24, "aut_sl2_p5": 120, "aut_sl2_p7": 336, "pgl2_p3": 24, "pgl2_p5": 120, "pgl2_p7": 336, "aff_centre": 0, "aff_der": 2, "aff_inn": 2, "aff_h1": 0, "aff_h1_p3": 0, "aff_h2_z2": 1, "aff_h2_b2": 1, "aff_h2": 0, "aff_h2_p3": 0}}
fails = 0
got = analyse538()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 8, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
