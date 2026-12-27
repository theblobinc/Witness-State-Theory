import sys, random
sys.path.insert(0, "src")
from fractions import Fraction
from exact_matrix import Mat, stack, supplementary_measurements, reconstruct_with_supplementary

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# Edge cases first.
P0 = Mat.zero(0, 3); S0 = supplementary_measurements(P0)
check("zero map R^3->R^0: S = I_3 (3 rows), stack rank 3",
      S0.shape == (3, 3) and S0 == Mat.eye(3) and stack(P0, S0).rank() == 3)
I4 = Mat.eye(4); SI = supplementary_measurements(I4)
check("identity: S has 0 rows, shape 0x4", SI.shape == (0, 4))
Z = Mat.zero(3, 3); SZ = supplementary_measurements(Z)
check("zero 3x3: S = I_3, stack rank 3", SZ == Mat.eye(3) and stack(Z, SZ).rank() == 3)
P1 = Mat([[1, 0, 0]]); S1 = supplementary_measurements(P1)
check("P=[1 0 0]: S = e_2,e_3 rows, stack = I_3 up to order, rank 3",
      S1.shape == (2, 3) and stack(P1, S1).rank() == 3)

# Seeded random exact verification: count, rank, exact reconstruction.
rng = random.Random(20261222)
bad = 0; total = 0
for _ in range(300):
    n = rng.choice([1, 2, 3, 4, 5]); m = rng.choice([0, 1, 2, 3, 4])
    Pm = Mat([[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)], ncols=n) if m else Mat.zero(0, n)
    Sm = supplementary_measurements(Pm)
    total += 1
    ok = Sm.r == n - Pm.rank() and stack(Pm, Sm).rank() == n
    ok = ok and all(sum(1 for v in row if v != 0) == 1 for row in Sm.a)  # unit rows
    for _ in range(3):
        x = tuple(rng.randint(-4, 4) for _ in range(n))
        rec = reconstruct_with_supplementary(Pm, Sm, Pm.apply(x), Sm.apply(x))
        ok = ok and rec == tuple(Fraction(v) for v in x)
    if not ok: bad += 1
check(f"construction exact on {total} random systems (bad={bad})", bad == 0)

# Minimality witness: with one fewer row than n - rank, rank < n always.
P2 = Mat([[1, 1, 0], [0, 0, 1]])
S2 = supplementary_measurements(P2)
check("minimality: n-rank = 1 here; the empty supplement leaves rank 2 < 3",
      S2.r == 1 and P2.rank() == 2 and stack(P2, Mat.zero(0, 3)).rank() == 2)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
