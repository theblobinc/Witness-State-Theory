import json, sys
sys.path.insert(0, "src")
from lie_qcentroid import analyse_qcentroid, ALG

EXPECTED = {('sl3', 2): (0, 8, 1, 1, True, True), ('sl3', 3): (1, 8, 1, 9, False, True), ('sl3', 5): (0, 8, 1, 1, True, True), ('sl3', 7): (0, 8, 1, 1, True, True), ('sl2', 2): (1, 1, 3, 6, False, True), ('sl2', 3): (0, 3, 1, 1, True, True), ('sl2', 5): (0, 3, 1, 1, True, True), ('sl2', 7): (0, 3, 1, 1, True, True), ('heisenberg3', 2): (1, 1, 3, 6, False, True), ('heisenberg3', 3): (1, 1, 3, 4, False, True), ('heisenberg3', 5): (1, 1, 3, 4, False, True), ('heisenberg3', 7): (1, 1, 3, 4, False, True), ('abelian3', 2): (3, 0, 9, 9, False, True), ('abelian3', 3): (3, 0, 9, 9, False, True), ('abelian3', 5): (3, 0, 9, 9, False, True), ('abelian3', 7): (3, 0, 9, 9, False, True), ('affine2', 2): (0, 1, 1, 3, False, True), ('affine2', 3): (0, 1, 1, 1, True, True), ('affine2', 5): (0, 1, 1, 1, True, True), ('affine2', 7): (0, 1, 1, 1, True, True), ('borel2', 2): (2, 0, 4, 4, False, True), ('borel2', 3): (0, 1, 1, 1, True, True), ('borel2', 5): (0, 1, 1, 1, True, True), ('borel2', 7): (0, 1, 1, 1, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_qcentroid(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["centroid_dim"], got["qcentroid_dim"], got["qcentroid_commutative"], got["qcentroid_preserves_centre"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
