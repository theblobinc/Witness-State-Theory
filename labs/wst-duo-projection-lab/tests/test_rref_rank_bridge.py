import sys, random
sys.path.insert(0, "src")
from exact_matrix import (Mat, observability, d_unresolved, block_pivots,
                          concat_pivots, chronological_new_pivots,
                          cumulative_rref_pivots, strictly_increasing)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# Permanent counterexample A: duplicate pivots across blocks.
A = Mat.eye(2); P = Mat([[1, 0]])
check("A: per-block pivots are [0],[0]", block_pivots(A, P, 2) == [[0], [0]])
check("A: concat length 2 but true rank 1 (concat is not rank)",
      len(concat_pivots(A, P, 2)) == 2 and observability(A, P, 2).rank() == 1)
check("A: chronological new pivots [0], cumulative [0]",
      chronological_new_pivots(A, P, 2) == [0] and cumulative_rref_pivots(A, P, 2) == [0])
check("A: D_unresolved(2) = 1 via cumulative rank", d_unresolved(A, P, 2) == 1)

# Permanent counterexample B: chronological order not increasing.
S = Mat([[0, 1], [1, 0]]); Q = Mat([[0, 1]])
check("B: chronological new pivots [1,0], NOT strictly increasing",
      chronological_new_pivots(S, Q, 2) == [1, 0] and not strictly_increasing([1, 0]))
check("B: cumulative RREF pivots [0,1] strictly increasing, rank 2, D=0",
      cumulative_rref_pivots(S, Q, 2) == [0, 1] and observability(S, Q, 2).rank() == 2
      and d_unresolved(S, Q, 2) == 0)

# Permanent counterexample C: emergent pivot from cross-block combination.
E = Mat([[0, 0], [1, 0]]); R = Mat([[1, 1]])
check("C: blocks pivot only col 0, stack pivots [0,1] (emergent pivot)",
      block_pivots(E, R, 2) == [[0], [0]] and cumulative_rref_pivots(E, R, 2) == [0, 1]
      and chronological_new_pivots(E, R, 2) == [0])

# Bridge verification over seeded random exact systems.
rng = random.Random(20261221)
bad = 0; total = 0
for trial in range(300):
    n = rng.choice([2, 3, 4]); m = rng.choice([1, 2])
    Am = Mat([[rng.randint(-2, 2) for _ in range(n)] for _ in range(n)])
    Pm = Mat([[rng.randint(-2, 2) for _ in range(n)] for _ in range(m)])
    prev_rank = -1
    for k in range(0, 6):
        total += 1
        cum = cumulative_rref_pivots(Am, Pm, k)
        chron = chronological_new_pivots(Am, Pm, k)
        union = set()
        for bp in block_pivots(Am, Pm, k): union |= set(bp)
        ok = (strictly_increasing(cum) and len(set(cum)) == len(cum)
              and len(cum) == observability(Am, Pm, k).rank()
              and set(chron) == union and union <= set(cum)
              and d_unresolved(Am, Pm, k) == n - len(cum)
              and len(cum) >= prev_rank)
        prev_rank = len(cum)
        if not ok: bad += 1
check(f"bridge holds on {total} (system,depth) cases (bad={bad})", bad == 0)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
