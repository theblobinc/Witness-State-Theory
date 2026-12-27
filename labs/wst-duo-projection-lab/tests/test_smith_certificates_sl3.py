import json, sys
sys.path.insert(0, "src")
from smith_certificates_sl3 import (SQUARE, BRACKET, PRIMES31,
    smith_certificate, smith_reduce_factors, rank_mod, rank_mod_p_predicted)

fails = 0
certs = {k: smith_certificate(M) for k, M in SQUARE.items()}
exp = {
 "ad_H1_sl3": ([1,1,1,1,2,2], [2], 6),
 "ad_H2_sl3": ([1,1,1,1,2,2], [2], 6),
 "ad_E12_sl3": ([1,1,1,1], [], 4),
 "killing_sl3": ([6,6,6,6,6,6,6,18], [2,3], 8),
}
for name, (s, exc, rk) in exp.items():
    c = certs[name]
    if c["s"] != s or c["exceptional"] != exc or c["rank_Q"] != rk: fails += 1
    if smith_reduce_factors([r[:] for r in SQUARE[name]]) != s: fails += 1
rank_cases = 0
for name, M in SQUARE.items():
    for p in PRIMES31:
        rank_cases += 1
        if rank_mod(M, p) != rank_mod_p_predicted(certs[name], p): fails += 1
# headline collapses: Killing form of sl3 vanishes mod 2 AND mod 3
if rank_mod(SQUARE["killing_sl3"], 2) != 0: fails += 1
if rank_mod(SQUARE["killing_sl3"], 3) != 0: fails += 1
if rank_mod(SQUARE["ad_H1_sl3"], 2) != 4: fails += 1
# bracket map of sl3: Smith diag all 1s (contrast sl2: (1,2,2)); full rank mod every p <= 31
bdiag = smith_reduce_factors([r[:] for r in BRACKET])
if bdiag != [1]*8: fails += 1
for p in PRIMES31:
    rank_cases += 1
    if rank_mod(BRACKET, p) != 8: fails += 1
out = {"failures": fails, "certificates": certs,
       "bracket_sl3_s": bdiag, "rank_cases": rank_cases}
print(json.dumps(out))
assert fails == 0, out
