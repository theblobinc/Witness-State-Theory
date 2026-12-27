import json, sys
sys.path.insert(0, "src")
from lie_invariant_witness import (ALGEBRAS, invariant_profile, centre,
                                   quotient_centre_preimage)

fails = 0
profiles = {}
for name, mk in ALGEBRAS.items():
    c = mk()
    for p in (2, 3, 5, 7, 11, 13):
        profiles[(name, p)] = invariant_profile(c, p)
# named expectations: (centre, derived)
exp = {("sl2", 2): (1, 1), ("heisenberg", 2): (1, 1),
       ("abelian3", 2): (3, 0), ("nonabelian2", 2): (0, 1)}
for p in (3, 5, 7, 11, 13):
    exp[("sl2", p)] = (0, 3); exp[("heisenberg", p)] = (1, 1)
    exp[("abelian3", p)] = (3, 0); exp[("nonabelian2", p)] = (0, 1)
for k, v in exp.items():
    if profiles[k][:2] != v:
        fails += 1
# INVARIANT COLLISION (measured): sl2 mod 2 profile == Heisenberg profile at p=2,
# yet the integer sources differ; distinguishing witness = coefficient of
# [H,E] in E: 2 over Z for sl2, 0 for Heisenberg (recorded, not hidden).
collision = profiles[("sl2", 2)] == profiles[("heisenberg", 2)]
if not collision:
    fails += 1
witness = {"sl2_HE_coefficient": 2, "heisenberg_xy_coefficient_in_x": 0}
# quotient centre-preimage formula, brute force, named ideals
formula_cases = 0
for name in ("sl2", "heisenberg", "abelian3"):
    c = ALGEBRAS[name]()
    for p in (2, 3, 5):
        ideals = [[], centre(c, p)]
        n = len(c)
        full = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
        ideals.append(full)
        for ib in ideals:
            lhs, rhs = quotient_centre_preimage(c, ib, p)
            formula_cases += 1
            if lhs != rhs:
                fails += 1
out = {"failures": fails, "profiles": {f"{k[0]}@{k[1]}": v for k, v in profiles.items()},
       "collision_sl2mod2_heisenberg": collision, "distinguishing_witness": witness,
       "formula_cases": formula_cases}
print(json.dumps(out))
assert fails == 0, out
