import json, sys
sys.path.insert(0, "src")
from autstructp13sample_cesl2full_monsl3p29 import analyse550

EXPECTED = {'aut_structure_p13_sampled': {'13': {'r3_1': {'order': 4429152, 'centre': 1, 'sample_size': 1038, 'sample_order_histogram': {'2': 2, '3': 8, '4': 28, '6': 61, '7': 29, '8': 13, '12': 301, '13': 11, '14': 18, '21': 35, '24': 28, '26': 7, '28': 42, '39': 30, '42': 29, '52': 25, '56': 72, '78': 29, '84': 75, '156': 44, '168': 151}, 'sample_exponent_lcm': 2184}, 'h3': {'order': 4429152, 'centre': 1, 'sample_size': 1038, 'sample_order_histogram': {'2': 1, '3': 8, '4': 28, '6': 61, '7': 29, '8': 13, '12': 299, '13': 11, '14': 18, '21': 35, '24': 28, '26': 8, '28': 42, '39': 30, '42': 29, '52': 25, '56': 72, '78': 29, '84': 75, '156': 46, '168': 151}, 'sample_exponent_lcm': 2184}}, 'agree_order_centre': True, 'expected_order_formula': 4429152, 'queue549_quoted_order': 12210264, 'queue549_quote_matches_formula': False}, 'ce_full_table_sl2': {'sl2': {'d1_snf': [1, 1, 1, 2, 4, 4], 'd2_snf': [1, 2, 2], 'by_p': {'2': {'rank_d1': 3, 'rank_d2': 1, 'rank_ad': 2, 'h0': 1, 'h1': 4, 'h2': 5, 'h3': 2}, '3': {'rank_d1': 6, 'rank_d2': 3, 'rank_ad': 3, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '5': {'rank_d1': 6, 'rank_d2': 3, 'rank_ad': 3, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '7': {'rank_d1': 6, 'rank_d2': 3, 'rank_ad': 3, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}, '11': {'rank_d1': 6, 'rank_d2': 3, 'rank_ad': 3, 'h0': 0, 'h1': 0, 'h2': 0, 'h3': 0}}}}, 'monomial_sl3_p29': {'29': {'count': 3136, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'aut_p13_order': 4429152, 'aut_p13_r31_centre': 1, 'aut_p13_h3_centre': 1, 'aut_p13_r31_sample': 1038, 'aut_p13_r31_sample_exp': 2184, 'aut_p13_h3_sample_exp': 2184, 'ce_sl2_d1_snf': [1, 1, 1, 2, 4, 4], 'ce_sl2_d2_snf': [1, 2, 2], 'ce_sl2_h0_p2': 1, 'ce_sl2_h1_p2': 4, 'ce_sl2_h2_p2': 5, 'ce_sl2_h3_p2': 2, 'ce_sl2_h0_p3': 0, 'ce_sl2_h1_p3': 0, 'ce_sl2_h2_p3': 0, 'ce_sl2_h3_p3': 0, 'ce_sl2_h1_p5': 0, 'ce_sl2_h2_p5': 0, 'ce_sl2_h3_p5': 0, 'mon_sl3_p29': 3136, 'mon_sl3_p29_perms': 4}}
fails = 0
got = analyse550()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
