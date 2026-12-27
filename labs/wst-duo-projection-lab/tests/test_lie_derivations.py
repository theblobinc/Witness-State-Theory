import json, sys
sys.path.insert(0, "src")
from lie_derivations import analyse_derivations, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 0, True, True, True, True), ('sl3', 3): (1, 8, 7, 1, False, True, True, True), ('sl3', 5): (0, 8, 8, 0, True, True, True, True), ('sl3', 7): (0, 8, 8, 0, True, True, True, True), ('sl2', 2): (1, 6, 2, 4, False, True, True, True), ('sl2', 3): (0, 3, 3, 0, True, True, True, True), ('sl2', 5): (0, 3, 3, 0, True, True, True, True), ('sl2', 7): (0, 3, 3, 0, True, True, True, True), ('heisenberg3', 2): (1, 6, 2, 4, False, True, True, True), ('heisenberg3', 3): (1, 6, 2, 4, False, True, True, True), ('heisenberg3', 5): (1, 6, 2, 4, False, True, True, True), ('heisenberg3', 7): (1, 6, 2, 4, False, True, True, True), ('abelian3', 2): (3, 9, 0, 9, False, True, True, True), ('abelian3', 3): (3, 9, 0, 9, False, True, True, True), ('abelian3', 5): (3, 9, 0, 9, False, True, True, True), ('abelian3', 7): (3, 9, 0, 9, False, True, True, True), ('affine2', 2): (0, 2, 2, 0, True, True, True, True), ('affine2', 3): (0, 2, 2, 0, True, True, True, True), ('affine2', 5): (0, 2, 2, 0, True, True, True, True), ('affine2', 7): (0, 2, 2, 0, True, True, True, True), ('borel2', 2): (2, 4, 0, 4, False, True, True, True), ('borel2', 3): (0, 2, 2, 0, True, True, True, True), ('borel2', 5): (0, 2, 2, 0, True, True, True, True), ('borel2', 7): (0, 2, 2, 0, True, True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_derivations(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["der_dim"], got["inner_dim"], got["outer_dim"], got["all_derivations_inner"], got["ads_in_der"], got["der_closed_under_commutator"], got["leibniz_reverified"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
for k,v in profiles.items():
    if v["inner_dim"] + v["outer_dim"] != v["der_dim"]:
        fails += 1; print("DER-DECOMP FAIL", k)
    if v["inner_dim"] != v["dim"] - v["centre_dim"]:
        fails += 1; print("INNER FAIL", k)
    if not (v["ads_in_der"] and v["der_closed_under_commutator"] and v["leibniz_reverified"]):
        fails += 1; print("DER-STRUCT FAIL", k)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
