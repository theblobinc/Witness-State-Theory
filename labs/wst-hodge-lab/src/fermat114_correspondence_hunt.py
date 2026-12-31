#!/usr/bin/env python3
"""Fermat-114 (degree 114) correspondence hunt at the signed residue-profile level.
SPDX-License-Identifier: MIT
Stdlib only, exact integer arithmetic. Model fixed by the verified compact witness
witnesses/fermat114-rank38-37-compact.json (sha256 f376817f...): LAM is the separating
functional (length 56, coordinates a=1..56), BETAS the three exceptional orbit
representatives. Headline numbers (kernel 38, quadruple rank 37, quotient 1) are
taken from that verified witness, not re-derived; word counts below are controls.
Modes: part1 (families A unit-graphs, B merge/diagonal coarsenings of the exceptional
sextuples, odd lengths 3/5/7), part2 (sextuple census control, length-8 words via
6+2 and representative 5+3 joins), verify (direct recheck of a word list).
"""
import sys, json, time, socket
from itertools import combinations_with_replacement, combinations
from collections import defaultdict
from math import gcd

M = 114
U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
H = tuple(u for u in U if 2 * u < M)
LAM = [1,1,2,1,1,2,2,1,1,1,1,2,3,2,-1,1,-1,1,0,1,-1,1,-1,2,1,3,-1,2,2,-1,3,1,2,-1,1,-1,1,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
BETAS = [[1,7,78,79,86,91],[1,13,43,72,103,110],[1,13,43,80,102,103]]
assert len(LAM) == 56

def g(a):
    if a < 57: return LAM[a-1]
    if a == 57: return 0
    return -LAM[113-a]

def lam_word(w): return sum(g(a) for a in w)

def hodge(w):
    L = len(w)
    return all(2*sum(u*a % M for a in w) == L*M for u in U)

SIG = {a: tuple(u*a % M for u in H) for a in range(1, M)}
def sig(w):
    s = [0]*len(H)
    for a in w:
        t = SIG[a]
        for i in range(len(H)): s[i] += t[i]
    return tuple(s)
def target(L): return tuple(57*L for _ in H)
def enc(w):
    e = 0
    for a in w: e = e*128 + a
    return e
def sub_sig(s, t): return tuple(x-y for x, y in zip(s, t))

for b in BETAS: assert lam_word(b) == 2 and hodge(b), b

def build_groups():
    pairs = defaultdict(list); triples = defaultdict(list)
    for w in combinations_with_replacement(range(1, M), 2): pairs[sig(w)].append(w)
    for w in combinations_with_replacement(range(1, M), 3): triples[sig(w)].append(w)
    return pairs, triples

def quadruples(pairs):
    t4 = target(4); out = set()
    for s, ws in pairs.items():
        comp = sub_sig(t4, s)
        if comp in pairs:
            for a in ws:
                for b in pairs[comp]:
                    out.add(tuple(sorted(a+b)))
    return sorted(out)

def hist_add(hist, v): hist[str(v)] = hist.get(str(v), 0) + 1

def classify_long(w):
    """For a Hodge word of length >=7 with lam != 0: substructure flags."""
    canc = any((M-a) in w for a in set(w))
    exc_sub = False
    wl = list(w)
    for i in range(len(wl)):
        rem = tuple(sorted(wl[:i]+wl[i+1:]))
        if len(rem) == 6 and lam_word(rem) != 0 and sig(rem) == target(6): exc_sub = True; break
        if len(rem) > 6:
            for j in range(len(rem)):
                r2 = tuple(sorted(rem[:j]+rem[j+1:]))
                if lam_word(r2) != 0 and sig(r2) == target(6): exc_sub = True; break
        if exc_sub: break
    return {"cancelling_pair": canc, "exceptional_sextuple_subword": exc_sub}

def part1():
    t0 = time.time(); res = {"part": 1, "node_host": socket.gethostname()}
    pairs, triples = build_groups()
    # --- odd length 3
    t3 = target(3); words3 = [w for s, ws in triples.items() if s == t3 for w in ws]
    h3 = {}; hits3 = []
    for w in words3:
        v = lam_word(w); hist_add(h3, v)
        if v != 0 and len(hits3) < 400: hits3.append({"word": list(w), "lambda": v})
    res["L3"] = {"count": len(words3), "lambda_hist": h3, "hits": hits3,
                 "hit_count": sum(c for k, c in h3.items() if k != "0")}
    # --- length 4 control + family A input
    quads = quadruples(pairs)
    h4 = {}
    for w in quads: hist_add(h4, lam_word(w))
    res["L4_control"] = {"count": len(quads), "lambda_hist": h4}
    # --- Family A: unit-graph correspondences applied to all Hodge quadruples
    viol = 0; ha = {}; beta_lams = set()
    quad_set_sig = target(4)
    for u in U:
        for w in quads:
            mw = tuple(sorted(u*a % M for a in w))
            if sig(mw) != quad_set_sig: viol += 1
            hist_add(ha, lam_word(mw))
        for b in BETAS:
            beta_lams.add(lam_word(tuple(sorted(u*a % M for a in b))))
    res["familyA_unit_graphs"] = {"units": len(U), "quadruples_tested_per_unit": len(quads),
        "hodge_violations": viol, "lambda_hist_on_images": ha,
        "lambda_values_on_beta_orbit_images": sorted(beta_lams)}
    # --- Family B: merge (diagonal) coarsenings of all exceptional sextuples
    orbit = set()
    for b in BETAS:
        for u in U: orbit.add(tuple(sorted(u*a % M for a in b)))
    orbit = sorted(orbit)
    res["exceptional_orbit_count"] = len(orbit)
    tested = 0; skipped_zero = 0; b_hits = []; b_hist = {}
    for w in orbit:
        cands = {}
        idx = list(range(6))
        subsets = []
        for k in (2, 3, 4, 5, 6):
            subsets += [tuple(c) for c in combinations(idx, k)]
        for sub in subsets:
            s = sum(w[i] for i in sub) % M
            rest = tuple(w[i] for i in idx if i not in sub)
            if s == 0: skipped_zero += 1; continue
            cand = tuple(sorted(rest + (s,)))
            cands[cand] = ("single", list(sub))
        # double merges: two disjoint subsets, each size >= 2
        small = [tuple(c) for k in (2, 3) for c in combinations(idx, k)]
        for i in range(len(small)):
            for j in range(i+1, len(small)):
                A, B = small[i], small[j]
                if set(A) & set(B): continue
                sa = sum(w[x] for x in A) % M; sb = sum(w[x] for x in B) % M
                if sa == 0 or sb == 0: skipped_zero += 1; continue
                rest = tuple(w[x] for x in idx if x not in A and x not in B)
                cand = tuple(sorted(rest + (sa, sb)))
                cands.setdefault(cand, ("double", [list(A), list(B)]))
        for cand, desc in cands.items():
            tested += 1
            if hodge(cand):
                v = lam_word(cand)
                hist_add(b_hist, str(len(cand)))
                b_hits.append({"beta": list(w), "merge": desc, "word": list(cand),
                               "length": len(cand), "lambda": v})
    res["familyB_merges"] = {"candidates_tested": tested, "zero_sum_skipped": skipped_zero,
        "hodge_coarsenings_by_length": b_hist, "hits": b_hits}
    # --- length 5 via pair+triple
    t5 = target(5); seen5 = set(); h5 = {}; hits5 = []
    for s, ws in triples.items():
        comp = sub_sig(t5, s)
        if comp in pairs:
            for a in ws:
                for b in pairs[comp]:
                    w = tuple(sorted(a+b)); e = enc(w)
                    if e in seen5: continue
                    seen5.add(e); v = lam_word(w); hist_add(h5, v)
                    if v != 0 and len(hits5) < 400: hits5.append({"word": list(w), "lambda": v})
    res["L5"] = {"count": len(seen5), "lambda_hist": h5, "hits": hits5,
                 "hit_count": sum(c for k, c in h5.items() if k != "0")}
    # --- length 7 via quadruple+triple
    t7 = target(7); seen7 = set(); h7 = {}; hits7 = []; hit7_count = 0
    for w4 in quads:
        comp = sub_sig(t7, sig(w4))
        if comp in triples:
            for a in triples[comp]:
                w = tuple(sorted(w4+a)); e = enc(w)
                if e in seen7: continue
                seen7.add(e); v = lam_word(w); hist_add(h7, v)
                if v != 0:
                    hit7_count += 1
                    if len(hits7) < 400:
                        rec = {"word": list(w), "lambda": v}; rec.update(classify_long(w)); hits7.append(rec)
    res["L7"] = {"count": len(seen7), "lambda_hist": h7, "hits": hits7, "hit_count": hit7_count}
    res["runtime_s"] = round(time.time()-t0, 1)
    return res

def part2():
    t0 = time.time(); res = {"part": 2, "node_host": socket.gethostname()}
    pairs, triples = build_groups()
    # --- sextuple census control via triple+triple
    t6 = target(6); seen6 = set(); words6 = []
    for s, ws in triples.items():
        comp = sub_sig(t6, s)
        if comp in triples:
            for a in ws:
                for b in triples[comp]:
                    w = tuple(sorted(a+b)); e = enc(w)
                    if e not in seen6: seen6.add(e); words6.append(w)
    h6 = {}; exc = []
    for w in words6:
        v = lam_word(w); hist_add(h6, v)
        if v != 0: exc.append(w)
    orbit = set()
    for b in BETAS:
        for u in U: orbit.add(tuple(sorted(u*a % M for a in b)))
    res["L6_control"] = {"count": len(words6), "lambda_hist": h6,
        "exceptional_count": len(exc), "exceptional_equals_beta_orbits": set(exc) == orbit}
    # --- quintuples (for 5+3 route): representatives per signature
    t5 = target(5); seen5 = set(); quint_by_sig = defaultdict(list); h5 = {}
    for s, ws in triples.items():
        comp = sub_sig(t5, s)
        if comp in pairs:
            for a in ws:
                for b in pairs[comp]:
                    w = tuple(sorted(a+b)); e = enc(w)
                    if e in seen5: continue
                    seen5.add(e); hist_add(h5, lam_word(w))
                    sg = sig(w)
                    if len(quint_by_sig[sg]) < 4: quint_by_sig[sg].append(w)
    res["L5_control"] = {"count": len(seen5), "lambda_hist": h5}
    # --- length 8 via sextuple+pair (full census route)
    t8 = target(8); seen8 = set(); h8 = {}; hits8 = []; hit8_count = 0; class8 = {}
    for w6 in words6:
        comp = sub_sig(t8, sig(w6))
        if comp in pairs:
            for b in pairs[comp]:
                w = tuple(sorted(w6+b)); e = enc(w)
                if e in seen8: continue
                seen8.add(e); v = lam_word(w); hist_add(h8, v)
                if v != 0:
                    hit8_count += 1
                    cl = classify_long(w)
                    key = ("cancelling" if cl["cancelling_pair"] else
                           "exceptional_sub" if cl["exceptional_sextuple_subword"] else "new")
                    class8[key] = class8.get(key, 0) + 1
                    if len(hits8) < 400:
                        rec = {"word": list(w), "lambda": v, "route": "6+2"}; rec.update(cl); hits8.append(rec)
    res["L8_6plus2"] = {"count": len(seen8), "lambda_hist": h8, "hit_count": hit8_count,
                        "hit_classes": class8, "hits": hits8}
    # --- length 8 via quintuple+triple (representative subfamily, <=4 quintuples per signature)
    seen8b = set(); h8b = {}; hits8b = []; hit8b_count = 0; class8b = {}
    for s, ws in triples.items():
        comp = sub_sig(t8, s)
        if comp in quint_by_sig:
            for a in ws:
                for b in quint_by_sig[comp]:
                    w = tuple(sorted(a+b)); e = enc(w)
                    if e in seen8b: continue
                    seen8b.add(e); v = lam_word(w); hist_add(h8b, v)
                    if v != 0:
                        hit8b_count += 1
                        cl = classify_long(w)
                        key = ("cancelling" if cl["cancelling_pair"] else
                               "exceptional_sub" if cl["exceptional_sextuple_subword"] else "new")
                        class8b[key] = class8b.get(key, 0) + 1
                        if len(hits8b) < 400:
                            rec = {"word": list(w), "lambda": v, "route": "5+3"}; rec.update(cl); hits8b.append(rec)
    res["L8_5plus3_representative"] = {"count": len(seen8b), "lambda_hist": h8b,
        "hit_count": hit8b_count, "hit_classes": class8b, "hits": hits8b}
    res["runtime_s"] = round(time.time()-t0, 1)
    return res

def verify(spec):
    out = []
    for chunk in spec.split(";"):
        w = tuple(int(x) for x in chunk.split(",") if x != "")
        out.append({"word": list(w), "hodge_direct": hodge(w), "lambda": lam_word(w)})
    return {"verify": out, "node_host": socket.gethostname()}

if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "part1": print(json.dumps(part1()))
    elif mode == "part2": print(json.dumps(part2()))
    elif mode == "verify": print(json.dumps(verify(sys.argv[2])))
    else: raise SystemExit("unknown mode")
