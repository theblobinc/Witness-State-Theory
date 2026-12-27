import json, sys
sys.path.insert(0, "src")
from autstructp5_cesnfcompare_monsl3p17 import analyse547

EXPECTED = {'aut_structure_p5': {'5': {'r3_1': {'order': 12000, 'centre': 1, 'exponent': 120, 'order_histogram': {'1': 1, '2': 175, '3': 500, '4': 2600, '5': 624, '6': 500, '8': 1000, '10': 1200, '12': 1000, '20': 2400, '24': 2000}, 'conjugacy_classes': 29, 'abelian': False}, 'h3': {'order': 12000, 'centre': 1, 'exponent': 120, 'order_histogram': {'1': 1, '2': 175, '3': 500, '4': 2600, '5': 624, '6': 500, '8': 1000, '10': 1200, '12': 1000, '20': 2400, '24': 2000}, 'conjugacy_classes': 29, 'abelian': False}}, 'agree_all': True}, 'ce_snf_compare_sl2_h3': {'sl2': {'d1_snf': [1, 1, 1, 2, 4, 4], 'd2_snf': [1, 2, 2], 'd2_o_d1_zero': True, 'd2_torsion_factors': [2], 'h2_by_p': {'2': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '3': {'rank_d1': 6, 'rank_d2': 3, 'z2': 6, 'h2': 0}, '5': {'rank_d1': 6, 'rank_d2': 3, 'z2': 6, 'h2': 0}, '7': {'rank_d1': 6, 'rank_d2': 3, 'z2': 6, 'h2': 0}, '11': {'rank_d1': 6, 'rank_d2': 3, 'z2': 6, 'h2': 0}}}, 'h3': {'d1_snf': [1, 1, 1], 'd2_snf': [1], 'd2_o_d1_zero': True, 'd2_torsion_factors': [], 'h2_by_p': {'2': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '3': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '5': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '7': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}, '11': {'rank_d1': 3, 'rank_d2': 1, 'z2': 8, 'h2': 5}}}}, 'monomial_sl3_p17': {'17': {'count': 1024, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'autstruct_p5_r31_order': 12000, 'autstruct_p5_r31_centre': 1, 'autstruct_p5_r31_exp': 120, 'autstruct_p5_r31_classes': 29, 'autstruct_p5_h3_order': 12000, 'autstruct_p5_h3_centre': 1, 'autstruct_p5_h3_exp': 120, 'autstruct_p5_h3_classes': 29, 'autstruct_p5_agree_all': True, 'ce_sl2_d1_snf': [1, 1, 1, 2, 4, 4], 'ce_sl2_d2_snf': [1, 2, 2], 'ce_h3_d1_snf': [1, 1, 1], 'ce_h3_d2_snf': [1], 'ce_sl2_h2_p2': 5, 'ce_sl2_h2_p3': 0, 'ce_sl2_h2_p5': 0, 'ce_h3_h2_p2': 5, 'ce_h3_h2_p3': 5, 'ce_h3_h2_p5': 5, 'mon_sl3_p17': 1024, 'mon_sl3_p17_perms': 4}}
fails = 0
got = analyse547()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
