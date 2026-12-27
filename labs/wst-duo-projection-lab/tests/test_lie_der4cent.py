import json, sys
sys.path.insert(0, "src")
from lie_der4cent import analyse_der4cent, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (3, 3, 3, 3, 4, 4), 3, 4), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (1, 1, 1), 1, 1), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (1, 1, 1), 1, 1), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (1, 1, 1), 1, 1), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (3, 3, 3, 3, 4, 4), 3, 4), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (3, 3, 3, 3, 4, 4), 3, 4), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (3, 3, 3, 3, 4, 4), 3, 4), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (3, 3, 3, 3, 4, 4), 3, 4), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (5, 5, 5, 5, 5, 5, 5, 5, 9), 5, 9), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (6, 6, 6, 6, 6, 6, 6, 6, 9, 9), 6, 9), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (5, 5, 5, 5, 5, 5, 5, 5, 9), 5, 9), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (5, 5, 5, 5, 5, 5, 5, 5, 9), 5, 9), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (5, 6, 6, 6, 6, 8, 8, 8, 8, 8), 5, 8), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4cent(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], tuple(got["der4_cent_dims"]), got["der4_cent_min"], got["der4_cent_max"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if got["der4_cent_min"] < got["der4_centre_dim"]:
        fails += 1; print("CENTRE<=CENTRALIZER FAIL", name, p)
    if len(got["der4_cent_dims"]) != got["der4_dim"]:
        fails += 1; print("COUNT FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
