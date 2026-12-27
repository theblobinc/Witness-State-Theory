import json, sys
sys.path.insert(0, "src")
from lie_quotient_series import analyse, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), ('sl3', 3): (1, 8, 7, [7, 7], [7, 7], 0, [0], [0]), ('sl3', 5): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), ('sl3', 7): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), ('sl2', 2): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), ('sl2', 3): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), ('sl2', 5): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), ('sl2', 7): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), ('heisenberg3', 2): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), ('heisenberg3', 3): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), ('heisenberg3', 5): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), ('heisenberg3', 7): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), ('abelian3', 2): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), ('abelian3', 3): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), ('abelian3', 5): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), ('abelian3', 7): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), ('affine2', 2): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('affine2', 3): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('affine2', 5): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('affine2', 7): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('borel2', 2): (2, 0, 0, [0], [0], 2, [2, 0], [2, 0]), ('borel2', 3): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('borel2', 5): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), ('borel2', 7): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0])}
fails = 0; profiles = {}
for (name,p),(cd,dd,qzd,qzds,qzls,qdd,qdds,qdls) in EXPECTED.items():
    got = analyse(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    ok = (got["centre_dim"]==cd and got["derived_dim"]==dd
      and got["quot_centre"]["dim"]==qzd and got["quot_centre"]["derived_series"]==qzds and got["quot_centre"]["lower_central_series"]==qzls
      and got["quot_derived"]["dim"]==qdd and got["quot_derived"]["derived_series"]==qdds and got["quot_derived"]["lower_central_series"]==qdls)
    if not ok:
        fails += 1; print("MISMATCH", name, p, got)
# universal checks: L/[L,L] is always abelian (derived series [d,0] or [0]);
# quotient dims add: dim L/Z + dim Z == dim L; same for derived.
for k,v in profiles.items():
    qd = v["quot_derived"]
    if qd["derived_series"] != ([qd["dim"],0] if qd["dim"] else [0]):
        fails += 1; print("ABELIANIZATION FAIL", k, qd)
    if v["quot_centre"]["dim"] + v["centre_dim"] != v["dim"]:
        fails += 1; print("DIM SUM FAIL", k, v)
    if v["quot_derived"]["dim"] + v["derived_dim"] != v["dim"]:
        fails += 1; print("DIM SUM FAIL D", k, v)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
