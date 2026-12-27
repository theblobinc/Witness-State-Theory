import sys, random
sys.path.insert(0, "src")
from fractions import Fraction as F
from compression import (encode_reversible, decode_reversible,
    stored_scalars_reversible, coord_project, decode_lossy, residual_sq,
    subspace_encode, subspace_decode)
P = [0]; Fn = [0]
def check(name, cond):
    if cond: P[0] += 1
    else:
        Fn[0] += 1; print("FAIL", name)
random.seed(160)
bad = 0
for _ in range(300):
    n = random.randint(1, 8)
    keep = sorted(random.sample(range(n), random.randint(0, n)))
    x = tuple(F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(n))
    if decode_reversible(encode_reversible(x, keep), n, keep) != x: bad += 1
    rec = decode_lossy(coord_project(x, keep), n, keep)
    if residual_sq(x, rec) != sum(v * v for v in x if x.index(v) not in keep and True) and False: bad += 1
check("reversible round-trip 300 random", bad == 0)
# lossy residual equals sum of dropped squares exactly
bad = 0
for _ in range(200):
    n = random.randint(1, 8)
    keep = sorted(random.sample(range(n), random.randint(0, n)))
    x = tuple(F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(n))
    rec = decode_lossy(coord_project(x, keep), n, keep)
    expect = sum(x[i] ** 2 for i in range(n) if i not in keep)
    if residual_sq(x, rec) != expect: bad += 1
check("lossy residual = dropped energy 200 random", bad == 0)
check("rate: reversible stores n scalars", all(
    stored_scalars_reversible(n, r) == n for n in range(0, 9) for r in range(0, n + 1)))
check("rate: full keep stores n, supp empty",
    encode_reversible((F(3), F(4)), [0, 1]) == ((F(3), F(4)), ()))
check("rate: empty keep stores 0 + n supp",
    encode_reversible((F(3), F(4)), []) == ((), (F(3), F(4))))
# domain-restricted compression: k-dim coordinate subspace stores k scalars
bad = 0
for _ in range(100):
    a, b = F(random.randint(-9, 9)), F(random.randint(-9, 9))
    x = (a, F(0), b, F(0))
    if subspace_decode(subspace_encode(x, [0, 2]), 4, [0, 2]) != x: bad += 1
check("subspace compression 2 of 4 exact", bad == 0)
check("lossy zero residual iff x in kept coords",
    residual_sq((F(1), F(0)), decode_lossy((F(1),), 2, [0])) == 0 and
    residual_sq((F(1), F(2)), decode_lossy((F(1),), 2, [0])) == 4)
print("PASS", P[0], "FAIL", Fn[0])
sys.exit(0 if Fn[0] == 0 else 1)
