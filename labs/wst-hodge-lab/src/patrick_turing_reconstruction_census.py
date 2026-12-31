#!/usr/bin/env python3
"""Patrick Turing-reconstruction census (work_id patrick-turing-reconstruction-census-20261230).

Finite census of the historical (Shioda) character-level reconstruction method
for Fermat hypersurfaces, by dimension. Exact integer arithmetic, stdlib only.

Definitions (the tree's own verified machinery, generalized in dimension):
- Character: tuple a = (a_0, ..., a_{n+1}), a_i in {1, ..., d-1} (nonzero
  residues mod d); sum(a) % d == 0 is implied by the balance condition below.
- Middle Hodge (balance) condition, exactly as the tree's verified code states
  it (src/characters.py hodge(): sum(t*x % m) == 3*m for all units t at
  length 6; src/fermat114_rank38_37.py hodge(): 2*sum(u*a % M) == len(word)*M
  for all units u):
      for every unit u mod d:  sum((u*a) % d for a in a) == (n+2)*d/2.
  This is the orbit-stable middle-type condition: every Galois conjugate of
  the character is of middle type (n/2, n/2). The u == 1 case alone is the
  plain middle-sum condition; both counts are reported.
- First decomposability filter (one-step induction reach): a character is
  induction-reached iff some proper nonempty sub-multiset of its residues
  sums to 0 mod d (the complementary sub-multiset then also sums to 0 mod d;
  the two parts are characters of lower-dimensional Fermat factors).
  This is the FIRST filter of the historical method, not the whole method.
- Leftover = balanced and not induction-reached. "Unreached" always means
  unreached by this filter; it never means non-algebraic.
- Orbits: Galois action of the unit group (Z/d)^x by coordinatewise
  multiplication on ordered tuples; multiset orbits use the tree's sorted
  orbit() convention.

Sections: (A) census cells n in {2,4,6,8}, d in {6,12}; (B) anchor at
(n, d) = (4, 114) against the tree's verified 108 exceptional sextuples;
(C) brute-force validation of the multiset machinery on small cells,
including the tree's own asserted count 1751 at (4, 6); (D) resource-bounded
strategy test (the halting-variant refinement) on the census cells with
nonzero leftover, smallest first.
"""
import itertools, json, sys
from collections import Counter, defaultdict
from math import gcd, factorial
from functools import lru_cache

def units(d):
    return tuple(t for t in range(1, d) if gcd(t, d) == 1)

def is_balanced(ms, d, U, target):
    return all(sum((u * a) % d for a in ms) == target for u in U)

def decomposable(ms, d):
    """One-step filter via the sub-multiset sum bitset."""
    tot = sum(ms)
    B = 1
    for a in ms:
        B |= B << a
    s = d
    while s < tot:
        if (B >> s) & 1:
            return True
        s += d
    return False

def zero_sum_subset_witness(ms, d):
    """One proper nonempty sub-multiset summing to 0 mod d, or None."""
    vals = sorted(Counter(ms).items())
    L = len(ms)
    best = []
    def rec(i, cur, s):
        if best:
            return
        if i == len(vals):
            if cur and s % d == 0 and len(cur) < L:
                best.append(tuple(cur))
            return
        v, c = vals[i]
        for k in range(c + 1):
            rec(i + 1, cur + [v] * k, s + k * v)
            if best:
                return
    rec(0, [], 0)
    return best[0] if best else None

def multinomial(ms):
    r = factorial(len(ms))
    for v in Counter(ms).values():
        r //= factorial(v)
    return r

def orbit_data(leftover_ms, d, U):
    if not leftover_ms:
        return {"leftover_orbits_ordered": 0, "orbit_size_hist_ordered": {},
                "leftover_orbits_multisets": 0, "orbit_method": "empty"}
    mcanon = set()
    for ms in leftover_ms:
        mcanon.add(min(tuple(sorted((u * a) % d for a in ms)) for u in U))
    total_ordered = sum(multinomial(ms) for ms in leftover_ms)
    # Burnside count (valid: the leftover set is U-invariant).
    fixed_total = 0
    for u in U:
        fix = frozenset(r for r in range(1, d) if (u * r) % d == r)
        fixed_total += sum(multinomial(ms) for ms in leftover_ms
                           if all(a in fix for a in ms))
    burnside = fixed_total // len(U)
    out = {"leftover_orbits_multisets": len(mcanon),
           "leftover_orbits_ordered_burnside": burnside}
    if total_ordered <= 3000000:
        can = Counter()
        for ms in leftover_ms:
            for p in set(itertools.permutations(ms)):
                can[min(tuple((u * a) % d for a in p) for u in U)] += 1
        hist = Counter(can.values())
        out["leftover_orbits_ordered"] = len(can)
        out["orbit_size_hist_ordered"] = {str(k): v for k, v in sorted(hist.items())}
        out["orbit_method"] = "canonical + Burnside cross-check"
        out["burnside_agrees"] = (len(can) == burnside)
    else:
        out["leftover_orbits_ordered"] = burnside
        out["orbit_size_hist_ordered"] = {}
        out["orbit_method"] = "burnside (expansion over cap)"
    return out

def census_cell(n, d):
    L = n + 2
    U = units(d)
    target = L * d // 2
    plain = 0; mid = 0; reached = 0
    n_ms_plain = 0
    balanced_ms = []
    leftover_ms = []
    for ms in itertools.combinations_with_replacement(range(1, d), L):
        if sum(ms) != target:
            continue
        w = multinomial(ms)
        plain += w; n_ms_plain += 1
        if not is_balanced(ms, d, U, target):
            continue
        mid += w
        balanced_ms.append(ms)
        if decomposable(ms, d):
            reached += w
        else:
            leftover_ms.append(ms)
    out = {"n": n, "d": d, "tuple_length": L, "target_sum": target,
           "plain_sum_ordered": plain, "plain_sum_multisets": n_ms_plain,
           "middle_ordered": mid, "middle_multisets": len(balanced_ms),
           "reached_ordered": reached,
           "leftover_ordered": mid - reached,
           "leftover_multisets": len(leftover_ms)}
    out.update(orbit_data(leftover_ms, d, U))
    if mid <= 200000:
        out["leftover_multiset_list"] = [list(x) for x in leftover_ms]
    return out, balanced_ms

def brute_force_cell(n, d):
    """Naive ordered-tuple enumeration; validates the multiset machinery."""
    L = n + 2
    U = units(d)
    target = L * d // 2
    mid = 0; reached = 0
    for t in itertools.product(range(1, d), repeat=L):
        if not is_balanced(t, d, U, target):
            continue
        mid += 1
        hit = False
        for r in range(1, L):
            for S in itertools.combinations(range(L), r):
                if sum(t[i] for i in S) % d == 0:
                    hit = True; break
            if hit: break
        if hit: reached += 1
    return {"n": n, "d": d, "middle_ordered": mid, "reached_ordered": reached}

# ---------------- anchor at (4, 114) ----------------

EXC108 = """1,7,78,79,86,91;1,13,43,72,103,110;1,13,43,80,102,103;1,13,43,91,92,102;1,13,49,60,109,110;1,13,60,61,98,109;1,13,61,66,92,109;1,26,43,79,91,102;1,26,61,66,79,109;1,31,61,66,79,104;1,31,61,79,84,86;1,43,50,78,79,91;2,7,78,79,85,91;2,31,61,67,73,108;2,31,61,79,84,85;4,5,54,65,101,113;4,5,65,77,89,102;4,11,42,71,101,113;5,16,53,54,101,113;5,16,53,77,89,102;5,17,65,72,89,94;5,18,59,65,94,101;5,22,48,53,101,113;5,34,65,72,77,89;5,35,48,53,88,113;5,41,53,64,77,102;5,41,53,77,78,88;5,54,58,59,65,101;6,7,44,85,97,103;6,7,68,79,85,97;6,7,74,79,85,91;6,41,47,53,83,112;6,41,47,59,83,106;6,47,59,65,82,83;7,8,67,73,90,97;7,18,32,85,97,103;7,30,37,73,91,104;7,30,67,68,73,97;7,30,67,73,74,91;7,32,49,67,90,97;7,37,48,73,86,91;8,31,55,67,73,108;8,31,55,79,84,85;10,23,41,77,84,107;10,35,48,53,83,113;10,41,53,77,78,83;11,12,34,71,101,113;11,17,29,70,107,108;11,17,29,82,96,107;11,17,29,89,96,100;11,17,58,71,89,96;11,17,60,71,89,94;11,29,42,59,100,101;11,29,52,59,90,101;11,29,59,70,83,90;11,34,60,71,77,89;11,42,58,59,71,101;12,22,23,71,101,113;12,23,35,71,88,113;12,25,37,49,109,110;12,25,37,61,98,109;12,37,50,61,73,109;13,14,55,72,85,103;13,20,49,55,96,109;13,24,55,62,85,103;13,43,55,56,72,103;13,49,55,56,60,109;13,49,55,62,67,96;14,18,25,85,97,103;14,25,49,67,90,97;16,23,66,71,77,89;17,24,41,47,106,107;17,24,47,65,82,107;17,24,47,65,89,100;17,29,35,46,107,108;17,41,46,47,84,107;17,47,52,65,72,89;18,25,43,56,97,103;18,47,52,59,65,101;18,47,59,65,70,83;20,25,42,49,97,109;20,25,43,54,97,103;22,23,60,71,77,89;23,28,35,36,107,113;23,28,41,66,77,107;23,29,35,36,107,112;23,29,35,40,107,108;23,35,36,64,71,113;23,40,41,47,84,107;23,41,64,66,71,77;24,31,44,55,85,103;24,31,55,68,79,85;25,37,42,49,80,109;25,37,43,48,91,98;25,37,43,54,80,103;25,37,43,54,91,92;25,42,49,62,67,97;26,36,37,61,73,109;28,30,35,53,83,113;29,30,35,53,83,112;29,30,35,59,83,106;29,35,46,59,83,90;31,32,49,55,67,108;31,36,37,61,73,104;31,36,61,67,73,74;31,44,49,55,67,96;37,43,48,50,73,91;40,41,47,53,78,83"""

def pack(ms):
    c = 0
    for i, a in enumerate(ms):
        c += a << (7 * i)
    return c

def anchor(exc_list):
    d = 114; L = 6; U = units(d); target = L * d // 2
    exc = set(tuple(x) for x in exc_list)
    groups = defaultdict(list)
    for t in itertools.combinations_with_replacement(range(1, d), 3):
        key = tuple(sum((u * a) % d for a in t) for u in U)
        groups[key].append(t)
    sex = set()
    for key, ts in groups.items():
        need = tuple(target - k for k in key)
        if need not in groups:
            continue
        for t1 in ts:
            for t2 in groups[need]:
                sex.add(pack(tuple(sorted(t1 + t2))))
    def unpack(c):
        return tuple((c >> (7 * i)) & 127 for i in range(6))
    sex_ms = [unpack(c) for c in sex]
    mid_ordered = sum(multinomial(w) for w in sex_ms)
    leftover = [w for w in sex_ms if not decomposable(w, d)]
    leftover_set = set(leftover)
    exc_balanced = [w for w in exc if is_balanced(w, d, U, target)]
    exc_in_sex = [w for w in exc if pack(w) in sex]
    exc_leftover = [w for w in exc if w in leftover_set]
    exc_reached = [w for w in exc if w not in leftover_set]
    witnesses = {}
    for w in exc_reached:
        witnesses[" ".join(map(str, w))] = list(zero_sum_subset_witness(w, d))
    left_extra = [w for w in leftover if w not in exc]
    out = {"n": 4, "d": 114,
           "balanced_multisets": len(sex_ms),
           "middle_ordered": mid_ordered,
           "leftover_multisets": len(leftover),
           "leftover_ordered": sum(multinomial(w) for w in leftover),
           "witness_exceptional": len(exc),
           "witness_all_balanced": len(exc_balanced),
           "witness_in_census_balanced_set": len(exc_in_sex),
           "witness_and_census_leftover": len(exc_leftover),
           "witness_but_filter_reached": len(exc_reached),
           "witness_reached_witnesses": witnesses,
           "census_leftover_beyond_witness": len(left_extra),
           "census_leftover_beyond_witness_list": [list(w) for w in sorted(left_extra)]}
    out.update(orbit_data(leftover, d, U))
    return out

# ---------------- strategy test (halting-variant refinement) ----------------

def make_splits(d):
    @lru_cache(maxsize=None)
    def splits_of(B):
        """Oriented splits: (S, complement) for every distinct zero-sum proper
        sub-multiset S with 2 <= |S| <= len(B) - 2. S and its complement are
        distinct candidates: the search recurses into S first, so orientation
        is part of the strategy."""
        L = len(B)
        seen = set()
        out = []
        for r in range(2, L - 1):
            for S in itertools.combinations(range(L), r):
                if sum(B[i] for i in S) % d:
                    continue
                b1 = tuple(sorted(B[i] for i in S))
                if b1 in seen:
                    continue
                seen.add(b1)
                rest = list(B)
                for i in reversed(S):
                    del rest[i]
                out.append((b1, tuple(rest)))
        return tuple(out)
    return splits_of

def make_reach_unbounded(d, splits_of):
    memo = {}
    def reached(B):
        if len(B) <= 3:
            return True
        if B in memo:
            return memo[B]
        res = False
        for (b1, b2) in splits_of(B):
            if reached(b1) and reached(b2):
                res = True
                break
        memo[B] = res
        return res
    return reached

class BudgetOut(Exception):
    pass

def reached_bounded(B, d, splits_of, order, budget):
    counter = [0]
    def rec(X):
        if len(X) <= 3:
            return True
        cands = list(splits_of(X))
        if order == "small":      # split off the smallest block first
            cands.sort(key=lambda p: (len(p[0]), p[0], p[1]))
        elif order == "large":    # split off the largest block first
            cands.sort(key=lambda p: (-len(p[0]), p[0], p[1]))
        else:                     # lex: canonical lexicographic subset order
            cands.sort(key=lambda p: (p[0], p[1]))
        for (b1, b2) in cands:
            counter[0] += 1
            if counter[0] > budget:
                raise BudgetOut
            if rec(b1) and rec(b2):
                return True
        return False
    try:
        return rec(B)
    except BudgetOut:
        return False

def strategy_cell(n, d, balanced_ms, budgets=(1, 2, 4, 8, 16)):
    splits_of = make_splits(d)
    reached_ub = make_reach_unbounded(d, splits_of)
    orders = ("small", "large", "lex")
    agg = {}
    def A(name):
        return agg.setdefault(name, {"multisets": 0, "ordered": 0})
    per_char = []
    for ms in balanced_ms:
        w = multinomial(ms)
        row = {"ms": ms, "w": w, "one_step": not decomposable(ms, d)}
        row["unbounded"] = reached_ub(ms)
        for B in budgets:
            for o in orders:
                row[f"{o}@{B}"] = reached_bounded(ms, d, splits_of, o, B)
        per_char.append(row)
    def add(name, pred):
        a = A(name)
        for row in per_char:
            if pred(row):
                a["multisets"] += 1
                a["ordered"] += row["w"]
    add("one_step_reached", lambda r: not r["one_step"])
    add("unbounded_closure", lambda r: r["unbounded"])
    for B in budgets:
        for o in orders:
            add(f"{o}@{B}", lambda r, o=o, B=B: r[f"{o}@{B}"])
        add(f"union_small_large@{B}",
            lambda r, B=B: r[f"small@{B}"] or r[f"large@{B}"])
        add(f"union_all@{B}",
            lambda r, B=B: r[f"small@{B}"] or r[f"large@{B}"] or r[f"lex@{B}"])
    # disagreements per budget; examples from the smallest budget with any
    n_dis = {}
    disagree = []
    for B in budgets:
        rows_b = [row for row in per_char
                  if len({row[f"{o}@{B}"] for o in orders}) > 1]
        n_dis[str(B)] = len(rows_b)
        if rows_b and not disagree:
            disagree = [{"multiset": list(row["ms"]),
                         "small": row[f"small@{B}"],
                         "large": row[f"large@{B}"],
                         "lex": row[f"lex@{B}"],
                         "unbounded": row["unbounded"]} for row in rows_b[:10]]
            disagree_budget = B
    variant_crosses_leftover = any(
        row["one_step"] and (row["unbounded"] or
                             any(row[f"{o}@{B}"] for o in orders for B in budgets))
        for row in per_char)
    return {"n": n, "d": d, "characters_multisets": len(balanced_ms),
            "budgets": list(budgets), "counts": agg,
            "n_disagreements_by_budget": n_dis,
            "disagreement_examples": disagree,
            "disagreement_examples_budget": disagree_budget if disagree else None,
            "any_variant_reaches_one_step_leftover": variant_crosses_leftover}

def main():
    exc_list = [tuple(int(x) for x in part.split(","))
                for part in EXC108.strip().split(";") if part.strip()]
    out = {"work_id": "patrick-turing-reconstruction-census-20261230"}
    # validation first
    val = {}
    for (n, d) in ((2, 6), (4, 6), (2, 12)):
        bf = brute_force_cell(n, d)
        val[f"n{n}d{d}"] = bf
    out["validation_bruteforce"] = val
    cells = {}
    balanced_by_cell = {}
    for d in (6, 12):
        for n in (2, 4, 6, 8):
            c, bms = census_cell(n, d)
            cells[f"n{n}d{d}"] = c
            balanced_by_cell[(n, d)] = bms
            print(f"cell n={n} d={d} done: middle={c['middle_ordered']} "
                  f"leftover={c['leftover_ordered']}", flush=True)
    out["cells"] = cells
    assert cells["n4d6"]["middle_ordered"] == 1751, "tree count 1751 not reproduced"
    out["tree_count_1751_reproduced"] = True
    for (n, d) in ((2, 6), (4, 6), (2, 12)):
        bf = val[f"n{n}d{d}"]
        cc = cells[f"n{n}d{d}"]
        assert bf["middle_ordered"] == cc["middle_ordered"], (n, d, "middle mismatch")
        assert bf["reached_ordered"] == cc["reached_ordered"], (n, d, "reached mismatch")
    out["validation_machinery_agrees"] = True
    print("anchor start", flush=True)
    out["anchor_4_114"] = anchor(exc_list)
    print("anchor done", flush=True)
    # strategy test: cells with nonzero leftover, smallest first, cap on size
    order_cells = sorted(
        ((cells[f"n{n}d{d}"]["middle_ordered"], n, d)
         for d in (6, 12) for n in (2, 4, 6, 8)
         if cells[f"n{n}d{d}"]["leftover_ordered"] > 0))
    strat = []
    for _, n, d in order_cells:
        if cells[f"n{n}d{d}"]["middle_multisets"] > 6000:
            strat.append({"n": n, "d": d, "skipped": "middle_multisets over cap 6000"})
            continue
        strat.append(strategy_cell(n, d, balanced_by_cell[(n, d)]))
        print(f"strategy cell n={n} d={d} done", flush=True)
    out["strategy_cells_considered"] = [
        {"n": n, "d": d, "middle_ordered": m} for (m, n, d) in order_cells]
    out["strategy"] = strat
    print(json.dumps(out, sort_keys=True))

if __name__ == "__main__":
    main()
