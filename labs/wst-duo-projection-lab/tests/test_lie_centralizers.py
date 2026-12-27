import json, sys
sys.path.insert(0, "src")
from lie_centralizers import analyse_centralizers, ALG

EXPECTED = {('sl3', 2): ((4, 4, 4, 4, 4, 4, 4, 4), 0, True, (0,), False), ('sl3', 3): ((4, 4, 4, 4, 4, 4, 2, 2), 1, True, (0, 1), False), ('sl3', 5): ((4, 4, 4, 4, 4, 4, 2, 2), 0, True, (0,), False), ('sl3', 7): ((4, 4, 4, 4, 4, 4, 2, 2), 0, True, (0,), False), ('sl2', 2): ((2, 2, 3), 1, True, (0, 1, 3), True), ('sl2', 3): ((1, 1, 1), 0, True, (0,), False), ('sl2', 5): ((1, 1, 1), 0, True, (0,), False), ('sl2', 7): ((1, 1, 1), 0, True, (0,), False), ('heisenberg3', 2): ((2, 2, 3), 1, True, (0, 1, 3), True), ('heisenberg3', 3): ((2, 2, 3), 1, True, (0, 1, 3), True), ('heisenberg3', 5): ((2, 2, 3), 1, True, (0, 1, 3), True), ('heisenberg3', 7): ((2, 2, 3), 1, True, (0, 1, 3), True), ('abelian3', 2): ((3, 3, 3), 3, True, (0, 3), True), ('abelian3', 3): ((3, 3, 3), 3, True, (0, 3), True), ('abelian3', 5): ((3, 3, 3), 3, True, (0, 3), True), ('abelian3', 7): ((3, 3, 3), 3, True, (0, 3), True), ('affine2', 2): ((1, 1), 0, True, (0,), False), ('affine2', 3): ((1, 1), 0, True, (0,), False), ('affine2', 5): ((1, 1), 0, True, (0,), False), ('affine2', 7): ((1, 1), 0, True, (0,), False), ('borel2', 2): ((2, 2), 2, True, (0, 2), True), ('borel2', 3): ((1, 1), 0, True, (0,), False), ('borel2', 5): ((1, 1), 0, True, (0,), False), ('borel2', 7): ((1, 1), 0, True, (0,), False)}
fails = 0; profiles = {}
for (name,p),(cd,zd,ce,ucs,ur) in EXPECTED.items():
    got = analyse_centralizers(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    ok = (tuple(got["centralizer_dims"])==cd and got["centre_dim"]==zd and got["centre_eq_intersection"]==ce and tuple(got["ucs_dims"])==ucs and got["ucs_reaches"]==ur)
    if not ok:
        fails += 1; print("MISMATCH", name, p, got)
# universal: every basis centralizer contains the centre; UCS starts at 0 and is nondecreasing
for k,v in profiles.items():
    if min(v["centralizer_dims"]) < v["centre_dim"]:
        fails += 1; print("CENTRALIZER< CENTRE FAIL", k, v)
    if v["ucs_dims"][0] != 0 or any(v["ucs_dims"][i] > v["ucs_dims"][i+1] for i in range(len(v["ucs_dims"])-1)):
        fails += 1; print("UCS SHAPE FAIL", k, v)
    if v["ucs_reaches"] != (v["ucs_dims"][-1] == v["dim"]):
        fails += 1; print("UCS REACH FAIL", k, v)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
