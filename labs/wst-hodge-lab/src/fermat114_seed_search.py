#!/usr/bin/env python3
"""Fermat-114 seed-cycle search at the signed-profile level.
SPDX-License-Identifier: MIT
Work_id: fermat114-seed-search-20261230.

Exact integer arithmetic, stdlib only. Reads the verified witness
witnesses/fermat114-rank38-37.json (sha256 000ce8ca...) and evaluates, for
three classical cycle families, the signed profile p and the separating
functional lambda of every candidate's character support:

  Family 1: linear planes from coordinate pairings with root-of-unity
            scalings (15 matchings x 114^3 scaling triples).
  Family 2: Aoki-Shioda type at degree 114: (2a) the witness-recorded
            standard Aoki parameters 4 and 5; (2b) the in-tree degree-114
            mixed complete-intersection support (two T(a) blocks,
            T(a) = (-2a, a, a+57) mod 114, a not in {0,57}; 12,544 ordered
            characters, per FERMAT_114_MIXED_BINOMIAL_OBSTRUCTION.md).
  Family 3: (3a) block decomposability of all 108 exceptional sextuples
            (necessary condition for join/product character support);
            (3b) power-map induction: for each e | 114, e > 1, every
            (2,2) character a' of the degree-(114/e) fourfold, evaluate
            lambda.p(e.a') exactly via triple-key groups.

A detection is a candidate whose support carries a character with
lambda.p != 0 AND coefficient nonvanishing; where the support's lambda
values are all zero the family misses coefficient-free.
"""
import json, sys
from itertools import combinations_with_replacement
from math import gcd
from collections import defaultdict, Counter

M = 114
N = (M - 1) // 2  # 56

def units(m):
    return tuple(u for u in range(1, m) if gcd(u, m) == 1)

def profile(word, m):
    n = (m - 1) // 2
    v = [0] * n
    for a in word:
        assert 0 < a < m
        if 2 * a < m:
            v[a - 1] += 1
        elif 2 * a > m:
            v[m - a - 1] -= 1
    return tuple(v)

def hodge(word, m):
    if any(a <= 0 or a >= m for a in word):
        return False
    L = len(word)
    return all(2 * sum(u * a % m for a in word) == L * m for u in units(m))

def subsums_decomp(w):
    """All (size, sum) of proper nonempty index subsets with sum % 114 == 0."""
    out = []
    idx = range(len(w))
    for mask in range(1, (1 << len(w)) - 1):
        s = sum(w[i] for i in idx if mask >> i & 1)
        if s % M == 0:
            out.append((bin(mask).count("1"), s))
    return out

def main():
    wpath, opath = sys.argv[1], sys.argv[2]
    W = json.load(open(wpath))
    LAM = W["lambda"]
    assert len(LAM) == N

    def g(a):
        # per-residue weight: lambda.p(w) == sum of g over entries of w
        if a < 57:
            return LAM[a - 1]
        if a == 57:
            return 0
        return -LAM[113 - a]

    def lam_word(w):
        return sum(g(a) for a in w)

    R = {}

    # ---------- controls on the verified witness ----------
    ctrl = {}
    ctrl["lambda_dot_gens_zero"] = all(
        sum(x * y for x, y in zip(LAM, gen["profile"])) == 0
        for gen in W["quadruple_first_difference_generators"])
    ctrl["lam_word_gens_zero"] = all(
        lam_word(gen["word"]) == 0
        for gen in W["quadruple_first_difference_generators"])
    members = [tuple(m) for orb in W["exceptional_orbits"] for m in orb["members"]]
    ctrl["n_members"] = len(members)
    ctrl["member_lambda_hist"] = dict(Counter(lam_word(m) for m in members))
    ctrl["rep_lambda_ok"] = all(
        lam_word(tuple(orb["representative"])) == orb["lambda"] == 2
        and profile(tuple(orb["representative"]), M) == tuple(orb["signed_profile"])
        for orb in W["exceptional_orbits"])
    ctrl["members_all_hodge"] = all(hodge(m, M) for m in members)
    ctrl["witness_standard_sextuples"] = W["standard_sextuples"]
    ctrl["divisibility"] = {"114_factorization": "2*3*19",
                             "4_divides_114": 114 % 4 == 0,
                             "5_divides_114": 114 % 5 == 0}
    R["controls"] = ctrl

    # ---------- Family 1: linear pairing planes ----------
    pair_types = [(r, M - r) for r in range(1, 57)] + [(57, 57)]
    f1_total = 0
    f1_hodge = 0
    f1_prof_zero = 0
    f1_lam_zero = 0
    for combo in combinations_with_replacement(range(len(pair_types)), 3):
        w = []
        for t in combo:
            w.extend(pair_types[t])
        w = tuple(sorted(w))
        f1_total += 1
        if hodge(w, M):
            f1_hodge += 1
        if profile(w, M) == (0,) * N:
            f1_prof_zero += 1
        if lam_word(w) == 0:
            f1_lam_zero += 1
    R["family1_linear_planes"] = {
        "matchings": 15,
        "scalings_per_matching": 114 ** 3,
        "presented_planes": 15 * 114 ** 3,
        "support_multisets_per_matching": f1_total,
        "support_multisets_all_hodge": f1_hodge,
        "support_multisets_profile_zero": f1_prof_zero,
        "support_multisets_lambda_zero": f1_lam_zero,
        "ordered_support_characters_per_matching": 113 ** 3,
        "exceptional_members_pair_symmetric": sum(
            1 for m in members
            if tuple(sorted(M - a for a in m)) == m),
        "hits": 0,
    }

    # ---------- Family 2b: mixed CI support, two T(a) blocks ----------
    def T(a):
        return ((-2 * a) % M, a, (a + 57) % M)
    blocks = [T(a) for a in range(1, M) if a != 57]
    f2_total = 0
    f2_hodge = 0
    f2_lam = Counter()
    f2_decomp = 0
    f2_comp_pair = 0
    f2_hits = []
    for b1 in blocks:
        for b2 in blocks:
            w = tuple(sorted(b1 + b2))
            f2_total += 1
            if hodge(w, M):
                f2_hodge += 1
            v = lam_word(w)
            f2_lam[v] += 1
            if v != 0:
                f2_hits.append((w, v))
            if subsums_decomp(w):
                f2_decomp += 1
            if any((M - a) in w for a in set(w)):
                f2_comp_pair += 1
    R["family2_mixed_ci_support"] = {
        "ordered_characters": f2_total,
        "all_hodge": f2_hodge,
        "lambda_hist": {str(k): v for k, v in sorted(f2_lam.items())},
        "decomposable_count": f2_decomp,
        "with_complementary_pair": f2_comp_pair,
        "hits": len(f2_hits),
        "hit_examples": f2_hits[:5],
    }

    # ---------- Family 3a: decomposability of the 108 ----------
    f3a = []
    for m in members:
        d = subsums_decomp(list(m))
        if d:
            f3a.append((m, d))
    R["family3a_exceptional_decomposability"] = {
        "members_checked": len(members),
        "decomposable_members": len(f3a),
        "decomposable_examples": f3a[:5],
        "members_with_complementary_pair": sum(
            1 for m in members if any((M - a) in m for a in set(m))),
    }

    # ---------- Family 3b: power-map induction ----------
    def key_of(triple, m):
        H = tuple(u for u in units(m) if 2 * u < m)
        return tuple(sum(u * x % m for x in triple) for u in H)

    f3b = {}
    for e in (2, 3, 6, 19, 38, 57):
        n2 = M // e
        groups = defaultdict(list)
        for t in combinations_with_replacement(range(1, n2), 3):
            groups[key_of(t, n2)].append(t)
        Ge = {t: sum(g(e * x) for x in t)
              for grp in groups.values() for t in grp}
        pairs_total = 0
        pairs_nonzero = 0
        words = set()
        words_nonzero = set()
        materialize_all = True
        for grp in groups.values():
            cnt = Counter(Ge[t] for t in grp)
            pairs_total += len(grp) ** 2
            pairs_nonzero += len(grp) ** 2 - sum(c * c for c in cnt.values())
        if pairs_total > 30000000:
            materialize_all = False
        for grp in groups.values():
            by_val = defaultdict(list)
            for t in grp:
                by_val[Ge[t]].append(t)
            vals = list(by_val)
            for i1, v1 in enumerate(vals):
                for v2 in vals[i1:]:
                    if v1 == v2 and not materialize_all:
                        continue
                    for t1 in by_val[v1]:
                        for t2 in by_val[v2]:
                            w = tuple(sorted(t1 + tuple(n2 - x for x in t2)))
                            enc = 0
                            for a in w:
                                enc = enc * 128 + a
                            if v1 == v2:
                                words.add(enc)
                            else:
                                words_nonzero.add(enc)
                                words.add(enc)
        # full Hodge verification of every distinct produced sextuple at n2,
        # and of its x e image at 114, when the count is manageable;
        # otherwise a deterministic stride sample. Record which was done.
        dec = sorted(words)
        if len(dec) <= 300000:
            sample = dec
            mode = "all"
        else:
            step = len(dec) // 50000 + 1
            sample = dec[::step]
            mode = "stride_sample_%d_of_%d" % (len(sample), len(dec))
        ok_down = 0
        ok_up = 0
        for enc in sample:
            w = []
            x = enc
            for _ in range(6):
                w.append(x % 128)
                x //= 128
            w = tuple(reversed(w))
            if hodge(w, n2):
                ok_down += 1
            if hodge(tuple(e * a for a in w), M):
                ok_up += 1
        f3b[str(e)] = {
            "downstairs_degree": n2,
            "triples": sum(len(grp) for grp in groups.values()),
            "key_groups": len(groups),
            "split_pairs_total": pairs_total,
            "split_pairs_lambda_nonzero": pairs_nonzero,
            "distinct_sextuples": len(words) if materialize_all else None,
            "distinct_sextuples_materialized_all": materialize_all,
            "distinct_sextuples_lambda_nonzero": len(words_nonzero),
            "hodge_check_mode": mode,
            "hodge_check_downstairs_ok": ok_down,
            "hodge_check_upstairs_ok": ok_up,
            "hodge_check_n": len(sample),
        }
    R["family3b_power_maps"] = f3b

    with open(opath, "w") as f:
        json.dump(R, f, sort_keys=True, indent=1)
    print("seed-search done")
    print(json.dumps({k: (v if not isinstance(v, dict) else "...")
                      for k, v in R.items()}, default=str)[:800])

if __name__ == "__main__":
    main()
