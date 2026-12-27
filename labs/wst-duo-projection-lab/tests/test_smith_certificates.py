import json, random, sys
sys.path.insert(0, "src")
from smith_certificates import (MAPS, PRIMES31, smith_certificate,
                                rank_mod, rank_mod_p_predicted)

fails = 0
certs = {}
for name, M in MAPS.items():
    certs[name] = smith_certificate(M)
exp = {  # name: (s, exceptional, rank_Q)
 "ad_H": ([2, 2], [2], 2),
 "ad_E": ([1, 2], [2], 2),
 "ad_F": ([1, 2], [2], 2),
 "bracket_sl2": ([1, 2, 2], [2], 3),
 "killing_sl2": ([4, 4, 8], [2], 3),
 "bracket_heisenberg": ([1], [], 1),
 "bracket_abelian3": ([], [], 0),
}
for name, (s, exc, rk) in exp.items():
    c = certs[name]
    if c["s"] != s or c["exceptional"] != exc or c["rank_Q"] != rk:
        fails += 1
# certificate predicts every F_p rank, p <= 31, for every named map
rank_cases = 0
for name, M in MAPS.items():
    for p in PRIMES31:
        rank_cases += 1
        if rank_mod(M, p) != rank_mod_p_predicted(certs[name], p):
            fails += 1
# named rank drops: ad_H and Killing vanish mod 2; bracket drops 3 -> 1 mod 2
if rank_mod(MAPS["ad_H"], 2) != 0: fails += 1
if rank_mod(MAPS["killing_sl2"], 2) != 0: fails += 1
if rank_mod(MAPS["bracket_sl2"], 2) != 1: fails += 1
# random cross-check of the rank formula (determinantal certificate vs direct)
rng = random.Random(455)
trials = 0
for _ in range(300):
    m = rng.randint(1, 4); n = rng.randint(1, 4)
    M = [[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)]
    cert = smith_certificate(M)
    for p in PRIMES31:
        trials += 1
        if rank_mod(M, p) != rank_mod_p_predicted(cert, p):
            fails += 1
out = {"failures": fails,
       "certificates": {k: v for k, v in certs.items()},
       "rank_cases": rank_cases, "random_rank_trials": trials}
print(json.dumps(out))
assert fails == 0, out
