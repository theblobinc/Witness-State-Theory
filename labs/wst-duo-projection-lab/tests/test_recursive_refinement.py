import json, math, random, sys
sys.path.insert(0, "src")
from recursive_refinement import (bmin_of_partition, refine_partition,
                                  bits_needed, staged_joint_bound)
from functools import lru_cache

random.seed(452)
fails = 0
trials = 0
greedy_cases = greedy_optimal = 0
for trial in range(1200):
    trials += 1
    n = random.randint(2, 10)
    X = list(range(n))
    P = {x: random.randint(0, max(0, n // 3)) for x in X}
    f = {x: random.randint(0, n - 1) for x in X}
    cands = [{x: random.randint(0, 1) for x in X} for _ in range(4)]
    base = {}
    for x in X:
        base.setdefault(P[x], []).append(x)
    part0 = list(base.values())
    full = bmin_of_partition(part0, f)
    part, prev = part0, full
    for W in random.sample(cands, random.randint(1, 3)):
        newpart = refine_partition(part, W)
        amb = bmin_of_partition(newpart, f)
        if amb > prev:
            fails += 1
        for nf in newpart:
            if not any(set(nf) <= set(of) for of in part):
                fails += 1
        prev, part = amb, newpart
    if len(cands) >= 2:
        cA, cB, cJ = staged_joint_bound(part0, cands[0], cands[1])
        if cJ > cA + cB:
            fails += 1
    ident = {x: x for x in X}
    if bmin_of_partition(refine_partition(part0, ident), f) != 0:
        fails += 1
    if n <= 7:
        pool = cands + [{x: (x >> b) & 1 for x in X} for b in range(3)]

        @lru_cache(maxsize=None)
        def optimal(states):
            vals = {f[x] for x in states}
            if len(vals) <= 1:
                return 0
            best = 10 ** 9
            for W in pool:
                groups = {}
                for x in states:
                    groups.setdefault(W[x], []).append(x)
                if len(groups) < 2:
                    continue
                best = min(best, 1 + max(optimal(tuple(g)) for g in groups.values()))
            return best

        def greedy(states):
            vals = {f[x] for x in states}
            if len(vals) <= 1:
                return 0
            bestW, bestScore = None, None
            for W in pool:
                groups = {}
                for x in states:
                    groups.setdefault(W[x], []).append(x)
                if len(groups) < 2:
                    continue
                score = max(len({f[x] for x in g}) for g in groups.values())
                if bestScore is None or score < bestScore:
                    bestScore, bestW = score, W
            groups = {}
            for x in states:
                groups.setdefault(bestW[x], []).append(x)
            return 1 + max(greedy(tuple(g)) for g in groups.values())

        worst_opt = worst_greedy = 0
        for fib in part0:
            worst_opt = max(worst_opt, optimal(tuple(sorted(fib))))
            worst_greedy = max(worst_greedy, greedy(tuple(sorted(fib))))
        if worst_greedy < worst_opt:
            fails += 1
        greedy_cases += 1
        if worst_greedy == worst_opt:
            greedy_optimal += 1

out = {"trials": trials, "greedy_cases": greedy_cases,
       "greedy_equals_optimal": greedy_optimal,
       "greedy_disagreements": greedy_cases - greedy_optimal,
       "failures": fails}
print(json.dumps(out))
assert fails == 0, out
