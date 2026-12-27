import json, sys
sys.path.insert(0, "src")
from lie_der4series import analyse_der4series, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8), (8, 8), False, False), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (8, 7, 7), (8, 7, 7), False, False), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8), (8, 8), False, False), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8), (8, 8), False, False), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 3, 2, 0), (6, 5, 5), True, False), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3), (3, 3), False, False), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3), (3, 3), False, False), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3), (3, 3), False, False), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 3, 2, 0), (6, 5, 5), True, False), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 5), (6, 5, 5), False, False), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 5), (6, 5, 5), False, False), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 5), (6, 5, 5), False, False), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 8), (9, 8, 8), False, False), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (10, 8, 7, 7), (10, 8, 8), False, False), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 8), (9, 8, 8), False, False), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 8), (9, 8, 8), False, False), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (10, 8, 4, 2, 0), (10, 8, 8), True, False), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 0), (2, 1, 1), True, False)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4series(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], tuple(got["der4_derived_series"]), tuple(got["der4_lower_series"]), got["der4_solvable"], got["der4_nilpotent"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if got["der4_solvable"] != (got["der4_derived_series"][-1] == 0):
        fails += 1; print("SOLV FAIL", name, p)
    if got["der4_nilpotent"] != (got["der4_lower_series"][-1] == 0):
        fails += 1; print("NILP FAIL", name, p)
    if got["der4_derived_series"][0] != got["der4_dim"] or got["der4_lower_series"][0] != got["der4_dim"]:
        fails += 1; print("HEAD FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
