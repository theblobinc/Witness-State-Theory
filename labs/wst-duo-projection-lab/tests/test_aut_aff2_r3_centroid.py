import json, sys
sys.path.insert(0, "src")
from aut_aff2_r3_centroid import analyse539

EXPECTED = {"aut_aff2": {"2": 2, "3": 6, "5": 20, "7": 42, "11": 110, "13": 156}, "r3": {"p5_lam0": {"h1": [1, 4, 2, 2], "h2": [2, 1, 1]}, "p5_lam1": {"h1": [0, 6, 3, 3], "h2": [2, 2, 0]}, "p5_lam2": {"h1": [0, 4, 3, 1], "h2": [2, 2, 0]}, "p5_lam3": {"h1": [0, 4, 3, 1], "h2": [2, 2, 0]}, "p5_lam4": {"h1": [0, 4, 3, 1], "h2": [3, 2, 1]}, "p2_lam1": {"h1": [0, 6, 3, 3], "h2": [3, 2, 1]}, "p3_lam1": {"h1": [0, 6, 3, 3], "h2": [2, 2, 0]}, "p7_lam1": {"h1": [0, 6, 3, 3], "h2": [2, 2, 0]}, "p3_lam0": {"h1": [1, 4, 2, 2], "h2": [2, 1, 1]}}, "centroid": {"sl2": {"2": 3, "3": 1, "5": 1, "7": 1}, "h3": {"2": 3, "3": 3, "5": 3, "7": 3}, "aff2": {"2": 1, "3": 1, "5": 1, "7": 1}, "r3_1": {"2": 1, "3": 1, "5": 1, "7": 1}}, "summary": {"records": 9, "aut_aff2_p5": 20, "aut_aff2_p7": 42, "aut_aff2_p11": 110, "aut_aff2_p13": 156, "formula_p13": 156, "r3_p5_lam0_centre": 1, "r3_p5_lam0_h1": 2, "r3_p5_lam0_h2": 1, "r3_p5_lam1_centre": 0, "r3_p5_lam1_h1": 3, "r3_p5_lam1_h2": 0, "r3_p5_lam2_h1": 1, "r3_p5_lam2_h2": 0, "r3_p2_lam1_h1": 3, "r3_p2_lam1_h2": 1, "cent_sl2_p2": 3, "cent_sl2_p5": 1, "cent_h3_p5": 3, "cent_aff2_p5": 1, "cent_r31_p5": 1}}
fails = 0
got = analyse539()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
