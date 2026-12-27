import json, sys
sys.path.insert(0, "src")
from aut_sl3_cartan import analyse523

EXPECTED = {'r3': {'p': 3, 'elements': 6561, 'cartan_candidates': 729, 'split_cartans': 234, 'gl_order': 11232, 'orbit_size': 234, 'orbit_equals_split': True, 'root_perms': 12, 'stabilizer': 48, 'aut_total': 11232}, 'r2': {'p': 2, 'elements': 256, 'cartan_candidates': 183, 'split_cartans': 28, 'gl_order': 168, 'orbit_size': 28, 'orbit_equals_split': True}, 'summary': {'records': 2, 'p3_split_cartans': 234, 'p3_orbit': 234, 'p3_orbit_equals_split': True, 'p3_root_perms': 12, 'p3_stabilizer': 48, 'p3_aut_total': 11232, 'p3_gl_order': 11232, 'p3_two_pgl': 11232, 'p2_split_cartans': 28, 'p2_orbit': 28, 'p2_orbit_equals_split': True, 'p2_check_28x12': 336}}
fails = 0
got = analyse523()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 2, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
