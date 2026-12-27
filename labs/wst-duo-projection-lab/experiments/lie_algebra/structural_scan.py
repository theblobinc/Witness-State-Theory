"""Structural scan: exact Fp linear algebra. For each algebra and
prime: centre dim, derived dim + derived series, lower central series,
adjoint ranks, Killing-form rank (where defined via structure
constants), centralizer dims of basis elements, and (for sl2) the
reduction fibre sizes on the coefficient box [-(p), p]^3 with the
ceil(log2 max fibre) fixed-length witness-bit bound. Finite scan:
observations within these bounds only, never universal theorems."""
import sys, json, itertools, math
sys.path.insert(0, "src")
from lie_algebra.conventional import Fp, Algebra, sl2, heisenberg, _anti

PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]

def rank(rows, p):
    A = [list(r) for r in rows]; rk = 0
    if not A: return 0
    for c in range(len(A[0])):
        piv = next((i for i in range(rk, len(A)) if A[i][c] % p), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], -1, p)
        A[rk] = [(v * inv) % p for v in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c] % p:
                f = A[i][c]; A[i] = [(a - f * b) % p for a, b in zip(A[i], A[rk])]
        rk += 1
        if rk == len(A): break
    return rk

def nullity(rows, n, p):
    return n - rank(rows, p)

def span_dim(vecs, p):
    return rank([list(v) for v in vecs], p) if vecs else 0

def bracket_all(alg, xs, ys):
    return [alg.bracket(x, y) for x in xs for y in ys]

def subspace_basis(vecs, n, p):
    """RREF basis (as vectors) of the span of vecs."""
    A = [list(v) for v in vecs]; basis = []; rk = 0
    for c in range(n):
        piv = next((i for i in range(rk, len(A)) if A[i][c] % p), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], -1, p)
        A[rk] = [(v * inv) % p for v in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c] % p:
                f = A[i][c]; A[i] = [(a - f * b) % p for a, b in zip(A[i], A[rk])]
        basis.append(tuple(A[rk])); rk += 1
        if rk == len(A): break
    return basis

def invariants(alg, p):
    n = alg.dim
    basis = alg.basis_elems()
    # centre: x with [x, e_i] = 0 for all i -> rows over unknowns
    rows = []
    for i in range(n):
        for k in range(n):
            rows.append([alg.bracket(alg.basis(j), alg.basis(i))[k] for j in range(n)])
    centre_dim = nullity(rows, n, p)
    der = subspace_basis(bracket_all(alg, basis, basis), n, p)
    derived_dims = [len(der)]
    cur = der
    for _ in range(6):
        if not cur: break
        nxt = subspace_basis(bracket_all(alg, cur, cur), n, p)
        if len(nxt) == len(cur) and span_dim(list(cur) + list(nxt), p) == len(cur):
            derived_dims.append(len(nxt)); cur = nxt; break
        derived_dims.append(len(nxt)); cur = nxt
        if not cur: break
    lcs_dims = []
    cur = der
    for _ in range(8):
        if not cur: break
        lcs_dims.append(len(cur))
        cur = subspace_basis(bracket_all(alg, basis, cur), n, p)
    nilpotent = bool(lcs_dims) and (len(subspace_basis(
        bracket_all(alg, basis, cur), n, p)) == 0 if cur else True)
    # adjoint ranks + Killing form via structure constants
    ads = []
    for i in range(n):
        M = [[alg.bracket(alg.basis(i), alg.basis(j))[k] for j in range(n)]
             for k in range(n)]
        ads.append(M)
    ad_ranks = [rank([list(r) for r in M], p) for M in ads]
    def matmul(A, B):
        return [[sum(A[i][t] * B[t][j] for t in range(n)) % p for j in range(n)]
                for i in range(n)]
    def trace(A): return sum(A[i][i] for i in range(n)) % p
    K = [[trace(matmul(ads[i], ads[j])) for j in range(n)] for i in range(n)]
    killing_rank = rank([list(r) for r in K], p)
    centralizers = []
    for i in range(n):
        rws = []
        for k in range(n):
            rws.append([alg.bracket(alg.basis(j), alg.basis(i))[k] for j in range(n)])
        centralizers.append(nullity(rws, n, p))
    return {"centre_dim": centre_dim, "derived_dim": len(der),
            "derived_series_dims": derived_dims, "lcs_dims": lcs_dims,
            "ad_ranks": ad_ranks, "killing_rank": killing_rank,
            "centralizer_dims": centralizers}

def sl3(dom):
    """sl3 via 3x3 matrix commutators; basis E01,E02,E10,E12,E20,E21,
    H1=diag(1,-1,0), H2=diag(0,1,-1). Coordinates extracted from the
    commutator matrix C (trace 0): off-diagonals directly, h1 = C00,
    h2 = C00 + C11."""
    def mat(i, j):
        m = [[0]*3 for _ in range(3)]; m[i][j] = 1; return m
    def diag(a, b, c):
        m = [[0]*3 for _ in range(3)]; m[0][0], m[1][1], m[2][2] = a, b, c; return m
    B = [mat(0,1), mat(0,2), mat(1,0), mat(1,2), mat(2,0), mat(2,1),
         diag(1,-1,0), diag(0,1,-1)]
    def mm(A, Bm):
        return [[sum(A[i][t]*Bm[t][j] for t in range(3)) for j in range(3)]
                for i in range(3)]
    def comm(A, Bm):
        X, Y = mm(A, Bm), mm(Bm, A)
        return [[X[i][j]-Y[i][j] for j in range(3)] for i in range(3)]
    def coords(C):
        return (C[0][1], C[0][2], C[1][0], C[1][2], C[2][0], C[2][1],
                C[0][0], C[0][0]+C[1][1])
    table = {}
    for i in range(8):
        for j in range(8):
            cv = coords(comm(B[i], B[j]))
            d = {k: dom.norm(v) for k, v in enumerate(cv) if dom.norm(v) != 0}
            if d: table[(i, j)] = d
    return Algebra(dom, 8, table, ["E01","E02","E10","E12","E20","E21","H1","H2"])

def abelian(dom, n=3):
    return Algebra(dom, n, {}, [f"a{i}" for i in range(n)])

def nonab2(dom):
    return Algebra(dom, 2, _anti(dom, {(0, 1): {1: dom.norm(1)}}), ["x", "y"])

def fibre_stats(p):
    from collections import Counter
    cnt = Counter()
    for t in itertools.product(range(-p, p+1), repeat=3):
        cnt[tuple(v % p for v in t)] += 1
    mx = max(cnt.values())
    return {"box_side": 2*p+1, "max_fibre": mx,
            "min_bits_fixed_length": math.ceil(math.log2(mx)) if mx > 1 else 0}

out = {}
for name, mk in (("sl2", lambda d: sl2(d)), ("heisenberg", heisenberg),
                 ("sl3", sl3), ("abelian3", abelian), ("nonab2", nonab2)):
    out[name] = {}
    for p in PRIMES:
        inv = invariants(mk(Fp(p)), p)
        if name == "sl2": inv["reduction_fibres"] = fibre_stats(p)
        out[name][str(p)] = inv
print(json.dumps(out))
