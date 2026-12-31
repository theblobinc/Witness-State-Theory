#!/usr/bin/env python3
# Verify the adjudication's recorded coefficient vectors (share fermat114-carrier-verify-20261230.json,
# S5_lattice.prime_ells_2_3_19.relations) by exact multiplication in profile coordinates.
import json, sys, os, hashlib

M = 114; N = 56
def profile(word):
    v = [0] * N
    for a in word:
        a %= M
        assert a != 0
        if 2 * a < M: v[a - 1] += 1
        elif 2 * a > M: v[M - a - 1] -= 1
    return tuple(v)

def s_word(l, a):
    return [(a + (M * j) // l) % M for j in range(l)] + [(-l * a) % M]

CHI = [(5, 1, 108), (25, 57, 32), (39, 109, 80), (43, 82, 103)]
BETA = profile(tuple(x for t in CHI for x in t))
RHO = profile((23, 41, 64, 66, 71, 77))
REPS = [profile(r) for r in [(1, 7, 78, 79, 86, 91), (1, 13, 43, 72, 103, 110), (1, 13, 43, 80, 102, 103)]]
TARGETS = {"beta_minus_rho": tuple(x - y for x, y in zip(BETA, RHO)),
           "rep0_minus_beta": tuple(x - y for x, y in zip(REPS[0], BETA)),
           "rep1_minus_beta": tuple(x - y for x, y in zip(REPS[1], BETA)),
           "rep2_minus_beta": tuple(x - y for x, y in zip(REPS[2], BETA))}

cands = ["/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/fermat114-carrier-verify-20261230.json",
         "/srv/xavi-recurrence-vm1-prepare/fermat114-carrier-verify-20261230.json"]
path = next(p for p in cands if os.path.exists(p))
raw = open(path, "rb").read()
d = json.loads(raw)
rels = d["S5_lattice"]["prime_ells_2_3_19"]["relations"]
out = {"verify_json_path": path, "verify_json_sha256": hashlib.sha256(raw).hexdigest(), "checks": {}}
for name, tgt in TARGETS.items():
    rd = rels[name]
    acc = [0] * N
    for key, c in rd.items():
        l = int(key[1:key.index("(")]); a = int(key[key.index("(") + 1:-1])
        pv = profile(s_word(l, a))
        for j in range(N): acc[j] += c * pv[j]
    out["checks"][name] = {"recorded_vector_multiplies_to_target": tuple(acc) == tgt,
                           "nonzero_terms": sum(1 for v in rd.values() if v),
                           "max_abs_coeff": max(abs(v) for v in rd.values())}
print(json.dumps(out, indent=1, sort_keys=True))
