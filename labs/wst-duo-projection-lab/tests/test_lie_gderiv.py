import json, sys
sys.path.insert(0, "src")
from lie_gderiv import analyse_gderiv, ALG

EXPECTED = {('sl3', 2): (0, 8, 1, 8, 9, 9), ('sl3', 3): (1, 8, 1, 8, 17, 17), ('sl3', 5): (0, 8, 1, 8, 9, 9), ('sl3', 7): (0, 8, 1, 8, 9, 9), ('sl2', 2): (1, 1, 3, 6, 7, 7), ('sl2', 3): (0, 3, 1, 3, 9, 9), ('sl2', 5): (0, 3, 1, 3, 9, 9), ('sl2', 7): (0, 3, 1, 3, 9, 9), ('heisenberg3', 2): (1, 1, 3, 6, 7, 7), ('heisenberg3', 3): (1, 1, 3, 6, 7, 7), ('heisenberg3', 5): (1, 1, 3, 6, 7, 7), ('heisenberg3', 7): (1, 1, 3, 6, 7, 7), ('abelian3', 2): (3, 0, 9, 9, 9, 9), ('abelian3', 3): (3, 0, 9, 9, 9, 9), ('abelian3', 5): (3, 0, 9, 9, 9, 9), ('abelian3', 7): (3, 0, 9, 9, 9, 9), ('affine2', 2): (0, 1, 1, 2, 4, 4), ('affine2', 3): (0, 1, 1, 2, 4, 4), ('affine2', 5): (0, 1, 1, 2, 4, 4), ('affine2', 7): (0, 1, 1, 2, 4, 4), ('borel2', 2): (2, 0, 4, 4, 4, 4), ('borel2', 3): (0, 1, 1, 2, 4, 4), ('borel2', 5): (0, 1, 1, 2, 4, 4), ('borel2', 7): (0, 1, 1, 2, 4, 4)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_gderiv(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["centroid_dim"], got["derivation_dim"], got["qderiv_dim"], got["gderiv_dim"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if not got["hierarchy_ok"]:
        fails += 1; print("HIERARCHY FAIL", name, p)
    if got["gderiv_dim"] != got["qderiv_dim"]:
        fails += 1; print("GD=QD FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
