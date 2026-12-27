import json, sys
sys.path.insert(0, "src")
from aut_sl3_p5 import analyse524

EXPECTED = {'r5': {'p': 5, 'lines': 31, 'split_cartans': 3875, 'cartan_size': 25, 'cartan_bad': 0, 'roots_distinct': True, 'root_perms': 12, 'stabilizer': 192, 'aut_total': 744000, 'gl_order': 1488000, 'pgl_order': 372000, 'two_pgl': 744000}, 'r3': {'p': 3, 'lines': 13, 'split_cartans': 234, 'cartan_size': 9}, 'r2': {'p': 2, 'lines': 7, 'split_cartans': 28, 'cartan_size': 4}, 'summary': {'records': 3, 'p5_split_cartans': 3875, 'p5_cartan_bad': 0, 'p5_roots_distinct': True, 'p5_root_perms': 12, 'p5_stabilizer': 192, 'p5_aut_total': 744000, 'p5_two_pgl': 744000, 'p5_lines': 31, 'p3_split_cartans': 234, 'p2_split_cartans': 28}}
fails = 0
got = analyse524()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 3, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
