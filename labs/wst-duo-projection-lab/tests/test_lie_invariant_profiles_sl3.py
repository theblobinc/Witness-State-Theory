import json, sys
sys.path.insert(0, "src")
from lie_invariant_profiles_sl3 import ALGEBRAS, PRIMES, profile

fails = 0
prof = {f"{n}@{p}": profile(B, p) for n, B in ALGEBRAS.items() for p in PRIMES}
exp = {
 "sl3@2": (0, 8, 0), "sl3@3": (1, 8, 0), "sl3@5": (0, 8, 8), "sl3@7": (0, 8, 8),
 "sl2@2": (1, 1, 0), "sl2@3": (0, 3, 3), "sl2@5": (0, 3, 3), "sl2@7": (0, 3, 3),
 "heisenberg3@2": (1, 1, 0), "heisenberg3@3": (1, 1, 0),
 "heisenberg3@5": (1, 1, 0), "heisenberg3@7": (1, 1, 0),
 "abelian3@2": (3, 0, 0), "abelian3@3": (3, 0, 0),
 "abelian3@5": (3, 0, 0), "abelian3@7": (3, 0, 0),
}
for k, v in exp.items():
    if tuple(prof[k]["profile"]) != v: fails += 1
# centre of sl3 is nontrivial EXACTLY at p = 3 among tested primes (p divides 3)
if [p for p in PRIMES if prof[f"sl3@{p}"]["centre"] > 0] != [3]: fails += 1
# sl3 perfect (derived = whole algebra) at every tested prime
if any(prof[f"sl3@{p}"]["derived"] != 8 for p in PRIMES): fails += 1
# Killing rank of sl3: 0 exactly at the Smith exceptional primes {2,3} (step 456)
if [p for p in PRIMES if prof[f"sl3@{p}"]["killing_rank"] == 0] != [2, 3]: fails += 1
# MEASURED COLLISIONS (profile = centre, derived, Killing rank):
collisions = []
keys = sorted(prof)
for i, a in enumerate(keys):
    for b in keys[i+1:]:
        if prof[a]["dim"] == prof[b]["dim"] and prof[a]["profile"] == prof[b]["profile"]:
            collisions.append([a, b])
for pair in (["heisenberg3@2", "sl2@2"], ["sl3@5", "sl3@7"], ["sl2@3", "sl2@5"]):
    if pair not in collisions: fails += 1
# distinguishing witness for the headline collision: integer [H,E] coefficient
# is 2 in sl2 but 0 in Heisenberg (invisible in the mod-2 profile, step 454)
witness = {"pair": ["sl2@2", "heisenberg3@2"], "quantity": "[H,E] coefficient of E over Z",
           "sl2": 2, "heisenberg3": 0}
out = {"failures": fails, "profiles": {k: v["profile"] for k, v in prof.items()},
       "collisions": collisions, "distinguishing_witness": witness,
       "cases": len(prof)}
print(json.dumps(out))
assert fails == 0, out
