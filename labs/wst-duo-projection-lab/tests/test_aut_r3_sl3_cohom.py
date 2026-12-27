import json, sys
sys.path.insert(0, "src")
from aut_r3_sl3_cohom import analyse540

EXPECTED = {"aut_r3": {"p5_lam0": 400, "p5_lam1": 12000, "p5_lam2": 400, "p5_lam3": 400, "p5_lam4": 800, "p3_lam0": 36, "p3_lam1": 432, "p3_lam2": 72, "p2_lam0": 4, "p2_lam1": 24, "p7_lam1": 98784, "p7_lam2": 1764, "p7_lam6": 3528}, "sl3": {"p2": {"h1": [0, 8, 8, 0], "h2": [8, 8, 0]}, "p3": {"h1": [1, 8, 7, 1], "h2": [14, 8, 6]}, "p5": {"h1": [0, 8, 8, 0], "h2": [8, 8, 0]}}, "centroid_sl3": {"2": 1, "3": 1, "5": 1, "7": 1}, "summary": {"records": 9, "aut_r3_p5_lam0": 400, "aut_r3_p5_lam1": 12000, "aut_r3_p5_lam2": 400, "aut_r3_p5_lam4": 800, "aut_r3_p3_lam1": 432, "aut_r3_p2_lam1": 24, "aut_r3_p7_lam1": 98784, "aut_r3_p7_lam2": 1764, "aut_r3_p7_lam6": 3528, "sl3_p2_centre": 0, "sl3_p2_h1": 0, "sl3_p2_h2": 0, "sl3_p3_centre": 1, "sl3_p3_h1": 1, "sl3_p3_h2": 6, "sl3_p5_centre": 0, "sl3_p5_h1": 0, "sl3_p5_h2": 0, "cent_sl3_p2": 1, "cent_sl3_p3": 1, "cent_sl3_p5": 1, "cent_sl3_p7": 1}}
fails = 0
got = analyse540()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
