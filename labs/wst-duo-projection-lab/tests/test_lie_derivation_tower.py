import json, sys
sys.path.insert(0, "src")
from lie_derivation_tower import analyse_tower, ALG

EXPECTED = {('sl3', 2): (0, 8, 0, 8, 8, True, True, True), ('sl3', 3): (1, 8, 0, 7, 8, False, True, True), ('sl3', 5): (0, 8, 0, 8, 8, True, True, True), ('sl3', 7): (0, 8, 0, 8, 8, True, True, True), ('sl2', 2): (1, 6, 0, 5, 6, False, True, True), ('sl2', 3): (0, 3, 0, 3, 3, True, True, True), ('sl2', 5): (0, 3, 0, 3, 3, True, True, True), ('sl2', 7): (0, 3, 0, 3, 3, True, True, True), ('heisenberg3', 2): (1, 6, 0, 5, 6, False, True, True), ('heisenberg3', 3): (1, 6, 0, 5, 6, False, True, True), ('heisenberg3', 5): (1, 6, 0, 5, 6, False, True, True), ('heisenberg3', 7): (1, 6, 0, 5, 6, False, True, True), ('abelian3', 2): (3, 9, 1, 8, 9, False, False, True), ('abelian3', 3): (3, 9, 1, 8, 9, False, False, True), ('abelian3', 5): (3, 9, 1, 8, 9, False, False, True), ('abelian3', 7): (3, 9, 1, 8, 9, False, False, True), ('affine2', 2): (0, 2, 0, 1, 2, True, True, True), ('affine2', 3): (0, 2, 0, 1, 2, True, True, True), ('affine2', 5): (0, 2, 0, 1, 2, True, True, True), ('affine2', 7): (0, 2, 0, 1, 2, True, True, True), ('borel2', 2): (2, 4, 1, 3, 7, False, False, True), ('borel2', 3): (0, 2, 0, 1, 2, True, True, True), ('borel2', 5): (0, 2, 0, 1, 2, True, True, True), ('borel2', 7): (0, 2, 0, 1, 2, True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_tower(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["der_dim"], got["der_centre_dim"], got["der_derived_dim"], got["der2_dim"], got["complete_L"], got["complete_der"], got["der_struct_reverified"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
for k,v in profiles.items():
    if not v["der_struct_reverified"]:
        fails += 1; print("REVERIFY FAIL", k)
    if v["complete_L"] != (v["centre_dim"] == 0 and v["der_dim"] == v["inner_dim"]):
        fails += 1; print("COMPLETE-L FAIL", k)
    if v["complete_der"] != (v["der2_dim"] is not None and v["der_centre_dim"] == 0 and v["der2_dim"] == v["der_dim"]):
        fails += 1; print("COMPLETE-DER FAIL", k)
    if v["outer_dim"] != v["der_dim"] - v["inner_dim"] or v["der_inner_dim"] != v["der_dim"] - v["der_centre_dim"]:
        fails += 1; print("DIM FAIL", k)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
