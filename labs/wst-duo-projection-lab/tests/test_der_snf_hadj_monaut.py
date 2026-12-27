import json, sys
sys.path.insert(0, "src")
from der_snf_hadj_monaut import analyse542

EXPECTED = {'der_snf': {'sl2': {'snf_diag': [1, 1, 1, 2, 4, 4], 'der_Q': 3, 'der_mod': {'2': 6, '3': 3, '5': 3, '7': 3, '11': 3}, 'snf_matches_direct': True}, 'h3': {'snf_diag': [1, 1, 1], 'der_Q': 6, 'der_mod': {'2': 6, '3': 6, '5': 6, '7': 6, '11': 6}, 'snf_matches_direct': True}, 'r3_1': {'snf_diag': [1, 1, 1], 'der_Q': 6, 'der_mod': {'2': 6, '3': 6, '5': 6, '7': 6, '11': 6}, 'snf_matches_direct': True}}, 'h_adjoint_sl2_h3': {'sl2': {'2': {'centre': 1, 'z1': 6, 'der': 6, 'innder': 2, 'h1': 4, 'z2': 8, 'b2': 3, 'h2': 5, 'h3': 2}, '3': {'centre': 0, 'z1': 3, 'der': 3, 'innder': 3, 'h1': 0, 'z2': 6, 'b2': 6, 'h2': 0, 'h3': 0}, '5': {'centre': 0, 'z1': 3, 'der': 3, 'innder': 3, 'h1': 0, 'z2': 6, 'b2': 6, 'h2': 0, 'h3': 0}, '7': {'centre': 0, 'z1': 3, 'der': 3, 'innder': 3, 'h1': 0, 'z2': 6, 'b2': 6, 'h2': 0, 'h3': 0}}, 'h3': {'2': {'centre': 1, 'z1': 6, 'der': 6, 'innder': 2, 'h1': 4, 'z2': 8, 'b2': 3, 'h2': 5, 'h3': 2}, '3': {'centre': 1, 'z1': 6, 'der': 6, 'innder': 2, 'h1': 4, 'z2': 8, 'b2': 3, 'h2': 5, 'h3': 2}, '5': {'centre': 1, 'z1': 6, 'der': 6, 'innder': 2, 'h1': 4, 'z2': 8, 'b2': 3, 'h2': 5, 'h3': 2}, '7': {'centre': 1, 'z1': 6, 'der': 6, 'innder': 2, 'h1': 4, 'z2': 8, 'b2': 3, 'h2': 5, 'h3': 2}}}, 'monomial_aut': {'sl2': {'2': 2, '3': 4, '5': 8}, 'h3': {'2': 2, '3': 8, '5': 32}, 'r3_1': {'2': 2, '3': 8, '5': 32}}, 'summary': {'records': 9, 'der_snf_sl2': [1, 1, 1, 2, 4, 4], 'derQ_sl2': 3, 'der_sl2_p2': 6, 'der_sl2_p3': 3, 'der_sl2_p5': 3, 'der_snf_h3': [1, 1, 1], 'derQ_h3': 6, 'der_h3_p2': 6, 'der_h3_p5': 6, 'der_snf_r31': [1, 1, 1], 'derQ_r31': 6, 'der_r31_p2': 6, 'der_r31_p5': 6, 'sl2adj_p2_h1': 4, 'sl2adj_p2_h2': 5, 'sl2adj_p3_h1': 0, 'sl2adj_p3_h2': 0, 'sl2adj_p5_h1': 0, 'sl2adj_p5_h2': 0, 'sl2adj_p7_h2': 0, 'h3adj_p2_h1': 4, 'h3adj_p2_h2': 5, 'h3adj_p5_h1': 4, 'h3adj_p5_h2': 5, 'mon_sl2_p2': 2, 'mon_sl2_p3': 4, 'mon_sl2_p5': 8, 'mon_h3_p2': 2, 'mon_h3_p3': 8, 'mon_h3_p5': 32, 'mon_r31_p2': 2, 'mon_r31_p3': 8, 'mon_r31_p5': 32}}
fails = 0
got = analyse542()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
