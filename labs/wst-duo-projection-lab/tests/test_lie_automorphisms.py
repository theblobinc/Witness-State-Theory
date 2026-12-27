import json, sys
sys.path.insert(0, "src")
from lie_automorphisms import analyse_aut, ALG

EXPECTED = {('sl2', 2): (1, 1, 24), ('sl2', 3): (0, 3, 24), ('sl2', 5): (0, 3, 120), ('sl2', 7): (0, 3, 336), ('heisenberg3', 2): (1, 1, 24), ('heisenberg3', 3): (1, 1, 432), ('heisenberg3', 5): (1, 1, 12000), ('heisenberg3', 7): (1, 1, 98784), ('abelian3', 2): (3, 0, 168), ('abelian3', 3): (3, 0, 11232), ('abelian3', 5): (3, 0, 1488000), ('abelian3', 7): (3, 0, 33784128), ('affine2', 2): (0, 1, 2), ('affine2', 3): (0, 1, 6), ('affine2', 5): (0, 1, 20), ('affine2', 7): (0, 1, 42), ('borel2', 2): (2, 0, 6), ('borel2', 3): (0, 1, 6), ('borel2', 5): (0, 1, 20), ('borel2', 7): (0, 1, 42)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_aut(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["aut_order"])
    if tup != exp or got["capped"]:
        fails += 1; print("MISMATCH", name, p, tup, exp, got["capped"])
def gl(n,p):
    o = 1
    for k in range(n): o *= p**n - p**k
    return o
for p in (2,3,5,7):
    if profiles[f"abelian3@{p}"]["aut_order"] != gl(3,p):
        fails += 1; print("GL3 FAIL", p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
