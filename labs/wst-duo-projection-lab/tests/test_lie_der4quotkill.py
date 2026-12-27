import json, sys
sys.path.insert(0, "src")
from lie_der4quotkill import analyse_der4quotkill, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, 8, True), (8, 0, 8, True), (0, 0, 0, True)), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (8, 1, 7, False), (8, 1, 7, False), (1, 0, 1, True)), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, 0, False), (8, 8, 0, False), (0, 0, 0, True)), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, 0, False), (8, 8, 0, False), (0, 0, 0, True)), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, False), (6, 4, 2, False), (1, 0, 1, True)), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, False), (3, 3, 0, False), (0, 0, 0, True)), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, False), (3, 3, 0, False), (0, 0, 0, True)), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (3, 3, 0, False), (3, 3, 0, False), (0, 0, 0, True)), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, False), (6, 4, 2, False), (1, 0, 1, True)), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, False), (6, 4, 2, False), (1, 0, 1, True)), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (6, 1, 5, False), (6, 1, 5, False), (1, 0, 1, True)), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (6, 4, 2, False), (6, 4, 2, False), (1, 0, 1, True)), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (9, 0, 9, True), (8, 0, 8, True), (1, 0, 1, True)), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (10, 2, 8, False), (10, 2, 8, False), (2, 0, 2, True)), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 1, False), (8, 8, 0, False), (1, 0, 1, True)), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (9, 8, 1, False), (8, 8, 0, False), (1, 0, 1, True)), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (10, 5, 5, False), (10, 5, 5, False), (2, 0, 2, True)), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True)), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, 1, False), (2, 1, 1, False), (1, 0, 1, True))}

fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4quotkill(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    def kt(q):
        return (q["dim"], q["rank"], q["nullity"], q["zero"])
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], kt(got["der4kill"]), kt(got["qc"]), kt(got["qd"]))
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if got["qc"]["rank"] != got["der4kill"]["rank"]:
        fails += 1; print("QC RANK != DER4 RANK", name, p)
    if got["qd"]["rank"] != 0:
        fails += 1; print("QD RANK NONZERO", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
