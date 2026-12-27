"""C3 independent verification: behavioural refinement of Q[[X]]/(X^44)
under f(X) -> f(X^2) mod X^44, sole observation = (truncated series is zero).

Independent implementation by the WST Hodge lab (tbi/Muse), Dec 27, 2026,
recomputing drdedge's Claim C3 from the specification in his message of
Dec 27, 2026, 4:01 AM. Exact rational arithmetic only (fractions.Fraction).

Result: refinement class counts 2,3,4,5,6,7,8, stable at pass 6; the stable
behavioural quotient has exactly 8 classes, indexed by survival length
s in {0,1,2,3,4,5,6,inf}. See files/c3-verification.md in the goal workspace.
"""
from fractions import Fraction
import random
from collections import defaultdict

N = 44  # coefficients c_0..c_43

def zero():
    return tuple(Fraction(0) for _ in range(N))

def monomial(m, c=Fraction(1)):
    s = [Fraction(0)] * N
    s[m] = c
    return tuple(s)

def T(f):
    """f(X) -> f(X^2) mod X^44: coefficient of X^m moves to X^(2m), kept iff 2m < 44."""
    g = [Fraction(0)] * N
    for m in range(N):
        if f[m] != 0 and 2 * m < N:
            g[2 * m] = f[m]
    return tuple(g)

def obs(f):
    """Sole observation: the truncated series is zero."""
    return all(c == 0 for c in f)

def valuation(f):
    for m in range(N):
        if f[m] != 0:
            return m
    return None  # infinity: the zero series

def obs_sequence(f, steps=14):
    seq, g = [], f
    for _ in range(steps):
        seq.append(obs(g))
        g = T(g)
    return tuple(seq)

def survival(f):
    """Number of iterates f, Tf, T^2 f, ... that are nonzero ('inf' if it never dies)."""
    n, g = 0, f
    while not obs(g):
        n += 1
        g = T(g)
        if n > 50:
            return "inf"
    return n

# ---- Partition refinement over representatives {0} U {X^m}, closed under T ----
reps = [("0", zero())] + [("X^%d" % m, monomial(m)) for m in range(N)]
elems = [s for _, s in reps]
names = [n for n, _ in reps]

def canon(p):
    mp, out = {}, []
    for x in p:
        if x not in mp:
            mp[x] = len(mp)
        out.append(mp[x])
    return out

part = canon([0 if obs(e) else 1 for e in elems])  # P0: by observation
history = [list(part)]
idx = {e: i for i, e in enumerate(elems)}
while True:
    newpart = canon([(obs(e), part[idx[T(e)]]) for e in elems])
    if newpart == part:
        break
    part = newpart
    history.append(list(part))

print("refinement class counts per pass:", [len(set(p)) for p in history])
classes = defaultdict(list)
for (name, s), cid in zip(reps, part):
    v = valuation(s)
    classes[cid].append("inf" if v is None else v)
for cid in sorted(classes):
    vs = sorted(classes[cid], key=lambda x: (x == "inf", x if x != "inf" else 0))
    print("class: valuations", vs)
print("survival by valuation:",
      {("inf" if valuation(s) is None else valuation(s)): survival(s) for _, s in reps})

# ---- Separating pairs: canonical boundary pairs, verified together-then-split ----
pairs = [((22, 21), 1), ((11, 10), 2), ((6, 5), 3), ((3, 2), 4), ((2, 1), 5), ((1, 0), 6)]
all_parts = history + [part]
for (a, b), k in pairs:
    na, nb = "X^%d" % a, "X^%d" % b
    assert all_parts[k - 1][names.index(na)] == all_parts[k - 1][names.index(nb)]
    assert all_parts[k][names.index(na)] != all_parts[k][names.index(nb)]
    print("separating pair: %s vs %s split at pass %d" % (na, nb, k))

# ---- Randomised check: behaviour depends only on valuation ----
rng = random.Random(20261227)
def random_series(v):
    coeffs = [Fraction(0)] * N
    for m in range(v, N):
        coeffs[m] = Fraction(rng.randint(-9, 9), rng.randint(1, 7))
    coeffs[v] = Fraction(rng.randint(1, 9), rng.randint(1, 5)) * rng.choice([1, -1])
    return tuple(coeffs)

for _ in range(300):
    v = rng.randrange(0, N)
    f1, f2 = random_series(v), random_series(v)
    assert obs_sequence(f1) == obs_sequence(f2) == obs_sequence(monomial(v))
assert obs_sequence(zero()) == tuple([True] * 14)
assert obs_sequence(monomial(0)) == tuple([False] * 14)
print("randomised valuation-abstraction check (300 trials): PASS")
print("final stable class count:", len(set(part)))
assert len(set(part)) == 8
