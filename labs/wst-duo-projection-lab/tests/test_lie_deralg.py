import json, sys
sys.path.insert(0, "src")
from lie_deralg import analyse_deralg, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 0, 8, False, True), ('sl3', 3): (1, 8, 8, 0, 7, False, True), ('sl3', 5): (0, 8, 8, 0, 8, False, True), ('sl3', 7): (0, 8, 8, 0, 8, False, True), ('sl2', 2): (1, 1, 6, 0, 5, True, True), ('sl2', 3): (0, 3, 3, 0, 3, False, True), ('sl2', 5): (0, 3, 3, 0, 3, False, True), ('sl2', 7): (0, 3, 3, 0, 3, False, True), ('heisenberg3', 2): (1, 1, 6, 0, 5, True, True), ('heisenberg3', 3): (1, 1, 6, 0, 5, False, True), ('heisenberg3', 5): (1, 1, 6, 0, 5, False, True), ('heisenberg3', 7): (1, 1, 6, 0, 5, False, True), ('abelian3', 2): (3, 0, 9, 1, 8, False, False), ('abelian3', 3): (3, 0, 9, 1, 8, False, False), ('abelian3', 5): (3, 0, 9, 1, 8, False, False), ('abelian3', 7): (3, 0, 9, 1, 8, False, False), ('affine2', 2): (0, 1, 2, 0, 1, True, True), ('affine2', 3): (0, 1, 2, 0, 1, True, True), ('affine2', 5): (0, 1, 2, 0, 1, True, True), ('affine2', 7): (0, 1, 2, 0, 1, True, True), ('borel2', 2): (2, 0, 4, 1, 3, True, False), ('borel2', 3): (0, 1, 2, 0, 1, True, True), ('borel2', 5): (0, 1, 2, 0, 1, True, True), ('borel2', 7): (0, 1, 2, 0, 1, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_deralg(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der_centre_dim"], got["der_derived_dim"], got["der_solvable"], got["der_centre_dim"] == 0)
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
