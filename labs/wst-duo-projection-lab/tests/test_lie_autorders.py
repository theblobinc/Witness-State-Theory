import json, sys
sys.path.insert(0, "src")
from lie_autorders import analyse_aut, gl_order, ALG

EXPECTED = {'affine2@2': 2, 'affine2@3': 6, 'affine2@5': 20, 'affine2@7': 42, 'borel2@2': 6, 'borel2@3': 6, 'borel2@5': 20, 'borel2@7': 42, 'sl2@2': 24, 'sl2@3': 24, 'sl2@5': 120, 'heisenberg3@2': 24, 'heisenberg3@3': 432, 'heisenberg3@5': 12000, 'abelian3@2': 168, 'abelian3@3': 11232, 'abelian3@5': 1488000}

fails = 0; profiles = {}
for key, exp in EXPECTED.items():
    name, p = key.rsplit("@", 1); p = int(p)
    got = analyse_aut(name, p)
    profiles[key] = got["aut_order"]
    if got["aut_order"] != exp:
        fails += 1; print("MISMATCH", key, got["aut_order"], exp)
    if got["aut_order"] <= 0:
        fails += 1; print("NONPOSITIVE", key)
for p in (2, 3, 5):
    if profiles[f"abelian3@{p}"] != gl_order(3, p):
        fails += 1; print("ABELIAN != GL(3,p)", p)
for p in (2, 3, 5, 7):
    if profiles[f"affine2@{p}"] != p * (p - 1):
        fails += 1; print("AFFINE != p(p-1)", p)
for p in (3, 5):
    if profiles[f"heisenberg3@{p}"] != p**3 * (p**2 - 1) * (p - 1):
        fails += 1; print("HEIS != p^3(p^2-1)(p-1)", p)
if profiles["sl2@2"] != profiles["heisenberg3@2"]:
    fails += 1; print("SL2@2 != HEIS@2")
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
