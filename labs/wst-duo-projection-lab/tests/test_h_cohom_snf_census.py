import json, sys
sys.path.insert(0, "src")
from h_cohom_snf_census import analyse537

EXPECTED = {"h3_h1": {"2": [1, 6, 2, 4], "3": [1, 6, 2, 4], "5": [1, 6, 2, 4], "7": [1, 6, 2, 4]}, "h3_h2": {"2": [3, 1, 2], "3": [3, 1, 2], "5": [3, 1, 2], "7": [3, 1, 2]}, "snf_sl2": {"adjoint_diag": [1, 1, 2], "bracket_diag": [1, 2, 2], "killing_diag": [4, 4, 8], "killing_matrix": [[0, 4, 0], [4, 0, 0], [0, 0, 8]]}, "snf_h3": {"adjoint_diag": [1, 1, 0], "bracket_diag": [1, 0, 0], "killing_diag": [0, 0, 0], "killing_matrix": [[0, 0, 0], [0, 0, 0], [0, 0, 0]]}, "summary": {"records": 7, "h3_centre": 1, "h3_der": 6, "h3_inn": 2, "h3_h1_all": 4, "h3_h1_p3": 4, "h3_h2_z2": 3, "h3_h2_b2": 1, "h3_h2_all": 2, "h3_h2_p3": 2, "sl2_adj_diag_last": 2, "sl2_adj_ones": 2, "sl2_brk_ones": 1, "sl2_kil_diag_first": 4, "sl2_kil_diag_last": 8, "h3_adj_nonzero": 2, "h3_brk_nonzero": 1, "h3_kil_allzero": 1}}
fails = 0
got = analyse537()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 7, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
