import json, sys
sys.path.insert(0, "src")
from h1_snf_census import analyse536

EXPECTED = {"sl3_h1": {"2": [0, 8, 8, 0], "3": [1, 8, 7, 1], "5": [0, 8, 8, 0], "7": [0, 8, 8, 0]}, "snf": {"adjoint_diag": [1, 1, 1, 1, 1, 1, 1, 3], "bracket_diag": [1, 1, 1, 1, 1, 1, 1, 1], "killing_diag": [6, 6, 6, 6, 6, 6, 6, 18], "killing_det_abs": 5038848}, "summary": {"records": 7, "sl3_der_all": 8, "sl3_centre_generic": 0, "sl3_centre_p3": 1, "sl3_h1_p2": 0, "sl3_h1_p3": 1, "sl3_h1_p5": 0, "sl3_h1_p7": 0, "adjoint_snf_ones": 7, "adjoint_snf_last": 3, "bracket_snf_ones": 8, "killing_snf_sixes": 7, "killing_snf_last": 18, "killing_det_abs": 5038848}}
fails = 0
got = analyse536()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 7, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
