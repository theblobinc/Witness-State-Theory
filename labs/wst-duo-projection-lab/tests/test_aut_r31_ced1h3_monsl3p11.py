import json, sys
sys.path.insert(0, "src")
from aut_r31_ced1h3_monsl3p11 import analyse545

EXPECTED = {'aut_index_r3_1': {'aut': {'2': 24, '3': 432, '5': 12000, '7': 98784}, 'monomial': {'2': 2, '3': 8, '5': 32, '7': 72}, 'index': {'2': 12, '3': 54, '5': 375, '7': 1372}}, 'ce_d1_snf_h3': {'d1_shape': [9, 9], 'snf_diag': [1, 1, 1], 'rank_Q': 3, 'z1_Q': 6, 'pred': {'2': {'rank_d1': 3, 'z1': 6, 'h1': 4}, '3': {'rank_d1': 3, 'z1': 6, 'h1': 4}, '5': {'rank_d1': 3, 'z1': 6, 'h1': 4}, '7': {'rank_d1': 3, 'z1': 6, 'h1': 4}, '11': {'rank_d1': 3, 'z1': 6, 'h1': 4}}, 'direct': {'2': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}, '3': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}, '5': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}, '7': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}, '11': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}}, 'snf_matches_direct': True}, 'monomial_sl3_p11': {'11': {'count': 400, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'aut_r31_p2': 24, 'aut_r31_p3': 432, 'aut_r31_p5': 12000, 'aut_r31_p7': 98784, 'mon_r31_p2': 2, 'mon_r31_p3': 8, 'mon_r31_p5': 32, 'mon_r31_p7': 72, 'idx_r31_p2': 12, 'idx_r31_p3': 54, 'idx_r31_p5': 375, 'idx_r31_p7': 1372, 'ced1_snf_h3': [1, 1, 1], 'ced1_rankQ_h3': 3, 'ced1_z1Q_h3': 6, 'ced1_p2_rank': 3, 'ced1_p2_h1': 4, 'ced1_p3_rank': 3, 'ced1_p3_h1': 4, 'ced1_p5_h1': 4, 'ced1_p7_h1': 4, 'mon_sl3_p11': 400, 'mon_sl3_p11_perms': 4}}
fails = 0
got = analyse545()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
