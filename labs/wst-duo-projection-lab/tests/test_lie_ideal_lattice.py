import json, sys
sys.path.insert(0, "src")
from lie_ideal_lattice import analyse_ideals, ALG

EXPECTED = {('sl3', 2): (2, (0, 8), True, True, False), ('sl3', 3): (3, (0, 1, 8), True, True, False), ('sl3', 5): (2, (0, 8), True, True, False), ('sl3', 7): (2, (0, 8), True, True, False), ('sl2', 2): (6, (0, 1, 2, 2, 2, 3), True, True, True), ('sl2', 3): (2, (0, 3), True, True, True), ('sl2', 5): (2, (0, 3), True, True, True), ('sl2', 7): (2, (0, 3), True, True, True), ('heisenberg3', 2): (6, (0, 1, 2, 2, 2, 3), True, True, True), ('heisenberg3', 3): (7, (0, 1, 2, 2, 2, 2, 3), True, True, True), ('heisenberg3', 5): (9, (0, 1, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('heisenberg3', 7): (11, (0, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('abelian3', 2): (16, (0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('abelian3', 3): (28, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('abelian3', 5): (64, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('abelian3', 7): (116, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), ('affine2', 2): (3, (0, 1, 2), True, True, True), ('affine2', 3): (3, (0, 1, 2), True, True, True), ('affine2', 5): (3, (0, 1, 2), True, True, True), ('affine2', 7): (3, (0, 1, 2), True, True, True), ('borel2', 2): (5, (0, 1, 1, 1, 2), True, True, True), ('borel2', 3): (3, (0, 1, 2), True, True, True), ('borel2', 5): (3, (0, 1, 2), True, True, True), ('borel2', 7): (3, (0, 1, 2), True, True, True)}
fails = 0; profiles = {}
for (name,p),(ni,dims,ci,di,ex) in EXPECTED.items():
    got = analyse_ideals(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    ok = (got["n_ideals"]==ni and tuple(got["ideal_dims"])==dims and got["centre_is_ideal"]==ci and got["derived_is_ideal"]==di and got["exhaustive"]==ex)
    if not ok:
        fails += 1; print("MISMATCH", name, p, got)
# universal: 0 and L are ideals; counts for heisenberg == p+4
for k,v in profiles.items():
    if v["ideal_dims"][0] != 0 or v["ideal_dims"][-1] != v["dim"]:
        fails += 1; print("ENDPOINT FAIL", k, v)
    name,p = k.rsplit("@",1)
    if name=="heisenberg3" and v["n_ideals"] != int(p)+4:
        fails += 1; print("HEIS COUNT FAIL", k, v)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
