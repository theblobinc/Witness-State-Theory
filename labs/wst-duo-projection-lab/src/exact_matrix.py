"""Exact rational matrix / projection reference implementation (DUO Lab).
Conventional framework FIRST as correctness oracle. All arithmetic exact via
fractions.Fraction. Floats appear only where a function name says so."""
from fractions import Fraction
from math import gcd

def F(x): return Fraction(x)

class Mat:
    """Dense exact rational matrix, rows x cols.

    DIMENSION-PRESERVING (repair of 2026-12-21, adopted-directive item 1):
    domain/codomain dimensions are carried EXPLICITLY via ncols and are
    independent of stored entries, so a zero-row matrix keeps its column
    count: Mat.zero(0,3) is 0x3, the zero map R^3 -> R^0 has nullity 3,
    and the empty observability stack of a 3-dimensional system is 0x3,
    distinct from the 0x0 system. (Reviewer regression table, permanent:
    tests/test_dimension_repair.py.)"""
    def __init__(self, rows, ncols=None):
        self.a = [[Fraction(v) for v in row] for row in rows]
        self.r = len(self.a)
        if ncols is not None:
            self.c = ncols
        else:
            self.c = len(self.a[0]) if self.r else 0
        assert all(len(row) == self.c for row in self.a)
    @property
    def shape(self): return (self.r, self.c)
    @staticmethod
    def zero(r, c): return Mat([[0]*c for _ in range(r)], ncols=c)
    @staticmethod
    def eye(n): return Mat([[1 if i == j else 0 for j in range(n)] for i in range(n)])
    @staticmethod
    def coord_delete(n, keep):
        """Coordinate projection R^n -> R^len(keep) keeping listed indices."""
        return Mat([[1 if j == keep[i] else 0 for j in range(n)] for i in range(len(keep))], ncols=n)
    def __eq__(self, o):
        return isinstance(o, Mat) and self.r == o.r and self.c == o.c and self.a == o.a
    def __repr__(self): return f"Mat({self.a})"
    def T(self): return Mat([[self.a[i][j] for i in range(self.r)] for j in range(self.c)], ncols=self.r)
    def __matmul__(self, o):
        assert self.c == o.r
        return Mat([[sum(self.a[i][k]*o.a[k][j] for k in range(self.c)) for j in range(o.c)] for i in range(self.r)], ncols=o.c)
    def apply(self, v):
        assert len(v) == self.c
        return tuple(sum(self.a[i][k]*Fraction(v[k]) for k in range(self.c)) for i in range(self.r))
    def is_idempotent(self): return self.r == self.c and (self @ self) == self
    def rref(self):
        a = [row[:] for row in self.a]; pivots = []; row = 0
        for col in range(self.c):
            piv = next((i for i in range(row, self.r) if a[i][col] != 0), None)
            if piv is None: continue
            a[row], a[piv] = a[piv], a[row]
            pv = a[row][col]; a[row] = [x / pv for x in a[row]]
            for i in range(self.r):
                if i != row and a[i][col] != 0:
                    f = a[i][col]; a[i] = [x - f*y for x, y in zip(a[i], a[row])]
            pivots.append(col); row += 1
            if row == self.r: break
        return Mat(a, ncols=self.c), pivots
    def rank(self): return len(self.rref()[1])
    def nullity(self): return self.c - self.rank()
    def kernel_basis(self):
        R, pivots = self.rref(); free = [j for j in range(self.c) if j not in pivots]
        basis = []
        for fcol in free:
            v = [Fraction(0)]*self.c; v[fcol] = Fraction(1)
            for i, pcol in enumerate(pivots): v[pcol] = -R.a[i][fcol]
            basis.append(tuple(v))
        return basis
    def solve(self, b):
        """One exact solution of A x = b, or None if inconsistent."""
        aug = Mat([row[:] + [Fraction(b[i])] for i, row in enumerate(self.a)], ncols=self.c + 1)
        R, pivots = aug.rref()
        for i in range(self.r):
            if all(R.a[i][j] == 0 for j in range(self.c)) and R.a[i][self.c] != 0: return None
        x = [Fraction(0)]*self.c
        for i, pcol in enumerate(pivots):
            if pcol < self.c: x[pcol] = R.a[i][self.c]
        return tuple(x)

def stack(*mats):
    rows = []
    for m in mats: rows += [row[:] for row in m.a]
    return Mat(rows, ncols=mats[0].c if mats else 0)

def observability(A, P, k):
    """O_k = [P; PA; ...; PA^{k-1}] for x' = A x, y = P x."""
    if k == 0: return Mat.zero(0, A.c)
    blocks, cur = [], Mat.eye(A.c)
    for _ in range(k):
        blocks.append(P @ cur); cur = A @ cur
    return stack(*blocks)

def d_unresolved(A, P, k):
    return A.c - observability(A, P, k).rank()

def fibre_finite(P, domain):
    """Group a finite domain (iterable of tuples) by P(x). Returns dict y -> [x].

    SET SEMANTICS (adopted-directive item 2, 2026-12-21): the domain is a
    SET of states - duplicate entries are deduplicated on entry, so
    [(1,), (1,)] is the one-state domain {(1,)} and costs 0 witness bits
    under any projection. Call sites that genuinely need instance counts
    must use fibre_finite_multiset, typed explicitly as a multiset."""
    out = {}
    for x in domain:
        xt = tuple(Fraction(v) for v in x)
        lst = out.setdefault(P.apply(x), [])
        if xt not in lst: lst.append(xt)
    return out

def fibre_finite_multiset(P, domain):
    """Multiset variant of fibre_finite: duplicate domain entries are kept
    as distinct instances. Use ONLY where instance multiplicity is the
    intended semantics; M(P,X,C) uses the set reading (fibre_finite)."""
    out = {}
    for x in domain: out.setdefault(P.apply(x), []).append(tuple(Fraction(v) for v in x))
    return out

def witnessed(P, W, x):
    """P_w(x) = (P(x), W(x)); W is a Mat or callable."""
    wv = W.apply(x) if isinstance(W, Mat) else W(x)
    return (P.apply(x), wv)

def refined_fibre(P, W, domain, y, w):
    return [x for x in domain if P.apply(x) == y and (W.apply(x) if isinstance(W, Mat) else W(x)) == w]

def min_witness_bits_finite(P, domain):
    """ceil(log2(max fibre cardinality)); 0 when all fibres are singletons."""
    fib = fibre_finite(P, domain)
    m = max((len(v) for v in fib.values()), default=1)
    bits = 0
    while (1 << bits) < m: bits += 1
    return bits

def supplementary_needed(P):
    """n - rank(P): min supplementary independent scalar linear measurements
    for arbitrary states (linear bound, directive s.7)."""
    return P.c - P.rank()


# --- RREF <-> rank bridge (adopted-directive A.3, 2026-12-21) ---
# FINDING (permanent, tests/test_rref_rank_bridge.py): the abstract stack
# model's hypotheses (new-pivot blocks pairwise disjoint and strictly
# increasing in concatenation order) are NOT satisfied by chronological
# per-block pivot extraction from a real observability stack:
#   A: A=I_2, P=[1 0], k=2: per-block pivots [0],[0] - concatenation has
#      length 2 but the stack rank is 1 (duplicate pivot across blocks).
#   B: A=swap, P=[0 1], k=2: chronological NEW pivots are [1,0], which is
#      NOT strictly increasing, though the rank is 2.
# RESTATED MODEL (matching the engine): the canonical pivot list of an
# observability stack is the CUMULATIVE RREF pivot list
# cumulative_rref_pivots(A,P,k) = rref(O_k).pivots. It is strictly
# increasing, duplicate-free, and its length equals rank(O_k). Its set
# CONTAINS the union of the per-block pivot sets and can be strictly
# larger: cross-block row combinations create emergent pivots no single
# block has (counterexample C in the regression file). Temporal-chain theorems
# are therefore read with pivotStack := cumulative RREF pivots (sorted
# form); the chronological list is retained as data (it records WHEN a
# direction was first observed) but is never fed to hypotheses that
# require increasing order. A Lean formalization of RREF itself remains
# an open target - this bridge is computationally verified, not formal.

def block_pivots(A, P, k):
    """Per-block RREF pivot lists of [P; PA; ...; PA^{k-1}], in time order."""
    out, cur = [], Mat.eye(A.c)
    for _ in range(k):
        out.append((P @ cur).rref()[1]); cur = A @ cur
    return out

def concat_pivots(A, P, k):
    """Naive concatenation of per-block pivots (NOT a rank in general)."""
    out = []
    for bp in block_pivots(A, P, k): out += bp
    return out

def chronological_new_pivots(A, P, k):
    """New pivots in first-observation (chronological) order."""
    seen, out = set(), []
    for bp in block_pivots(A, P, k):
        for p in bp:
            if p not in seen: seen.add(p); out.append(p)
    return out

def cumulative_rref_pivots(A, P, k):
    """Canonical sorted pivot list: rref of the full observability stack."""
    return observability(A, P, k).rref()[1]

def strictly_increasing(l):
    return all(l[i] < l[i+1] for i in range(len(l)-1))


# --- Minimum linear supplementary witness CONSTRUCTION (directive B.4) ---
# Bound (existing): arbitrary states under a rank-r linear P : R^n -> R^m
# need at least n - r supplementary independent scalar linear measurements
# (rank of any stack [P; S] is at most rank(P) + rows(S)).
# CONSTRUCTION (matching): let pivots be the RREF pivot columns of P and
# F the free columns. Take S = the coordinate functionals e_f^T for f in F.
# Then rank([P; S]) = n: the square submatrix on the RREF pivot rows of P
# together with the rows of S is, in (pivot | free) column order, block
# triangular with identity diagonal blocks (RREF pivot rows give I on pivot
# columns; each e_f row is 0 on pivot columns and I on free columns), so
# it is invertible. Hence D = the stacked solve reconstructs x exactly
# from (P x, S x), and rows(S) = n - rank(P) exactly: the bound is tight.
# Exact conditions: works for every exact rational P, any shape incl.
# 0-row P (S = I_n) and full-column-rank P (S has 0 rows, shape 0 x n).

def supplementary_measurements(P):
    """The B.4 construction: coordinate functionals on the free columns."""
    _, pivots = P.rref()
    free = [j for j in range(P.c) if j not in pivots]
    return Mat([[1 if j == f else 0 for j in range(P.c)] for f in free], ncols=P.c)

def reconstruct_with_supplementary(P, S, y, s):
    """Exact reconstruction of x from y = P x and s = S x, or None."""
    return stack(P, S).solve(tuple(y) + tuple(s))


# --- Task-relative minimum witnesses (directive B.5) ---
# Named extension of M(P,X,C): M(P,X,C,f) with task f. For a finite domain
# X (SET semantics, A.2: deduplicated on entry), projection P and task f,
#   b_min(P,f) = ceil(log2( max_y |{ f(x) : x in F_y }| )),
# F_y = {x in X : P(x) = y}. Both directions (finite, fixed-length codes):
# lower: a witness that determines f on every fibre needs, on the worst
# fibre, at least as many distinct code values as distinct task values,
# so 2^b >= max_y |task values in F_y|; upper: assigning each task value
# in each fibre a distinct code of b = b_min bits (codes may be reused
# across fibres, since y is already known) determines f exactly.
# Special cases: f = identity gives the full finite bound
# ceil(log2(max fibre cardinality)); f constant on each fibre gives 0;
# f a function of P alone gives 0. Cost model: bits, fixed-length,
# kept separate from every other cost model per the charter.

def _ceil_log2(n):
    return 0 if n <= 1 else (n - 1).bit_length()

def task_fibre_table(domain, proj, task):
    """{y: set of task values on F_y} over the deduplicated domain."""
    dom = []
    for x in domain:
        if x not in dom:
            dom.append(x)
    tab = {}
    for x in dom:
        tab.setdefault(proj(x), set()).add(task(x))
    return tab

def task_relative_bits(domain, proj, task):
    """b_min(P,f): minimum fixed-length bits to determine f given P."""
    tab = task_fibre_table(domain, proj, task)
    return _ceil_log2(max((len(v) for v in tab.values()), default=0))

def task_relative_cost(domain, proj, task):
    """M(P,X,C=bits,f) record: bits, worst fibre task count, table sizes."""
    tab = task_fibre_table(domain, proj, task)
    worst = max((len(v) for v in tab.values()), default=0)
    return {"cost_model": "bits_fixed_length", "b_min": _ceil_log2(worst),
            "worst_fibre_task_values": worst,
            "fibres": {repr(y): len(v) for y, v in tab.items()}}


# --- Recursive witness refinement + cost optimization (directive B.6) ---
# On top of B.5: a refinement sequence is a list of projections applied
# cumulatively; the joint observation at stage k is the tuple of the
# first k projections. b_min is antitone along any refinement sequence
# (fibres only shrink, so per-fibre task-value sets only shrink).
# Cost optimization: greedy_next_projection picks, among candidate next
# projections, one minimizing the resulting b_min (first minimizer wins
# ties, deterministically); greedy_refine iterates to a target cost
# (default 0) or candidate exhaustion and returns the chosen sequence
# with its cost profile. Greedy is a heuristic construction, NOT a
# claimed optimum over all sequences - stated plainly.

def joint_projection(projections):
    ps = list(projections)
    if not ps:
        return lambda x: ()
    return lambda x: tuple(p(x) for p in ps)

def refinement_profile(domain, projections, task):
    """[b_min at stage 0..k] for the cumulative refinement sequence."""
    prof = []
    for k in range(len(projections) + 1):
        prof.append(task_relative_bits(domain, joint_projection(projections[:k]), task))
    return prof

def greedy_next_projection(domain, current, candidates, task):
    """(index, resulting b_min) of the best candidate, or None."""
    best = None
    for i, cand in enumerate(candidates):
        b = task_relative_bits(domain, joint_projection(list(current) + [cand]), task)
        if best is None or b < best[1]:
            best = (i, b)
    return best

def greedy_refine(domain, candidates, task, target=0):
    """Greedy refinement: returns (chosen_indices, profile)."""
    chosen, pool, prof = [], list(enumerate(candidates)), [task_relative_bits(domain, joint_projection([]), task)]
    while prof[-1] > target and pool:
        cur = [candidates[i] for i in chosen]
        scored = [(task_relative_bits(domain, joint_projection(cur + [c]), task), j, c) for j, c in pool]
        scored.sort(key=lambda t: (t[0], t[1]))
        b, j, c = scored[0]
        if b >= prof[-1] and prof[-1] > target and len(pool) == len(candidates) - len(chosen) and b == prof[-1]:
            pass
        chosen.append(j); pool = [(jj, cc) for jj, cc in pool if jj != j]; prof.append(b)
        if b == prof[-2] and target < prof[-1]:
            # no-progress pick still consumes the best candidate; loop
            # terminates because the pool shrinks every iteration.
            pass
    return chosen, prof


# --- Time-varying observability + numerical observability (directive B.7) ---
# LTI plateau vs time-varying caveat, PERMANENT REGRESSION PAIR:
# (i) LTI: if the observability row space is A-invariant, rank(O_k)
#     plateaus permanently - no later block adds a pivot.
# (ii) TV: a plateau at stage k can be followed by new information when
#     A_k / P_k vary. Witness: n=2, P=[1 0] constant, A_0=I (stage-1
#     block P A_0 = [1 0], no new pivot), A_1=swap (stage-2 block
#     P A_1 A_0 = [0 1], a new direction): rank profile [1, 1, 2].
# Numerical observability is kept SEPARATE from exact rank: singular
# values are floats at a DECLARED tolerance (charter declared-precision
# rule); effective dimension = # singular values > tol. A matrix can
# have exact rank 2 and effective dimension 1 at tol=1e-2.

def observability_tv(A_list, P_list):
    """Stack [P_0; P_1 A_0; P_2 A_1 A_0; ...] for x_{k+1}=A_k x_k,
    y_k = P_k x_k. len(P_list) stages; A_list needs len(P_list)-1
    entries (extra entries are ignored beyond the last stage)."""
    blocks, cur = [], None
    for k, P in enumerate(P_list):
        if cur is None:
            cur = Mat.eye(P.c)
        blocks.append(P @ cur)
        if k < len(A_list):
            cur = A_list[k] @ cur
    return stack(*blocks) if blocks else Mat.zero(0, P_list[0].c if P_list else 0)

def rank_profile_tv(A_list, P_list):
    """[rank of the TV stack truncated to stages 0..k] for each k."""
    return [observability_tv(A_list, P_list[:k + 1]).rank() for k in range(len(P_list))]

def rank_profile_lti(A, P, kmax):
    return [observability(A, P, k).rank() for k in range(1, kmax + 1)]

def _jacobi_eigenvalues_float(a):
    """Eigenvalues of a small symmetric float matrix (cyclic Jacobi)."""
    import math
    n = len(a); a = [row[:] for row in a]
    for _ in range(100):
        off = max((abs(a[p][q]) for p in range(n) for q in range(p + 1, n)), default=0.0)
        if off < 1e-14:
            break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(a[p][q]) < 1e-15:
                    continue
                theta = 0.5 * math.atan2(2 * a[p][q], a[q][q] - a[p][p]) if a[p][p] != a[q][q] else math.pi / 4
                c, s = math.cos(theta), math.sin(theta)
                for k in range(n):
                    akp, akq = a[k][p], a[k][q]
                    a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq
                for k in range(n):
                    apk, aqk = a[p][k], a[q][k]
                    a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk
    return sorted((a[i][i] for i in range(n)), reverse=True)

def singular_values_float(M):
    """Float singular values via eigenvalues of M^T M (declared float path)."""
    import math
    G = M.T() @ M
    eigs = _jacobi_eigenvalues_float([[float(v) for v in row] for row in G.a])
    return [math.sqrt(max(e, 0.0)) for e in eigs]

def effective_dimension_float(M, tol):
    """# singular values strictly greater than the DECLARED tol."""
    return sum(1 for s in singular_values_float(M) if s > tol)

def gramian_condition_float(M):
    """sigma_max / sigma_min as a float; inf when sigma_min == 0."""
    sv = singular_values_float(M)
    if not sv or sv[-1] == 0.0:
        return float("inf")
    return sv[0] / sv[-1]
