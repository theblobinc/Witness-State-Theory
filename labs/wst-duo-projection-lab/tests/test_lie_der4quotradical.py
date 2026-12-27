import json, sys
sys.path.insert(0, "src")
from lie_der4quotradical import analyse_der4quotradical, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, 8, 8, True, True, False), (8, 0, 8, 8, True, True, False), (0, 0, 0, 0, True, True, True)), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (8, 1, 7, 7, True, True, False), (8, 1, 7, 7, True, True, False), (1, 0, 1, 1, True, True, True)), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, 0, 0, True, True, True), (8, 8, 0, 0, True, True, True), (0, 0, 0, 0, True, True, True)), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, 0, 0, True, True, True), (8, 8, 0, 0, True, True, True), (0, 0, 0, 0, True, True, True)), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, 2, True, True, True), (6, 4, 2, 2, True, True, True), (1, 0, 1, 1, True, True, True)), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, 0, True, True, True), (3, 3, 0, 0, True, True, True), (0, 0, 0, 0, True, True, True)), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, 0, True, True, True), (3, 3, 0, 0, True, True, True), (0, 0, 0, 0, True, True, True)), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, 0, True, True, True), (3, 3, 0, 0, True, True, True), (0, 0, 0, 0, True, True, True)), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, 2, True, True, True), (6, 4, 2, 2, True, True, True), (1, 0, 1, 1, True, True, True)), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, 2, True, True, True), (6, 4, 2, 2, True, True, True), (1, 0, 1, 1, True, True, True)), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (6, 1, 5, 5, True, True, False), (6, 1, 5, 5, True, True, False), (1, 0, 1, 1, True, True, True)), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, 2, True, True, True), (6, 4, 2, 2, True, True, True), (1, 0, 1, 1, True, True, True)), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (9, 0, 9, 9, True, True, False), (8, 0, 8, 8, True, True, False), (1, 0, 1, 1, True, True, True)), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (10, 2, 8, 8, True, True, False), (10, 2, 8, 8, True, True, False), (2, 0, 2, 2, True, True, True)), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 1, 1, True, True, True), (8, 8, 0, 0, True, True, True), (1, 0, 1, 1, True, True, True)), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 1, 1, True, True, True), (8, 8, 0, 0, True, True, True), (1, 0, 1, 1, True, True, True)), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (10, 5, 5, 5, True, True, True), (10, 5, 5, 5, True, True, True), (2, 0, 2, 2, True, True, True)), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True)), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, 1, True, True, True), (2, 1, 1, 1, True, True, True), (1, 0, 1, 1, True, True, True))}

fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4quotradical(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    def kt(q):
        return (q["dim"], q["rank"], q["nullity"], q["rad_dim"], q["centre_in_rad"], q["rad_ideal"], q["rad_abelian"])
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], kt(got["der4rad"]), kt(got["qc"]), kt(got["qd"]))
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    for q in (got["der4rad"], got["qc"], got["qd"]):
        if q["rad_dim"] != q["nullity"]:
            fails += 1; print("RAD DIM != NULLITY", name, p)
        if not q["centre_in_rad"]:
            fails += 1; print("CENTRE NOT IN RADICAL", name, p)
        if not q["rad_ideal"]:
            fails += 1; print("RADICAL NOT IDEAL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
