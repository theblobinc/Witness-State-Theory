import json, sys
sys.path.insert(0, "src")
from lie_der4quotrad2 import analyse_der4quotrad2, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, 0, 8, False, False), (8, 8, 0, 8, False, False), (0, 0, 0, 0, True, True)), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (8, 7, 0, 7, False, False), (8, 7, 0, 7, False, False), (1, 1, 1, 0, True, True)), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, 0, 0, True, True), (8, 0, 0, 0, True, True), (0, 0, 0, 0, True, True)), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, 0, 0, True, True), (8, 0, 0, 0, True, True), (0, 0, 0, 0, True, True)), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, 2, 0, False, True), (6, 2, 2, 0, False, True), (1, 1, 1, 0, True, True)), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, 0, 0, True, True), (3, 0, 0, 0, True, True), (0, 0, 0, 0, True, True)), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, 0, 0, True, True), (3, 0, 0, 0, True, True), (0, 0, 0, 0, True, True)), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, 0, 0, True, True), (3, 0, 0, 0, True, True), (0, 0, 0, 0, True, True)), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, 2, 0, False, True), (6, 2, 2, 0, False, True), (1, 1, 1, 0, True, True)), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, 2, 0, False, True), (6, 2, 2, 0, False, True), (1, 1, 1, 0, True, True)), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, 0, 5, False, False), (6, 5, 0, 5, False, False), (1, 1, 1, 0, True, True)), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, 2, 0, False, True), (6, 2, 2, 0, False, True), (1, 1, 1, 0, True, True)), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (9, 9, 1, 8, False, False), (8, 8, 0, 8, False, False), (1, 1, 1, 0, True, True)), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (10, 8, 1, 7, False, False), (10, 8, 1, 7, False, False), (2, 2, 2, 0, True, True)), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (9, 1, 1, 0, True, True), (8, 0, 0, 0, True, True), (1, 1, 1, 0, True, True)), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (9, 1, 1, 0, True, True), (8, 0, 0, 0, True, True), (1, 1, 1, 0, True, True)), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (10, 5, 5, 0, False, True), (10, 5, 5, 0, False, True), (2, 2, 2, 0, True, True)), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True)), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 0, False, True), (2, 1, 1, 0, False, True), (1, 1, 1, 0, True, True))}

fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4quotrad2(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    def kt(q):
        return (q["dim"], q["rad_dim"], q["rad_centre_dim"], q["rad_derived_dim"], q["rad_in_centre"], q["rad_abelian"])
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], kt(got["der4rad2"]), kt(got["qc"]), kt(got["qd"]))
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    for q in (got["der4rad2"], got["qc"], got["qd"]):
        if q["rad_abelian"] != (q["rad_derived_dim"] == 0):
            fails += 1; print("ABELIAN != DERIVED 0", name, p)
        if q["rad_in_centre"] and q["rad_derived_dim"] != 0:
            fails += 1; print("IN CENTRE BUT NONABELIAN RADICAL", name, p)
        if q["rad_solvable"] != (q["rad_derived_series"][-1] == 0):
            fails += 1; print("SOLVABLE FLAG", name, p)
        if q["rad_nilpotent"] != (q["rad_lower_series"][-1] == 0):
            fails += 1; print("NILPOTENT FLAG", name, p)
        if q["rad_solvable"] != q["rad_abelian"]:
            fails += 1; print("SOLVABLE != ABELIAN IN SAMPLE", name, p)
        if q["rad_mod_centre_dim"] != q["rad_dim"] - q["rad_centre_dim"]:
            fails += 1; print("MOD CENTRE DIM", name, p)
        if q["rad_mod_derived_dim"] != q["rad_dim"] - q["rad_derived_dim"]:
            fails += 1; print("MOD DERIVED DIM", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
