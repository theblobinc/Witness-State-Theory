import json, sys
sys.path.insert(0, "src")
from lie_centroid import analyse_centroid, ALG

EXPECTED = {('sl3', 2): (0, 8, 1, True, True, True), ('sl3', 3): (1, 8, 1, True, True, True), ('sl3', 5): (0, 8, 1, True, True, True), ('sl3', 7): (0, 8, 1, True, True, True), ('sl2', 2): (1, 1, 3, False, True, True), ('sl2', 3): (0, 3, 1, True, True, True), ('sl2', 5): (0, 3, 1, True, True, True), ('sl2', 7): (0, 3, 1, True, True, True), ('heisenberg3', 2): (1, 1, 3, False, True, True), ('heisenberg3', 3): (1, 1, 3, False, True, True), ('heisenberg3', 5): (1, 1, 3, False, True, True), ('heisenberg3', 7): (1, 1, 3, False, True, True), ('abelian3', 2): (3, 0, 9, False, False, True), ('abelian3', 3): (3, 0, 9, False, False, True), ('abelian3', 5): (3, 0, 9, False, False, True), ('abelian3', 7): (3, 0, 9, False, False, True), ('affine2', 2): (0, 1, 1, True, True, True), ('affine2', 3): (0, 1, 1, True, True, True), ('affine2', 5): (0, 1, 1, True, True, True), ('affine2', 7): (0, 1, 1, True, True, True), ('borel2', 2): (2, 0, 4, False, False, True), ('borel2', 3): (0, 1, 1, True, True, True), ('borel2', 5): (0, 1, 1, True, True, True), ('borel2', 7): (0, 1, 1, True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_centroid(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["centroid_dim"], got["centroid_is_scalars"], got["centroid_commutative"], got["centroid_preserves_centre"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
