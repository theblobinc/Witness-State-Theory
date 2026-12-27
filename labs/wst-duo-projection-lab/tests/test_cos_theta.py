import json, sys
sys.path.insert(0, "src")
from cos_theta import analyse_grid, float_check, MS

EXPECTED = {'8': {'states': 8, 'cos_values': 5, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 8, 'max_joint_fibre': 1}, '12': {'states': 12, 'cos_values': 7, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 12, 'max_joint_fibre': 1}, '24': {'states': 24, 'cos_values': 13, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 24, 'max_joint_fibre': 1}, '36': {'states': 36, 'cos_values': 19, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 36, 'max_joint_fibre': 1}, '72': {'states': 72, 'cos_values': 37, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 72, 'max_joint_fibre': 1}, '360': {'states': 360, 'cos_values': 181, 'max_cos_fibre': 2, 'singleton_cos': 2, 'joint_values': 360, 'max_joint_fibre': 1}}
fails = 0; profiles = {}
for M in MS:
    got = analyse_grid(M); exp = EXPECTED[str(M)]; profiles[str(M)] = got
    if got != exp:
        fails += 1; print("MISMATCH", M, got, exp)
    # one bit suffices and is necessary: max cos fibre is exactly 2 on every grid
    if got["max_cos_fibre"] != 2 or got["max_joint_fibre"] != 1:
        fails += 1; print("WITNESS FAIL", M, got)
w = float_check()
if not (w < 1e-9):
    fails += 1; print("FLOAT FAIL", w)
outj = {"failures": fails, "grids": len(MS), "profiles": profiles, "worst_float_err": w}
print(json.dumps(outj))
assert fails == 0, outj
