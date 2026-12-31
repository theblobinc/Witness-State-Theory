#!/usr/bin/env python3
"""Fermat-114 seed search, part 2: full (2,2) sextuple census at degree 114,
lambda on every decomposable sextuple, the (2,2) quadruple-word census, and
join-with-cancellation reachability. Exact integer arithmetic, stdlib only.
Work_id: fermat114-seed-search-20261230.
"""
import json, sys
from itertools import combinations_with_replacement, combinations
from math import gcd
from collections import defaultdict, Counter

M = 114
N = 56
U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
H = tuple(u for u in U if 2 * u < M)

def hodge(word, m, L=None):
    if any(a <= 0 or a >= m for a in word):
        return False
    L = len(word) if L is None else L
    return all(2 * sum(u * a % m for a in word) == L * m for u in U)

def enc(w):
    e = 0
    for a in w:
        e = e * 128 + a
    return e

def main():
    wpath, opath = sys.argv[1], sys.argv[2]
    W = json.load(open(wpath))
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

    # ---------- full sextuple census at 114 via triple key-groups ----------
    groups = defaultdict(list)
    for t in combinations_with_replacement(range(1, M), 3):
        key = tuple(sum(u * x % M for x in t) for u in H)
        groups[key].append(t)
    G3 = {}
    for grp in groups.values():
        for t in grp:
            G3[t] = sum(g(x) for x in t)
    census = {}          # enc -> lambda value (asserted split-independent)
    pairs_total = 0
    for grp in groups.values():
        pairs_total += len(grp) ** 2
        for t1 in grp:
            for t2 in grp:
                w = tuple(sorted(t1 + tuple(M - x for x in t2)))
                v = G3[t1] - G3[t2]
                e = enc(w)
                if e in census:
                    assert census[e] == v, "lambda not split-independent"
                else:
                    census[e] = v
    lam_hist = Counter(census.values())
    R["census_114"] = {
        "triples": sum(len(x) for x in groups.values()),
        "key_groups": len(groups),
        "split_pairs_total": pairs_total,
        "distinct_sextuples": len(census),
        "lambda_hist": {str(k): v for k, v in sorted(lam_hist.items())},
        "lambda_nonzero_count": sum(v for k, v in lam_hist.items() if k != 0),
    }

    members = [tuple(m) for orb in W["exceptional_orbits"] for m in orb["members"]]
    member_encs = {enc(m) for m in members}
    R["census_114"]["exceptional_members_in_census"] = sum(
        1 for e in member_encs if e in census)
    R["census_114"]["exceptional_members_lambda_match"] = sum(
        1 for m in members if census.get(enc(m)) == lam_word(m))

    # ---------- decomposable sextuples and their lambda values ----------
    def decomp(w):
        out = []
        for mask in range(1, (1 << 6) - 1):
            s = sum(w[i] for i in range(6) if mask >> i & 1)
            if s % M == 0:
                out.append((bin(mask).count("1"), s))
        return out

    dec_hist = Counter()
    dec_total = 0
    dec_nonzero = []
    for e, v in census.items():
        # decode
        x = e
        w = []
        for _ in range(6):
            w.append(x % 128)
            x //= 128
        w = tuple(reversed(w))
        if decomp(w):
            dec_total += 1
            dec_hist[v] += 1
            if v != 0:
                dec_nonzero.append((w, v))
    R["decomposable"] = {
        "decomposable_sextuples": dec_total,
        "lambda_hist_among_decomposable": {str(k): v for k, v in sorted(dec_hist.items())},
        "decomposable_lambda_nonzero": len(dec_nonzero),
        "examples": dec_nonzero[:5],
        "exceptional_members_decomposable": sum(1 for m in members if decomp(m)),
    }

    # ---------- quadruple-word census at 114 via pair key-groups ----------
    pgroups = defaultdict(list)
    for pr in combinations_with_replacement(range(1, M), 2):
        key = tuple(sum(u * x % M for x in pr) for u in H)
        pgroups[key].append(pr)
    G2 = {}
    for grp in pgroups.values():
        for pr in grp:
            G2[pr] = sum(g(x) for x in pr)
    quads = {}
    for grp in pgroups.values():
        for p1 in grp:
            for p2 in grp:
                w = tuple(sorted(p1 + tuple(M - x for x in p2)))
                v = G2[p1] - G2[p2]
                e = enc(w)
                if e in quads:
                    assert quads[e] == v
                else:
                    quads[e] = v
    q_hist = Counter(quads.values())
    R["quadruple_census"] = {
        "pairs": sum(len(x) for x in pgroups.values()),
        "key_groups": len(pgroups),
        "distinct_quadruple_words": len(quads),
        "lambda_hist": {str(k): v for k, v in sorted(q_hist.items())},
    }
    # full Hodge verification of every distinct quadruple word
    ok = 0
    for e in quads:
        w = tuple((e // 128 ** k) % 128 for k in (3, 2, 1, 0))
        if hodge(w, M):
            ok += 1
    R["quadruple_census"]["hodge_ok"] = ok

    # ---------- join-with-cancellation reachability ----------
    def join_cancel_reachable(w):
        w8 = tuple(sorted(w + (57, 57)))
        for idxs in combinations(range(8), 4):
            sub = tuple(w8[i] for i in idxs)
            comp = tuple(w8[i] for i in range(8) if i not in idxs)
            if enc(sub) in quads and enc(comp) in quads:
                return True
        return False

    def T(a):
        return ((-2 * a) % M, a, (a + 57) % M)
    blocks = [T(a) for a in range(1, M) if a != 57]
    mixed = [tuple(sorted(b1 + b2)) for b1 in blocks for b2 in blocks]
    mixed_distinct = sorted(set(mixed))
    R["join_cancel"] = {
        "mixed_support_checked_ordered": len(mixed),
        "mixed_support_distinct": len(mixed_distinct),
        "mixed_support_in_census": sum(1 for w in mixed_distinct if enc(w) in census),
        "mixed_support_join_cancel_reachable": sum(
            1 for w in mixed_distinct if join_cancel_reachable(w)),
        "exceptional_members_join_cancel_reachable": sum(
            1 for m in members if join_cancel_reachable(m)),
    }

    with open(opath, "w") as f:
        json.dump(R, f, sort_keys=True, indent=1)
    print("seed-search-2 done")

if __name__ == "__main__":
    main()
