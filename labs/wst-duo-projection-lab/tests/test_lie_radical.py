import json, sys
sys.path.insert(0, "src")
from lie_radical import analyse_radical, ALG

EXPECTED = {('sl3', 2): (0, 8, 0, 8, True, True, 8, 0, 0, True), ('sl3', 3): (0, 8, 1, 8, True, True, 8, 0, 0, True), ('sl3', 5): (8, 0, 0, 8, True, True, 0, 8, 8, True), ('sl3', 7): (8, 0, 0, 8, True, True, 0, 8, 8, True), ('sl2', 2): (0, 3, 1, 1, True, True, 1, 0, 0, True), ('sl2', 3): (3, 0, 0, 3, True, True, 0, 3, 3, True), ('sl2', 5): (3, 0, 0, 3, True, True, 0, 3, 3, True), ('sl2', 7): (3, 0, 0, 3, True, True, 0, 3, 3, True), ('heisenberg3', 2): (0, 3, 1, 1, True, True, 1, 0, 0, True), ('heisenberg3', 3): (0, 3, 1, 1, True, True, 1, 0, 0, True), ('heisenberg3', 5): (0, 3, 1, 1, True, True, 1, 0, 0, True), ('heisenberg3', 7): (0, 3, 1, 1, True, True, 1, 0, 0, True), ('abelian3', 2): (0, 3, 3, 0, True, True, 0, 0, 0, True), ('abelian3', 3): (0, 3, 3, 0, True, True, 0, 0, 0, True), ('abelian3', 5): (0, 3, 3, 0, True, True, 0, 0, 0, True), ('abelian3', 7): (0, 3, 3, 0, True, True, 0, 0, 0, True), ('affine2', 2): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('affine2', 3): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('affine2', 5): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('affine2', 7): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('borel2', 2): (0, 2, 2, 0, True, True, 0, 0, 0, True), ('borel2', 3): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('borel2', 5): (1, 1, 0, 1, True, True, 1, 1, 0, False), ('borel2', 7): (1, 1, 0, 1, True, True, 1, 1, 0, False)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_radical(ALG[name], p)
    slim = {k: v for k, v in got.items() if k != "radical_basis"}
    profiles[f"{name}@{p}"] = slim
    tup = (got["killing_rank"], got["radical_dim"], got["centre_dim"], got["derived_dim"], got["centre_subset_radical"], got["radical_is_ideal"], got["derived_cap_radical_dim"], got["quotient_dim"], got["quotient_killing_rank"], got["quotient_killing_nondegenerate"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
for k,v in profiles.items():
    if v["radical_dim"] + v["killing_rank"] != v["dim"]:
        fails += 1; print("RADICAL-RANK FAIL", k)
    if not v["centre_subset_radical"]:
        fails += 1; print("CENTRE-NOT-IN-RADICAL", k)
    if not v["radical_is_ideal"]:
        fails += 1; print("RADICAL-NOT-IDEAL", k)
    if v["quotient_killing_rank"] > v["quotient_dim"]:
        fails += 1; print("QK-RANK FAIL", k)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
