import json, sys
sys.path.insert(0, "src")
from lie_der4ideallattice import analyse_der4ideals, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, 2, (0, 8), True, True, False), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, 3, (0, 7, 8), True, True, False), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, 2, (0, 8), True, True, False), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, 2, (0, 8), True, True, False), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, 8, (0, 2, 3, 4, 4, 4, 5, 6), True, True, False), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, 2, (0, 3), True, True, True), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, 2, (0, 3), True, True, True), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, 2, (0, 3), True, True, True), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, 8, (0, 2, 3, 4, 4, 4, 5, 6), True, True, False), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, 5, (0, 2, 3, 5, 6), True, True, False), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, 5, (0, 2, 3, 5, 6), True, True, False), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, 5, (0, 2, 3, 5, 6), True, True, False), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, 4, (0, 1, 8, 9), True, True, False), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, 11, (0, 1, 2, 7, 8, 8, 9, 9, 9, 9, 10), True, True, False), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, 4, (0, 1, 8, 9), True, True, False), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, 4, (0, 1, 8, 9), True, True, False), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, 53, (0, 1, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 10), True, True, False), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, 3, (0, 1, 2), True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4ideals(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], got["der4_n_ideals"], tuple(got["der4_ideal_dims"]), got["der4_centre_is_ideal"], got["der4_derived_is_ideal"], got["der4_exhaustive"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if not (got["der4_centre_is_ideal"] and got["der4_derived_is_ideal"]):
        fails += 1; print("CENTRE/DERIVED IDEAL FAIL", name, p)
    if got["der4_ideal_dims"][0] != 0 or got["der4_ideal_dims"][-1] != got["der4_dim"]:
        fails += 1; print("ENDPOINT FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
