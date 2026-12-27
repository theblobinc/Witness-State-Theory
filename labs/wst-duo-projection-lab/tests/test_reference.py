import sys, itertools
sys.path.insert(0, "src")
from fractions import Fraction
from exact_matrix import Mat, stack, observability, d_unresolved, fibre_finite, \
    witnessed, refined_fibre, min_witness_bits_finite, supplementary_needed

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

PAIRS = [(2,1),(3,2),(4,3),(4,2),(5,4),(5,3),(5,2),(6,4),(6,3),(6,2),
         (8,4),(10,4),(11,4),(12,4),(16,3),(32,3),(256,3),(1024,3)]
for (n, m) in PAIRS:
    P = Mat.coord_delete(n, list(range(m)))
    check(f"rank-nullity {n}->{m}", P.rank() == m and P.nullity() == n - m
          and supplementary_needed(P) == n - m)
    # complementary-subspace reconstruction: witness = deleted coordinates
    W = Mat.coord_delete(n, list(range(m, n)))
    x = tuple(Fraction(i + 1, i + 2) for i in range(n))
    y, wv = witnessed(P, W, x)
    rec = [None]*n
    for i, v in zip(range(m), y): rec[i] = v
    for i, v in zip(range(m, n), wv): rec[i] = v
    check(f"lossless complementary reconstruction {n}->{m}", tuple(rec) == x)

# idempotent endomorphism vs dimension-reducing map (distinct notions)
Q = Mat([[1, 0], [0, 0]])
check("idempotent endomorphism P^2=P (no dim reduction)", Q.is_idempotent() and Q.r == Q.c)
P21 = Mat.coord_delete(2, [0])
check("dimension-reducing map is not square/idempotent", P21.r != P21.c)

# fibres: 5D->3D-style collision on a finite domain, separating/insufficient witnesses
dom = list(itertools.product([0, 1], repeat=3))
P = Mat.coord_delete(3, [0, 1])
fib = fibre_finite(P, dom)
check("finite fibres partition domain", sum(len(v) for v in fib.values()) == 8 and len(fib) == 4)
check("min witness bits = ceil(log2 max fibre) = 1", min_witness_bits_finite(P, dom) == 1)
Wgood = Mat.coord_delete(3, [2]); Wbad = Mat([[0, 0, 0]])
x0, x1 = (0, 0, 0), (0, 0, 1)
check("collision: distinct states, same projection", x0 != x1 and P.apply(x0) == P.apply(x1))
check("separating witness distinguishes", witnessed(P, Wgood, x0) != witnessed(P, Wgood, x1))
check("insufficient witness does not", witnessed(P, Wbad, x0) == witnessed(P, Wbad, x1))
rf = refined_fibre(P, Wgood, dom, P.apply(x0), Wgood.apply(x0))
check("refined fibre subset + singleton here", set(rf) <= set(fib[P.apply(x0)]) and len(rf) == 1)

# temporal observability: rotation-like A on R^2, P = first coordinate
A = Mat([[0, -1], [1, 0]]); P1 = Mat.coord_delete(2, [0])
check("D_unresolved k=1 is 1", d_unresolved(A, P1, 1) == 1)
check("D_unresolved k=2 is 0 (full rank)", d_unresolved(A, P1, 2) == 0)
# degenerate: A = identity, same P -> never observes second coordinate
check("degenerate sampling counterexample: D_unresolved stays 1",
      d_unresolved(Mat.eye(2), P1, 5) == 1)

print("FAILURES:", fails)
sys.exit(1 if fails else 0)
