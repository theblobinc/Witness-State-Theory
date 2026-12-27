import json, sys
sys.path.insert(0, "src")
from lie_sl3aut import analyse518, enumerate_aut_p2

EXPECTED = {'2': {'p': 2, 'gl3': 168, 'centralizer_dim': 1, 'inner': 168, 'tau_aut': True, 'gl3_enum': 168, 'inner_enum': 168, 'tau_inner': False, 'conj_aut_checked': 168, 'conj_aut_sample': 168, 'lower_bound': 336}, '3': {'p': 3, 'gl3': 11232, 'centralizer_dim': 1, 'inner': 5616, 'tau_aut': True, 'gl3_enum': 11232, 'inner_enum': 5616, 'tau_inner': False, 'conj_aut_checked': 200, 'conj_aut_sample': 200, 'lower_bound': 11232}, '5': {'p': 5, 'gl3': 1488000, 'centralizer_dim': 1, 'inner': 372000, 'tau_aut': True, 'gen_checked': 33, 'gen_total': 33, 'det_X0': 4, 'det_neg_distinct': True, 'lower_bound': 744000}, '7': {'p': 7, 'gl3': 33784128, 'centralizer_dim': 1, 'inner': 5630688, 'tau_aut': True, 'gen_checked': 47, 'gen_total': 47, 'det_X0': 1, 'det_neg_distinct': True, 'lower_bound': 11261376}}
fails = 0
got = analyse518()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
cnt, nodes = enumerate_aut_p2()
if cnt != 336:
    fails += 1; print("P2 ENUM FAIL", cnt)
outj = {"failures": fails, "cases": 4, "profiles": got, "aut_p2_exact": cnt, "p2_nodes": nodes}
print(json.dumps(outj))
assert fails == 0, outj
