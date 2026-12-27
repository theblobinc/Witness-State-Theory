import json, sys
sys.path.insert(0, "src")
from lie_radical_series import analyse_radical, ALG

EXPECTED = {('sl3', 2): (0, 8, 0, True, True, True, False), ('sl3', 3): (1, 8, 1, True, True, True, False), ('sl3', 5): (0, 8, 0, True, True, True, False), ('sl3', 7): (0, 8, 0, True, True, True, False), ('sl2', 2): (1, 1, 3, True, True, True, True), ('sl2', 3): (0, 3, 0, True, True, True, False), ('sl2', 5): (0, 3, 0, True, True, True, False), ('sl2', 7): (0, 3, 0, True, True, True, False), ('heisenberg3', 2): (1, 1, 3, True, True, True, True), ('heisenberg3', 3): (1, 1, 3, True, True, True, True), ('heisenberg3', 5): (1, 1, 3, True, True, True, True), ('heisenberg3', 7): (1, 1, 3, True, True, True, True), ('abelian3', 2): (3, 0, 3, True, True, True, True), ('abelian3', 3): (3, 0, 3, True, True, True, True), ('abelian3', 5): (3, 0, 3, True, True, True, True), ('abelian3', 7): (3, 0, 3, True, True, True, True), ('affine2', 2): (0, 1, 2, True, True, True, True), ('affine2', 3): (0, 1, 2, True, True, True, True), ('affine2', 5): (0, 1, 2, True, True, True, True), ('affine2', 7): (0, 1, 2, True, True, True, True), ('borel2', 2): (2, 0, 2, True, True, True, True), ('borel2', 3): (0, 1, 2, True, True, True, True), ('borel2', 5): (0, 1, 2, True, True, True, True), ('borel2', 7): (0, 1, 2, True, True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_radical(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["radical_dim"], got["radical_is_ideal"], got["radical_solvable"], got["quotient_maximal_seeded"], got["algebra_solvable"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
for k,v in profiles.items():
    if not (v["radical_is_ideal"] and v["radical_solvable"] and v["quotient_maximal_seeded"]):
        fails += 1; print("RADICAL FAIL", k)
    if v["algebra_solvable"] != (v["radical_dim"] == v["dim"]):
        fails += 1; print("SOLVABLE-RADICAL FAIL", k)
    if v["quotient_dim"] + v["radical_dim"] != v["dim"]:
        fails += 1; print("DIM FAIL", k)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
