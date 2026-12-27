import json, sys
sys.path.insert(0, "src")
from autstruct_ced2h3_monsl3p13 import analyse546

EXPECTED = {'aut_structure_r31_vs_h3': {'2': {'r3_1': {'order': 24, 'centre': 1, 'exponent': 12, 'order_histogram': {'1': 1, '2': 9, '3': 8, '4': 6}, 'conjugacy_classes': 5, 'abelian': False}, 'h3': {'order': 24, 'centre': 1, 'exponent': 12, 'order_histogram': {'1': 1, '2': 9, '3': 8, '4': 6}, 'conjugacy_classes': 5, 'abelian': False}}, '3': {'r3_1': {'order': 432, 'centre': 1, 'exponent': 24, 'order_histogram': {'1': 1, '2': 45, '3': 80, '4': 54, '6': 144, '8': 108}, 'conjugacy_classes': 11, 'abelian': False}, 'h3': {'order': 432, 'centre': 1, 'exponent': 24, 'order_histogram': {'1': 1, '2': 45, '3': 80, '4': 54, '6': 144, '8': 108}, 'conjugacy_classes': 11, 'abelian': False}}}, 'ce_d2_snf_h3': {'d2_shape': [3, 9], 'd2_o_d1_zero': True, 'snf_diag_d2': [1], 'rank_d2_Q': 1, 'rank_d1_Q': 3, 'h2_by_p': {'2': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '3': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '5': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '7': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '11': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}}}, 'monomial_sl3_p13': {'13': {'count': 576, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'autstruct_r31_p2_order': 24, 'autstruct_r31_p2_centre': 1, 'autstruct_r31_p2_exp': 12, 'autstruct_r31_p2_classes': 5, 'autstruct_h3_p2_order': 24, 'autstruct_h3_p2_centre': 1, 'autstruct_h3_p2_exp': 12, 'autstruct_h3_p2_classes': 5, 'autstruct_r31_p3_order': 432, 'autstruct_r31_p3_centre': 1, 'autstruct_r31_p3_exp': 24, 'autstruct_r31_p3_classes': 11, 'autstruct_h3_p3_order': 432, 'autstruct_h3_p3_centre': 1, 'autstruct_h3_p3_exp': 24, 'autstruct_h3_p3_classes': 11, 'ced2_snf_h3': [1], 'ced2_rankQ_h3': 1, 'ced2_h2_p2': 5, 'ced2_h2_p3': 5, 'ced2_h2_p5': 5, 'mon_sl3_p13': 576, 'mon_sl3_p13_perms': 4}}
fails = 0
got = analyse546()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
