import json, sys
sys.path.insert(0, "src")
from aut_h3_ced2_monsl3p7 import analyse544

EXPECTED = {'aut_index_h3': {'aut': {'2': 24, '3': 432, '5': 12000, '7': 98784}, 'monomial': {'2': 2, '3': 8, '5': 32, '7': 72}, 'index': {'2': 12, '3': 54, '5': 375, '7': 1372}}, 'ce_d2_snf_sl2': {'d2_shape': [3, 9], 'snf_diag': [1, 2, 2], 'rank_Q': 3, 'd2_after_d1_zero': True, 'pred': {'2': {'rank_d2': 1, 'z2': 8, 'h2': 5}, '3': {'rank_d2': 3, 'z2': 6, 'h2': 0}, '5': {'rank_d2': 3, 'z2': 6, 'h2': 0}, '7': {'rank_d2': 3, 'z2': 6, 'h2': 0}, '11': {'rank_d2': 3, 'z2': 6, 'h2': 0}}, 'direct': {'2': {'rank_d2': 1, 'rank_d1': 3, 'h2': 5}, '3': {'rank_d2': 3, 'rank_d1': 6, 'h2': 0}, '5': {'rank_d2': 3, 'rank_d1': 6, 'h2': 0}, '7': {'rank_d2': 3, 'rank_d1': 6, 'h2': 0}, '11': {'rank_d2': 3, 'rank_d1': 6, 'h2': 0}}, 'snf_matches_direct': True}, 'monomial_sl3_p7': {'7': {'count': 144, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'aut_h3_p2': 24, 'aut_h3_p3': 432, 'aut_h3_p5': 12000, 'aut_h3_p7': 98784, 'mon_h3_p2': 2, 'mon_h3_p3': 8, 'mon_h3_p5': 32, 'mon_h3_p7': 72, 'idx_h3_p2': 12, 'idx_h3_p3': 54, 'idx_h3_p5': 375, 'idx_h3_p7': 1372, 'ced2_snf_sl2': [1, 2, 2], 'ced2_rankQ': 3, 'ced2_p2_rank': 1, 'ced2_p2_h2': 5, 'ced2_p3_rank': 3, 'ced2_p3_h2': 0, 'ced2_p5_h2': 0, 'ced2_p7_h2': 0, 'mon_sl3_p7': 144, 'mon_sl3_p7_perms': 4}}
fails = 0
got = analyse544()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
