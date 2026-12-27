import json, math, random, sys
sys.path.insert(0, "src")
from numerical_observability import (observability_stack, gramian,
    singular_values, effective_dimension, exact_rank)
from fractions import Fraction

random.seed(453)
fails = 0
trials = 0
for t in range(300):
    trials += 1
    n = random.randint(1, 4)
    m = random.randint(1, 2)
    A = [[random.randint(-2, 2) for _ in range(n)] for _ in range(n)]
    P = [[random.randint(-2, 2) for _ in range(n)] for _ in range(m)]
    prev = -1
    for k in range(1, 6):
        O = observability_stack(A, P, k)
        G = gramian(O)
        # exact identity: trace(G) == sum of squares of O entries
        if sum(G[i][i] for i in range(n)) != sum(x * x for row in O for x in row):
            fails += 1
        svs = singular_values(O)
        if not (effective_dimension(svs, 0.5) <= effective_dimension(svs, 0.1)
                <= effective_dimension(svs, 0.01)):
            fails += 1
        d = effective_dimension(svs, 0.1)
        if d > n or d < prev:
            fails += 1
        prev = d
        # at a tolerance below every positive singular value, eff dim == exact rank
        pos = [s for s in svs if s > 1e-6]
        if pos and effective_dimension(svs, min(pos) / 2) != exact_rank(O):
            fails += 1
# PERMANENT REGRESSION PAIR (B.7): LTI plateau vs time-varying plateau break.
A = [[0, 1], [0, 0]]
P = [[1, 0]]
lti_ranks = [exact_rank(observability_stack(A, P, k)) for k in range(1, 6)]
lti_plateau = lti_ranks == [1, 2, 2, 2, 2]
seq = [[Fraction(1), Fraction(0), Fraction(0)],
       [Fraction(1), Fraction(0), Fraction(0)],
       [Fraction(0), Fraction(1), Fraction(0)]]
tv_ranks = [exact_rank(seq[:k]) for k in range(1, 4)]
tv_break = tv_ranks == [1, 1, 2]
if not (lti_plateau and tv_break):
    fails += 1
out = {"trials": trials, "failures": fails, "lti_ranks": lti_ranks,
       "lti_plateau": lti_plateau, "tv_break_ranks": tv_ranks,
       "tv_plateau_break": tv_break}
print(json.dumps(out))
assert fails == 0, out
