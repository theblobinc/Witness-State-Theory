import json, sys
sys.path.insert(0, "src")
from lie_der2centroid import analyse_der2centroid, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 0, 8, 1, True, True, True), ('sl3', 3): (1, 8, 8, 8, 0, 7, 1, True, True, True), ('sl3', 5): (0, 8, 8, 8, 0, 8, 1, True, True, True), ('sl3', 7): (0, 8, 8, 8, 0, 8, 1, True, True, True), ('sl2', 2): (1, 1, 6, 6, 0, 5, 1, True, True, True), ('sl2', 3): (0, 3, 3, 3, 0, 3, 1, True, True, True), ('sl2', 5): (0, 3, 3, 3, 0, 3, 1, True, True, True), ('sl2', 7): (0, 3, 3, 3, 0, 3, 1, True, True, True), ('heisenberg3', 2): (1, 1, 6, 6, 0, 5, 1, True, True, True), ('heisenberg3', 3): (1, 1, 6, 6, 0, 5, 1, True, True, True), ('heisenberg3', 5): (1, 1, 6, 6, 0, 5, 1, True, True, True), ('heisenberg3', 7): (1, 1, 6, 6, 0, 5, 1, True, True, True), ('abelian3', 2): (3, 0, 9, 9, 1, 8, 2, False, True, True), ('abelian3', 3): (3, 0, 9, 9, 1, 7, 3, False, False, True), ('abelian3', 5): (3, 0, 9, 9, 1, 8, 2, False, True, True), ('abelian3', 7): (3, 0, 9, 9, 1, 8, 2, False, True, True), ('affine2', 2): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('affine2', 3): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('affine2', 5): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('affine2', 7): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('borel2', 2): (2, 0, 4, 7, 0, 6, 1, True, True, True), ('borel2', 3): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('borel2', 5): (0, 1, 2, 2, 0, 1, 1, True, True, True), ('borel2', 7): (0, 1, 2, 2, 0, 1, 1, True, True, True)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der2centroid(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der2_centre_dim"], got["der2_derived_dim"], got["der2centroid_dim"], got["der2centroid_is_scalars"], got["der2centroid_commutative"], got["der2centroid_preserves_centre"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
