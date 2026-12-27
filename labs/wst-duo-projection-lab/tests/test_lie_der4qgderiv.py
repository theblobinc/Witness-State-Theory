import json, sys
sys.path.insert(0, "src")
from lie_der4qgderiv import analyse_der4qgderiv, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, 8, 9, 9), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, 8, 9, 9), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, 8, 9, 9), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, 8, 9, 9), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, 6, 7, 7), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, 3, 9, 9), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, 3, 9, 9), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, 3, 9, 9), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, 6, 7, 7), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, 6, 7, 7), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, 6, 7, 7), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, 6, 7, 7), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, 9, 18, 18), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, 10, 13, 13), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, 9, 18, 18), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, 9, 18, 18), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, 10, 11, 11), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, 2, 4, 4)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4qgderiv(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], got["der4_der_dim"], got["der4_qderiv_dim"], got["der4_gderiv_dim"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if got["der4_gderiv_dim"] != got["der4_qderiv_dim"]:
        fails += 1; print("GD=QD FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
