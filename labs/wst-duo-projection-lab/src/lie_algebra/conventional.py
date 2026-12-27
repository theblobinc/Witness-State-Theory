"""Conventional Lie-bracket reference implementation (exact arithmetic).

Domains: Z (int), Q (Fraction), F_p (int mod p). A bracket is given by a
basis table: table[(i,j)] = {k: coeff} meaning [e_i, e_j] = sum_k c e_k,
extended bilinearly. Alternation, skew-symmetry and Jacobi are checked as
SEPARATE conditions. No claim is made from a finite scan beyond its bounds.
"""
from fractions import Fraction
import itertools

class Dom:
    def __init__(self, kind, p=None):
        self.kind, self.p = kind, p
    def z(self): return 0
    def norm(self, a):
        if self.kind == "Fp": return a % self.p
        if self.kind == "Q": return Fraction(a)
        return int(a)
    def add(self, a, b): return self.norm(a + b)
    def neg(self, a): return self.norm(-a)
    def mul(self, a, b): return self.norm(a * b)
    def eq(self, a, b): return self.norm(a) == self.norm(b)
    def iszero(self, a): return self.norm(a) == 0
    def __repr__(self): return f"Dom({self.kind},{self.p})"

Z = Dom("Z"); Q = Dom("Q")
def Fp(p): return Dom("Fp", p)

class Algebra:
    """Basis-indexed bilinear bracket over a domain."""
    def __init__(self, dom, dim, table, names=None):
        self.dom, self.dim, self.table = dom, dim, table
        self.names = names or [f"e{i}" for i in range(dim)]
    def basis(self, i):
        v = [self.dom.z()] * self.dim; v[i] = self.dom.norm(1); return tuple(v)
    def zero(self): return tuple(self.dom.z() for _ in range(self.dim))
    def add(self, x, y): return tuple(self.dom.add(a, b) for a, b in zip(x, y))
    def neg(self, x): return tuple(self.dom.neg(a) for a in x)
    def smul(self, c, x): return tuple(self.dom.mul(c, a) for a in x)
    def bracket(self, x, y):
        out = list(self.zero())
        for i in range(self.dim):
            for j in range(self.dim):
                if self.dom.iszero(x[i]) or self.dom.iszero(y[j]): continue
                for k, c in self.table.get((i, j), {}).items():
                    out[k] = self.dom.add(out[k], self.dom.mul(self.dom.mul(x[i], y[j]), c))
        return tuple(out)
    def is_alternating_on(self, elems):
        return all(self.bracket(x, x) == self.zero() for x in elems)
    def is_skew_on(self, elems):
        return all(self.bracket(x, y) == self.neg(self.bracket(y, x))
                   for x in elems for y in elems)
    def jacobi(self, x, y, z):
        t = self.add(self.bracket(x, self.bracket(y, z)),
                     self.bracket(y, self.bracket(z, x)))
        return self.add(t, self.bracket(z, self.bracket(x, y)))
    def jacobi_terms(self, x, y, z):
        return (self.bracket(x, self.bracket(y, z)),
                self.bracket(y, self.bracket(z, x)),
                self.bracket(z, self.bracket(x, y)))
    def basis_elems(self): return [self.basis(i) for i in range(self.dim)]
    def all_elems_small(self):
        # all coefficient vectors over {0,1} (exact for F_p checks; sample for Z/Q)
        return [tuple(self.dom.norm(b) for b in bits)
                for bits in itertools.product([0, 1], repeat=self.dim)]

def _anti(dom, pairs):
    """Build a table from (i,j)->coeffs for i<j plus self-brackets given
    explicitly with key (i,i); fills reversed pairs by negation."""
    t = {}
    for (i, j), coeffs in pairs.items():
        t[(i, j)] = dict(coeffs)
        if i != j:
            t[(j, i)] = {k: dom.neg(c) for k, c in coeffs.items()}
    return t

def sl2(dom, modified=False):
    """Basis order E=0, F=1, H=2. [H,E]=2E, [H,F]=-2F, [E,F]=H.
    Modified candidate: [H,E] := -2E (reversed consistently), others unchanged."""
    two = dom.norm(2)
    he = dom.neg(two) if modified else two
    pairs = {(0, 1): {2: dom.norm(1)},          # [E,F]=H
             (0, 2): {0: dom.neg(he)},          # [E,H] = -[H,E]
             (1, 2): {1: two}}                  # [F,H] = 2F  (since [H,F]=-2F)
    return Algebra(dom, 3, _anti(dom, pairs), ["E", "F", "H"])

def heisenberg(dom):
    """Basis X=0, Y=1, Z=2; [X,Y]=Z, all other basis brackets 0."""
    return Algebra(dom, 3, _anti(dom, {(0, 1): {2: dom.norm(1)}}), ["X", "Y", "Z"])

def counterexample1():
    """V 1-dim over F_2, [x,y] = x*y. Bilinear, skew-symmetric; alternation
    FAILS at x=1. Jacobi FAILS independently (cyclic sum = xyz)."""
    return Algebra(Fp(2), 1, {(0, 0): {0: 1}}, ["x"])

def counterexample2():
    """Basis e=0, z=1 over F_2; [e,e]=z, other basis brackets 0.
    Bilinear, skew-symmetric, Jacobi HOLDS; alternation FAILS."""
    return Algebra(Fp(2), 2, {(0, 0): {1: 1}}, ["e", "z"])

def reduce_mod(alg, p):
    """Reduce structure constants mod p (Z or Q-with-denominator-coprime-to-p
    inputs only; here used on integer tables)."""
    d = Fp(p)
    t = {k: {kk: d.norm(int(vv)) for kk, vv in v.items() if d.norm(int(vv)) != 0}
         for k, v in alg.table.items()}
    return Algebra(d, alg.dim, t, alg.names)

def centre(alg):
    """Basis of the centre over F_p (exact Gaussian elimination)."""
    assert alg.dom.kind == "Fp"
    p = alg.dom.p; n = alg.dim
    rows = []
    for j in range(n):
        for i in range(n):
            b = alg.bracket(alg.basis(i), alg.basis(j))
            rows.append(list(b))
    # unknowns x_j: sum_j x_j * [e_i, e_j] = 0 for all i -> rows are coeff rows
    M = [[rows[i * n + j][k] for j in range(n)] for i in range(n) for k in range(n)]
    # nullspace via RREF
    piv = []; r0 = 0; A = [row[:] for row in M]
    for c in range(n):
        pivrow = next((rr for rr in range(r0, len(A)) if A[rr][c] % p), None)
        if pivrow is None: continue
        A[r0], A[pivrow] = A[pivrow], A[r0]
        inv = pow(A[r0][c], -1, p)
        A[r0] = [(v * inv) % p for v in A[r0]]
        for rr in range(len(A)):
            if rr != r0 and A[rr][c] % p:
                f = A[rr][c]; A[rr] = [(a - f * b) % p for a, b in zip(A[rr], A[r0])]
        piv.append(c); r0 += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        v = [0] * n; v[f] = 1
        for i, c in enumerate(piv): v[c] = (-A[i][f]) % p
        basis.append(tuple(v))
    return basis

def derived_basis(alg):
    """Span of all basis brackets over F_p, returned as list of vectors."""
    vecs = [alg.bracket(alg.basis(i), alg.basis(j))
            for i in range(alg.dim) for j in range(alg.dim)]
    return [v for v in vecs if any(v)]

def duo_mod_decompose(N, p):
    """DUO Mod p+1: N = c*p + r with 1 <= r <= p (positive contract form,
    for N >= 1); pi_p(N) = r mod p. Returns (c, r, pi)."""
    assert N >= 1 and p >= 2
    c, rem = divmod(N - 1, p)
    r = rem + 1
    assert N == c * p + r and 1 <= r <= p
    return c, r, r % p

def duo_mod_reconstruct(c, r, p):
    return c * p + r
