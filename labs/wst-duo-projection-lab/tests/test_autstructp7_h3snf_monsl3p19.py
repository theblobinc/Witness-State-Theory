import json, sys
sys.path.insert(0, "src")
from autstructp7_h3snf_monsl3p19 import analyse548

EXPECTED = {'aut_structure_p7': {'7': {'r3_1': {'order': 98784, 'centre': 1, 'exponent': 336, 'order_histogram': {'1': 1, '2': 441, '3': 3626, '4': 2058, '6': 25578, '7': 2400, '8': 4116, '12': 4116, '14': 4704, '16': 8232, '21': 9408, '24': 8232, '42': 9408, '48': 16464}, 'conjugacy_classes': 55, 'num_generators_used': 2, 'abelian': False}, 'h3': {'order': 98784, 'centre': 1, 'exponent': 336, 'order_histogram': {'1': 1, '2': 441, '3': 3626, '4': 2058, '6': 25578, '7': 2400, '8': 4116, '12': 4116, '14': 4704, '16': 8232, '21': 9408, '24': 8232, '42': 9408, '48': 16464}, 'conjugacy_classes': 55, 'num_generators_used': 2, 'abelian': False}}, 'agree_all': True, 'agree_centre_exp_classes': True}, 'h3_snf_certificates': {'sl2': {'d2_snf': [1, 2, 2], 'h3_by_p': {'2': {'rank_d2': 1, 'h3': 2}, '3': {'rank_d2': 3, 'h3': 0}, '5': {'rank_d2': 3, 'h3': 0}, '7': {'rank_d2': 3, 'h3': 0}, '11': {'rank_d2': 3, 'h3': 0}, '13': {'rank_d2': 3, 'h3': 0}, '17': {'rank_d2': 3, 'h3': 0}, '19': {'rank_d2': 3, 'h3': 0}}}, 'h3': {'d2_snf': [1], 'h3_by_p': {'2': {'rank_d2': 1, 'h3': 2}, '3': {'rank_d2': 1, 'h3': 2}, '5': {'rank_d2': 1, 'h3': 2}, '7': {'rank_d2': 1, 'h3': 2}, '11': {'rank_d2': 1, 'h3': 2}, '13': {'rank_d2': 1, 'h3': 2}, '17': {'rank_d2': 1, 'h3': 2}, '19': {'rank_d2': 1, 'h3': 2}}}}, 'monomial_sl3_p19': {'19': {'count': 1296, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'autstruct_p7_r31_order': 98784, 'autstruct_p7_r31_centre': 1, 'autstruct_p7_r31_exp': 336, 'autstruct_p7_r31_classes': 55, 'autstruct_p7_h3_order': 98784, 'autstruct_p7_h3_centre': 1, 'autstruct_p7_h3_exp': 336, 'autstruct_p7_h3_classes': 55, 'autstruct_p7_agree_all': True, 'h3_sl2_d2_snf': [1, 2, 2], 'h3_h3_d2_snf': [1], 'h3_sl2_p2': 2, 'h3_sl2_p3': 0, 'h3_sl2_p19': 0, 'h3_h3_p2': 2, 'h3_h3_p3': 2, 'h3_h3_p19': 2, 'mon_sl3_p19': 1296, 'mon_sl3_p19_perms': 4}}
fails = 0
got = analyse548()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
