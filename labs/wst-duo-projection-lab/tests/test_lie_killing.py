import json, sys
sys.path.insert(0, "src")
from lie_killing import analyse_killing, ALG

EXPECTED = {('sl3', 2): (0, 0, (0, 0, 0, 0, 0, 0, 0, 0), True, 0, 8), ('sl3', 3): (0, 0, (0, 0, 0, 0, 0, 0, 0, 0), True, 1, 8), ('sl3', 5): (8, 2, (0, 0, 0, 0, 0, 0, 2, 2), False, 0, 8), ('sl3', 7): (8, 4, (0, 0, 0, 0, 0, 0, 5, 5), False, 0, 8), ('sl2', 2): (0, 0, (0, 0, 0), True, 1, 1), ('sl2', 3): (3, 1, (0, 0, 2), False, 0, 3), ('sl2', 5): (3, 2, (0, 0, 3), False, 0, 3), ('sl2', 7): (3, 5, (0, 0, 1), False, 0, 3), ('heisenberg3', 2): (0, 0, (0, 0, 0), True, 1, 1), ('heisenberg3', 3): (0, 0, (0, 0, 0), True, 1, 1), ('heisenberg3', 5): (0, 0, (0, 0, 0), True, 1, 1), ('heisenberg3', 7): (0, 0, (0, 0, 0), True, 1, 1), ('abelian3', 2): (0, 0, (0, 0, 0), True, 3, 0), ('abelian3', 3): (0, 0, (0, 0, 0), True, 3, 0), ('abelian3', 5): (0, 0, (0, 0, 0), True, 3, 0), ('abelian3', 7): (0, 0, (0, 0, 0), True, 3, 0), ('affine2', 2): (1, 0, (1, 0), False, 0, 1), ('affine2', 3): (1, 0, (1, 0), False, 0, 1), ('affine2', 5): (1, 0, (1, 0), False, 0, 1), ('affine2', 7): (1, 0, (1, 0), False, 0, 1), ('borel2', 2): (0, 0, (0, 0), True, 2, 0), ('borel2', 3): (1, 0, (1, 0), False, 0, 1), ('borel2', 5): (1, 0, (4, 0), False, 0, 1), ('borel2', 7): (1, 0, (4, 0), False, 0, 1)}
fails = 0; profiles = {}
for (name,p),(kr,kd,diag,kz,zd,dd) in EXPECTED.items():
    got = analyse_killing(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    ok = (got["killing_rank"]==kr and got["killing_det"]==kd and tuple(got["killing_diag"])==diag and got["killing_zero"]==kz and got["centre_dim"]==zd and got["derived_dim"]==dd)
    if not ok:
        fails += 1; print("MISMATCH", name, p, got)
for k,v in profiles.items():
    if not v["killing_symmetric"]:
        fails += 1; print("SYMMETRY FAIL", k)
    if v["killing_rank"] + v["killing_nullity"] != v["dim"]:
        fails += 1; print("RANK-NULLITY FAIL", k)
    if v["killing_zero"] != (v["killing_rank"]==0):
        fails += 1; print("ZERO-RANK FAIL", k)
    if (v["killing_det"] != 0) != (v["killing_rank"]==v["dim"]):
        fails += 1; print("DET-RANK FAIL", k)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
