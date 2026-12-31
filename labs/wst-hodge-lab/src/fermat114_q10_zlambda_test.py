#!/usr/bin/env python3
"""Q10 (BACKEND-WORK-QUEUE-20261230): product/join image profiles at degree
114 paired against the bridge obstruction vector z_lambda.
Work_id: fermat114-seed-search-20261230 (Q10 contingent item).
Exact integer arithmetic, stdlib only. z_lambda = n/9 with n the integer
vector printed in docs/FERMAT-114-BRIDGE-CONSTRUCTION-20261230.md section 3
and recorded as fractions in witnesses/fermat114-bridge-construction-20261230.json.
Pairing of a profile p against z_lambda is (p.n)/9, computed in integers.
"""
import json, sys
from fractions import Fraction
from itertools import combinations_with_replacement
from math import gcd
from collections import defaultdict, Counter

M = 114
N = 56
U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
H = tuple(u for u in U if 2 * u < M)

N_VEC = (4, 2, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,
         0, 2, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,
         4, 0, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,  4, 2, 0, -2, -4, 0,  4, 2)

def profile(word, m):
    n = (m - 1) // 2
    v = [0] * n
    for a in word:
        if 2 * a < m:
            v[a - 1] += 1
        elif 2 * a > m:
            v[m - a - 1] -= 1
    return tuple(v)

def enc(w):
    e = 0
    for a in w:
        e = e * 128 + a
    return e

def dec(e, L):
    w = []
    for _ in range(L):
        w.append(e % 128)
        e //= 128
    return tuple(reversed(w))

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

def main():
    wpath, bpath, opath = sys.argv[1], sys.argv[2], sys.argv[3]
    W = json.load(open(wpath))
    B = json.load(open(bpath))
    LAM = W["lambda"]

    def g(a):
        if a < 57:
            return LAM[a - 1]
        if a == 57:
            return 0
        return -LAM[113 - a]

    def lam_word(w):
        return sum(g(a) for a in w)

    R = {}

    # ---- z_lambda verification (two independent sources + defining values)
    z = [Fraction(s) for s in B["results"]["z_lambda"]]
    zv = {}
    zv["json_matches_doc_vector_over_9"] = all(
        z[i] == Fraction(N_VEC[i], 9) for i in range(N))
    zv["lambda_of_z_lambda"] = str(sum(Fraction(LAM[i]) * z[i] for i in range(N)))
    zv["z_self_dot"] = str(sum(x * x for x in z))
    zv["lam_dot_n"] = dot(LAM, N_VEC)          # == 40 iff lambda(z) = 40/9
    zv["n_dot_n"] = dot(N_VEC, N_VEC)          # == 360 iff z.z = 40/9
    zv["orthogonal_to_all_146_generators"] = all(
        dot(gen["profile"], N_VEC) == 0
        for gen in W["quadruple_first_difference_generators"])
    R["z_lambda_verification"] = zv

    # ---- full census at 114 (triple key-groups), identity p.z == lambda(p)
    groups = defaultdict(list)
    for t in combinations_with_replacement(range(1, M), 3):
        key = tuple(sum(u * x % M for x in t) for u in H)
        groups[key].append(t)
    G3 = {}
    for grp in groups.values():
        for t in grp:
            G3[t] = sum(g(x) for x in t)
    census = {}
    for grp in groups.values():
        for t1 in grp:
            for t2 in grp:
                w = tuple(sorted(t1 + tuple(M - x for x in t2)))
                census[enc(w)] = G3[t1] - G3[t2]
    identity_fail = 0
    profs = {}
    for e, lam in census.items():
        w = dec(e, 6)
        p = profile(w, M)
        profs[e] = p
        if dot(p, N_VEC) != 9 * lam:
            identity_fail += 1
    R["census_identity"] = {
        "distinct_sextuples": len(census),
        "identity_p_dot_z_equals_lambda_failures": identity_fail,
    }

    # ---- positive control: the 108 exceptional members pair to +-2
    members = [tuple(m) for orb in W["exceptional_orbits"] for m in orb["members"]]
    ctrl = Counter(Fraction(dot(profile(m, M), N_VEC), 9) for m in members)
    R["positive_control_exceptional_pairings"] = {
        str(k): v for k, v in sorted(ctrl.items(), key=lambda kv: str(kv[0]))}

    # ---- Family A: block product / direct join images (decomposable census)
    def decomp(w):
        return any(sum(w[i] for i in range(6) if mask >> i & 1) % M == 0
                   for mask in range(1, (1 << 6) - 1))
    dec_nonzero = 0
    dec_total = 0
    for e in census:
        w = dec(e, 6)
        if decomp(w):
            dec_total += 1
            if dot(profs[e], N_VEC) != 0:
                dec_nonzero += 1
    R["familyA_block_products_direct_joins"] = {
        "decomposable_sextuples_tested": dec_total,
        "nonzero_pairings": dec_nonzero,
    }

    # ---- quadruple census; Family B: joins with (57,57) cancellation
    pgroups = defaultdict(list)
    for pr in combinations_with_replacement(range(1, M), 2):
        key = tuple(sum(u * x % M for x in pr) for u in H)
        pgroups[key].append(pr)
    quads = set()
    for grp in pgroups.values():
        for p1 in grp:
            for p2 in grp:
                quads.add(enc(tuple(sorted(p1 + tuple(M - x for x in p2)))))
    quad_words = [dec(e, 4) for e in sorted(quads)]
    quad_nonzero = sum(1 for w in quad_words if dot(profile(w, M), N_VEC) != 0)
    by57 = defaultdict(list)
    for w in quad_words:
        by57[w.count(57)].append(w)
    jc = set()
    pairs_examined = 0
    sources = []
    for c in (1, 2, 3, 4):
        if c in by57:
            sources.append(by57[c])
    allw = quad_words
    heavy = [w for c in (2, 3, 4) for w in by57.get(c, [])]
    ones = by57.get(1, [])
    for w1 in heavy:
        for w2 in allw:
            pairs_examined += 1
            u = tuple(sorted(w1 + w2))
            lst = list(u)
            lst.remove(57)
            lst.remove(57)
            jc.add(enc(tuple(lst)))
    for i in range(len(ones)):
        for j in range(i, len(ones)):
            pairs_examined += 1
            u = tuple(sorted(ones[i] + ones[j]))
            lst = list(u)
            lst.remove(57)
            lst.remove(57)
            jc.add(enc(tuple(lst)))
    jc_nonzero = 0
    for e in jc:
        w = dec(e, 6)
        if dot(profile(w, M), N_VEC) != 0:
            jc_nonzero += 1
    R["familyB_joins_with_cancellation"] = {
        "quadruple_words": len(quad_words),
        "quadruple_profiles_nonzero_pairing": quad_nonzero,
        "pairs_examined": pairs_examined,
        "distinct_join_cancel_sextuples": len(jc),
        "nonzero_pairings": jc_nonzero,
        "join_cancel_subset_of_census": sum(1 for e in jc if e in census),
    }

    # ---- split-plane class profiles (bridge doc section 5, candidate 1)
    pair_types = [(r, M - r) for r in range(1, 57)] + [(57, 57)]
    sp_total = 0
    sp_nonzero_profile = 0
    for combo in combinations_with_replacement(range(len(pair_types)), 3):
        w = []
        for t in combo:
            w.extend(pair_types[t])
        sp_total += 1
        if profile(tuple(sorted(w)), M) != (0,) * N:
            sp_nonzero_profile += 1
    R["split_plane_classes"] = {
        "support_multisets_per_pairing": sp_total,
        "support_profiles_nonzero": sp_nonzero_profile,
        "pairings": 15,
        "ordered_support_characters_per_pairing": 113 ** 3,
        "presented_planes": 15 * 114 ** 3,
        "class_pairing": "0 for every plane class (every support profile is "
                         "the zero vector, so any coefficient combination "
                         "pairs to 0 against z_lambda)",
    }

    # ---- mixed CI support (continuity with the seed search, family 2b)
    def T(a):
        return ((-2 * a) % M, a, (a + 57) % M)
    blocks = [T(a) for a in range(1, M) if a != 57]
    mixed = sorted({tuple(sorted(b1 + b2)) for b1 in blocks for b2 in blocks})
    R["mixed_ci_support"] = {
        "distinct_sextuples": len(mixed),
        "nonzero_pairings": sum(
            1 for w in mixed if dot(profile(w, M), N_VEC) != 0),
    }

    # ---- supplementary: power-map images under the z_lambda pairing
    pm = {}
    for e in (2, 3, 6, 19, 38, 57):
        n2 = M // e
        u2 = tuple(u for u in range(1, n2) if gcd(u, n2) == 1)
        h2 = tuple(u for u in u2 if 2 * u < n2)
        gr = defaultdict(list)
        for t in combinations_with_replacement(range(1, n2), 3):
            key = tuple(sum(u * x % n2 for x in t) for u in h2)
            gr[key].append(t)
        words = set()
        for grp in gr.values():
            for t1 in grp:
                for t2 in grp:
                    words.add(enc(tuple(sorted(
                        t1 + tuple(n2 - x for x in t2)))))
        nz = 0
        for we in words:
            w = dec(we, 6)
            img = tuple(e * a for a in w)
            if dot(profile(img, M), N_VEC) != 0:
                nz += 1
        pm[str(e)] = {"downstairs_degree": n2,
                      "distinct_downstairs_sextuples": len(words),
                      "nonzero_pairings": nz}
    R["supplementary_power_map_images"] = pm

    with open(opath, "w") as f:
        json.dump(R, f, sort_keys=True, indent=1)
    print("q10 test done")

if __name__ == "__main__":
    main()
