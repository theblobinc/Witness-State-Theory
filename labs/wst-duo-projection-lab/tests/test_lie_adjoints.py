import json, sys
sys.path.insert(0, "src")
from lie_adjoints import analyse_adjoints, ALG

EXPECTED = {('sl3', 2): ((4, 4, 4, 4, 4, 4, 4, 4), (4, 4, 4, 4, 4, 4, 4, 4), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), ('sl3', 3): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 1), ('sl3', 5): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), ('sl3', 7): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), ('sl2', 2): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), ('sl2', 3): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), ('sl2', 5): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), ('sl2', 7): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), ('heisenberg3', 2): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), ('heisenberg3', 3): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), ('heisenberg3', 5): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), ('heisenberg3', 7): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), ('abelian3', 2): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), ('abelian3', 3): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), ('abelian3', 5): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), ('abelian3', 7): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), ('affine2', 2): ((1, 1), (1, 1), (1, 0), False, 0), ('affine2', 3): ((1, 1), (1, 1), (1, 0), False, 0), ('affine2', 5): ((1, 1), (1, 1), (1, 0), False, 0), ('affine2', 7): ((1, 1), (1, 1), (1, 0), False, 0), ('borel2', 2): ((0, 0), (2, 2), (0, 0), True, 2), ('borel2', 3): ((1, 1), (1, 1), (2, 0), False, 0), ('borel2', 5): ((1, 1), (1, 1), (2, 0), False, 0), ('borel2', 7): ((1, 1), (1, 1), (2, 0), False, 0)}
fails = 0; profiles = {}
for (name,p),(rk,nu,tr,an,zd) in EXPECTED.items():
    got = analyse_adjoints(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    ok = (tuple(got["ad_ranks"])==rk and tuple(got["ad_nullities"])==nu and tuple(got["ad_traces"])==tr and got["all_ad_nilpotent"]==an and got["centre_dim"]==zd)
    if not ok:
        fails += 1; print("MISMATCH", name, p, got)
for k,v in profiles.items():
    if sum(v["ad_ranks"]) + sum(v["ad_nullities"]) != v["dim"]*v["dim"]:
        fails += 1; print("RANK-NULLITY FAIL", k, v)
    if any((rk==0) != (nu==v["dim"]) for rk,nu in zip(v["ad_ranks"], v["ad_nullities"])):
        fails += 1; print("CENTRAL BASIS FAIL", k, v)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
