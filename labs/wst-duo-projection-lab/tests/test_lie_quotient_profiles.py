import json, sys
sys.path.insert(0, "src")
from lie_quotient_profiles import ALGEBRAS, PRIMES, analyse

fails = 0
prof = {f"{n}@{p}": analyse(B, p) for n, B in ALGEBRAS.items() for p in PRIMES}
exp = {'sl3@2': {'centre': 0, 'derived': 8, 'centralizers': [4, 4, 4, 4, 4, 4, 4, 4], 'quotient': {'dim': 8, 'centre': 0, 'derived': 8}}, 'sl3@3': {'centre': 1, 'derived': 8, 'centralizers': [4, 4, 4, 4, 4, 4, 2, 2], 'quotient': {'dim': 7, 'centre': 0, 'derived': 7}}, 'sl3@5': {'centre': 0, 'derived': 8, 'centralizers': [4, 4, 4, 4, 4, 4, 2, 2], 'quotient': {'dim': 8, 'centre': 0, 'derived': 8}}, 'sl3@7': {'centre': 0, 'derived': 8, 'centralizers': [4, 4, 4, 4, 4, 4, 2, 2], 'quotient': {'dim': 8, 'centre': 0, 'derived': 8}}, 'sl2@2': {'centre': 1, 'derived': 1, 'centralizers': [2, 2, 3], 'quotient': {'dim': 2, 'centre': 2, 'derived': 0}}, 'sl2@3': {'centre': 0, 'derived': 3, 'centralizers': [1, 1, 1], 'quotient': {'dim': 3, 'centre': 0, 'derived': 3}}, 'sl2@5': {'centre': 0, 'derived': 3, 'centralizers': [1, 1, 1], 'quotient': {'dim': 3, 'centre': 0, 'derived': 3}}, 'sl2@7': {'centre': 0, 'derived': 3, 'centralizers': [1, 1, 1], 'quotient': {'dim': 3, 'centre': 0, 'derived': 3}}, 'heisenberg3@2': {'centre': 1, 'derived': 1, 'centralizers': [2, 2, 3], 'quotient': {'dim': 2, 'centre': 2, 'derived': 0}}, 'abelian3@2': {'centre': 3, 'derived': 0, 'centralizers': [3, 3, 3], 'quotient': {'dim': 0, 'centre': 0, 'derived': 0}}, 'heisenberg3@3': {'centre': 1, 'derived': 1, 'centralizers': [2, 2, 3], 'quotient': {'dim': 2, 'centre': 2, 'derived': 0}}, 'abelian3@3': {'centre': 3, 'derived': 0, 'centralizers': [3, 3, 3], 'quotient': {'dim': 0, 'centre': 0, 'derived': 0}}, 'heisenberg3@5': {'centre': 1, 'derived': 1, 'centralizers': [2, 2, 3], 'quotient': {'dim': 2, 'centre': 2, 'derived': 0}}, 'abelian3@5': {'centre': 3, 'derived': 0, 'centralizers': [3, 3, 3], 'quotient': {'dim': 0, 'centre': 0, 'derived': 0}}, 'heisenberg3@7': {'centre': 1, 'derived': 1, 'centralizers': [2, 2, 3], 'quotient': {'dim': 2, 'centre': 2, 'derived': 0}}, 'abelian3@7': {'centre': 3, 'derived': 0, 'centralizers': [3, 3, 3], 'quotient': {'dim': 0, 'centre': 0, 'derived': 0}}}
for k, v in exp.items():
    got = {kk: prof[k][kk] for kk in ("centre", "derived", "centralizers", "quotient")}
    if got != v: fails += 1; print("MISMATCH", k, got, v)
q = prof["sl3@3"]["quotient"]
if not (q["dim"] == 7 and q["centre"] == 0 and q["derived"] == 7): fails += 1
if prof["sl2@2"] != prof["heisenberg3@2"]: fails += 1
if not (prof["sl3@2"]["centralizers"][6] == 4 and all(prof[f"sl3@{p}"]["centralizers"][6] == 2 for p in (3,5,7))): fails += 1
if any(prof[k]["quotient"]["dim"] != prof[k]["dim"] - prof[k]["centre"] for k in prof): fails += 1
witness = {"pair": ["sl2@2", "heisenberg3@2"], "quantity": "[H,E] coefficient of E over Z", "sl2": 2, "heisenberg3": 0}
out = {"failures": fails, "profiles": prof, "distinguishing_witness": witness, "cases": len(prof)}
print(json.dumps(out))
assert fails == 0, out
