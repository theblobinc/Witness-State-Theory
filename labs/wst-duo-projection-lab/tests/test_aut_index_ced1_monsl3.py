import json, sys
sys.path.insert(0, "src")
from aut_index_ced1_monsl3 import analyse543

EXPECTED = {'aut_index_sl2': {'aut': {'2': 24, '3': 24, '5': 120, '7': 336}, 'monomial': {'2': 2, '3': 4, '5': 8, '7': 12}, 'index': {'2': 12, '3': 6, '5': 15, '7': 28}, 'conjugation': {'2': 6, '3': 24, '5': 120, '7': 336}}, 'ce_d1_snf_sl2': {'d1_shape': [9, 9], 'snf_diag': [1, 1, 1, 2, 4, 4], 'rank_Q': 6, 'z1_Q': 3, 'pred': {'2': {'rank_d1': 3, 'z1': 6, 'h1': 4}, '3': {'rank_d1': 6, 'z1': 3, 'h1': 0}, '5': {'rank_d1': 6, 'z1': 3, 'h1': 0}, '7': {'rank_d1': 6, 'z1': 3, 'h1': 0}, '11': {'rank_d1': 6, 'z1': 3, 'h1': 0}}, 'direct': {'2': {'rank_d1': 3, 'z1': 6, 'innder': 2, 'h1': 4}, '3': {'rank_d1': 6, 'z1': 3, 'innder': 3, 'h1': 0}, '5': {'rank_d1': 6, 'z1': 3, 'innder': 3, 'h1': 0}, '7': {'rank_d1': 6, 'z1': 3, 'innder': 3, 'h1': 0}, '11': {'rank_d1': 6, 'z1': 3, 'innder': 3, 'h1': 0}}, 'snf_matches_direct': True}, 'monomial_sl3': {'3': {'count': 16, 'perms_surviving_pattern': 4}, '5': {'count': 64, 'perms_surviving_pattern': 4}}, 'summary': {'records': 9, 'aut_sl2_p2': 24, 'aut_sl2_p3': 24, 'aut_sl2_p5': 120, 'aut_sl2_p7': 336, 'mon_sl2_p2': 2, 'mon_sl2_p3': 4, 'mon_sl2_p5': 8, 'mon_sl2_p7': 12, 'idx_sl2_p2': 12, 'idx_sl2_p3': 6, 'idx_sl2_p5': 15, 'idx_sl2_p7': 28, 'conj_sl2_p2': 6, 'conj_sl2_p5': 120, 'ced1_snf_sl2': [1, 1, 1, 2, 4, 4], 'ced1_rankQ': 6, 'ced1_z1Q': 3, 'ced1_p2_rank': 3, 'ced1_p2_h1': 4, 'ced1_p3_rank': 6, 'ced1_p3_h1': 0, 'ced1_p5_h1': 0, 'ced1_p7_h1': 0, 'mon_sl3_p3': 16, 'mon_sl3_p3_perms': 4, 'mon_sl3_p5': 64, 'mon_sl3_p5_perms': 4}}
fails = 0
got = analyse543()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 9, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
