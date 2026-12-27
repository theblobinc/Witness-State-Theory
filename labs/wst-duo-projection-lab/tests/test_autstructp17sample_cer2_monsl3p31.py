import json, sys
sys.path.insert(0, "src")
from autstructp17sample_cer2_monsl3p31 import analyse551

EXPECTED = {'aut_structure_p17_sampled': {'17': {'r3_1': {'order': 22639104, 'gl2_count': 78336, 'centre': 1, 'sample_size': 1001, 'sample_bracket_checked': 1001, 'sample_orders_computed': 400, 'sample_order_histogram': {'2': 1, '3': 1, '4': 6, '8': 23, '9': 5, '16': 137, '17': 1, '24': 5, '32': 13, '34': 4, '36': 7, '48': 15, '68': 3, '72': 17, '96': 25, '136': 14, '144': 25, '272': 23, '288': 75}, 'sample_exponent_lcm': 4896}, 'h3': {'order': 22639104, 'gl2_count': 78336, 'centre': 1, 'sample_size': 1001, 'sample_bracket_checked': 1001, 'sample_orders_computed': 400, 'sample_order_histogram': {'2': 1, '3': 1, '4': 5, '8': 23, '9': 5, '16': 138, '17': 1, '24': 5, '32': 13, '34': 4, '36': 7, '48': 15, '68': 4, '72': 17, '96': 25, '136': 14, '144': 25, '272': 22, '288': 75}, 'sample_exponent_lcm': 4896}}, 'agree_order_centre': True, 'expected_order': 22639104}, 'ce_table_r2': {'r2': {'d1_snf': [1, 1], 'd1_rows': 2, 'c2_dim': 2, 'by_p': {'2': {'rank_d1': 2, 'rank_ad': 2, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '3': {'rank_d1': 2, 'rank_ad': 2, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '5': {'rank_d1': 2, 'rank_ad': 2, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '7': {'rank_d1': 2, 'rank_ad': 2, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '11': {'rank_d1': 2, 'rank_ad': 2, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}}}}, 'monomial_sl3_p31': {'31': {'count': 3600, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'aut_p17_order': 22639104, 'aut_p17_r31_centre': 1, 'aut_p17_h3_centre': 1, 'aut_p17_r31_sample': 1001, 'aut_p17_h3_sample': 1001, 'aut_p17_r31_sample_exp': 4896, 'aut_p17_h3_sample_exp': 4896, 'ce_r2_d1_snf': [1, 1], 'ce_r2_h0_p2': 0, 'ce_r2_h1_p2': 0, 'ce_r2_h2_p2': 0, 'ce_r2_h0_p3': 0, 'ce_r2_h1_p3': 0, 'ce_r2_h2_p3': 0, 'ce_r2_h1_p5': 0, 'ce_r2_h2_p5': 0, 'mon_sl3_p31': 3600, 'mon_sl3_p31_perms': 4}}
fails = 0
got = analyse551()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
