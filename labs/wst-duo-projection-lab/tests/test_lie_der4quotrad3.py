import json, sys
sys.path.insert(0, "src")
from lie_der4quotrad3 import analyse_der4quotrad3, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (8, 8, (8, 8), 8, False, 0), (8, 8, (8, 8), 8, False, 0), (0, 0, (0,), 0, True, 0)), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (8, 7, (7, 7), 7, False, 0), (8, 7, (7, 7), 7, False, 0), (1, 1, (1, 1), 1, False, 0)), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, (0,), 0, True, 0), (8, 0, (0,), 0, True, 0), (0, 0, (0,), 0, True, 0)), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (8, 0, (0,), 0, True, 0), (8, 0, (0,), 0, True, 0), (0, 0, (0,), 0, True, 0)), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, (2, 2), 2, False, 0), (6, 2, (2, 2), 2, False, 0), (1, 1, (1, 1), 1, False, 0)), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, (0,), 0, True, 0), (3, 0, (0,), 0, True, 0), (0, 0, (0,), 0, True, 0)), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, (0,), 0, True, 0), (3, 0, (0,), 0, True, 0), (0, 0, (0,), 0, True, 0)), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (3, 0, (0,), 0, True, 0), (3, 0, (0,), 0, True, 0), (0, 0, (0,), 0, True, 0)), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, (2, 2), 2, False, 0), (6, 2, (2, 2), 2, False, 0), (1, 1, (1, 1), 1, False, 0)), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, (2, 2), 2, False, 0), (6, 2, (2, 2), 2, False, 0), (1, 1, (1, 1), 1, False, 0)), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (6, 5, (5, 5), 5, False, 0), (6, 5, (5, 5), 5, False, 0), (1, 1, (1, 1), 1, False, 0)), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (6, 2, (2, 2), 2, False, 0), (6, 2, (2, 2), 2, False, 0), (1, 1, (1, 1), 1, False, 0)), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (9, 9, (9, 9), 9, False, 0), (8, 8, (8, 8), 8, False, 0), (1, 1, (1, 1), 1, False, 0)), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (10, 8, (8, 8), 8, False, 0), (10, 8, (8, 8), 8, False, 0), (2, 2, (2, 2), 2, False, 0)), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (9, 1, (1, 1), 1, False, 0), (8, 0, (0,), 0, True, 0), (1, 1, (1, 1), 1, False, 0)), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (9, 1, (1, 1), 1, False, 0), (8, 0, (0,), 0, True, 0), (1, 1, (1, 1), 1, False, 0)), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (10, 5, (5, 5), 5, False, 0), (10, 5, (5, 5), 5, False, 0), (2, 2, (2, 2), 2, False, 0)), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0)), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (2, 1, (1, 1), 1, False, 0), (2, 1, (1, 1), 1, False, 0), (1, 1, (1, 1), 1, False, 0))}

fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4quotrad3(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    def kt(q):
        return (q["dim"], q["rad_dim"], tuple(q["rad_tower_dims"]), q["rad_tower_terminal"], q["rad_tower_reaches_zero"], q["rad_mod_rad2_dim"])
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], kt(got["der4rad3"]), kt(got["qc"]), kt(got["qd"]))
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    for q in (got["der4rad3"], got["qc"], got["qd"]):
        t = q["rad_tower_dims"]
        if any(t[i] < t[i+1] for i in range(len(t)-1)):
            fails += 1; print("TOWER NOT NONINCREASING", name, p, t)
        if t[0] != q["rad_dim"]:
            fails += 1; print("TOWER HEAD != RAD_DIM", name, p)
        if q["rad2_dim"] != q["rad_dim"]:
            fails += 1; print("RADICAL NOT IDEMPOTENT IN SAMPLE", name, p, q["rad_dim"], q["rad2_dim"])
        if q["rad_mod_rad2_dim"] != 0:
            fails += 1; print("RAD MOD RAD2 NONZERO", name, p)
        if q["rad_tower_reaches_zero"] != (q["rad_dim"] == 0):
            fails += 1; print("REACHES ZERO IFF RAD ZERO FAILS", name, p)
        if q["rad_tower_len"] > 2:
            fails += 1; print("TOWER LEN > 2", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
