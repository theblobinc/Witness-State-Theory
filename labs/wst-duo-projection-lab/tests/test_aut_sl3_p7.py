import json, sys
sys.path.insert(0, "src")
from aut_sl3_p7 import analyse525

EXPECTED = {'r7': {'p': 7, 'lines': 57, 'split_cartans': 26068, 'cartan_size': 49, 'cartan_bad': 0, 'roots_distinct': True, 'root_perms': 12, 'stabilizer': 432, 'aut_total': 11261376, 'gl_order': 33784128, 'pgl_order': 5630688, 'two_pgl': 11261376}, 'r5': {'p': 5, 'lines': 31, 'split_cartans': 3875, 'cartan_size': 25}, 'r3': {'p': 3, 'lines': 13, 'split_cartans': 234, 'cartan_size': 9}, 'r2': {'p': 2, 'lines': 7, 'split_cartans': 28, 'cartan_size': 4}, 'summary': {'records': 4, 'p7_split_cartans': 26068, 'p7_cartan_bad': 0, 'p7_roots_distinct': True, 'p7_root_perms': 12, 'p7_stabilizer': 432, 'p7_aut_total': 11261376, 'p7_two_pgl': 11261376, 'p7_lines': 57, 'p5_split_cartans': 3875, 'p3_split_cartans': 234, 'p2_split_cartans': 28}}
fails = 0
got = analyse525()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 4, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
