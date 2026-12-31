#!/usr/bin/env python3
"""t=2 abelian-host probe for the shared node R3.H2.R1.H3.

work_id: hodge-t2-abelian-host-20261231

Exact arithmetic only (stdlib fractions; K = Q(a), a = zeta_3, a^2 = -1 - a).

Model (the Q7 model of docs/H3-TRANSFER-M1-PROBES-20261230.md, extended
from (1,1) to (2,2)):
  * Rational (1,1) classes on E^n (E the Fermat cubic, CM by K) are the
    Hermitian n x n matrices over K; Q-dimension n^2.
  * Rational (2,2) classes on E^4 are the Hermitian forms on /\^2 K^4,
    i.e. Hermitian 6 x 6 matrices over K; Q-dimension 36 = C(4,2)^2.
  * A divisor class is a Hermitian 4 x 4 matrix; the (2,2) class of a
    product of two divisors is the wedge Hermitian form on /\^2 K^4.
  * An abelian surface in E^4 is the image of E^2 under a 4 x 2 matrix N
    over K; its (2,2) class is the rank-one Hermitian form u u^* where
    u in /\^2 K^4 is the Pluecker vector of N.
  * The constructible support span C is the Q-span of the divisor-product
    classes and the abelian-surface classes: exactly the surface classes
    the matrix / Hermitian data itself constructs.
  * The support filtration step the node uses at t = 2 is
    F_2 = S = span_Q of fundamental classes of subvarieties of dimension
    <= 2 in Y.  Steps F_0 = F_1 = 0 (a degree-4 class supported in
    dimension <= 1 is zero), F_4 = W, and F_3 is not a step the tuple
    uses.  The probe asks whether F_2 is determined by the 9 x 4 matrix
    data over K.

Modes:
  core      -- wedge span, abelian span, combined span C, orthogonal
               complement of C, and the vanishing space Z of Hermitian
               forms annihilating every decomposable Pluecker vector.
  core-alt  -- the same ranks with an independent generating set.
  hosts     -- for three 9 x 4 host matrices over K: pullback ranks on
               (1,1) and on (2,2), and the pushforward-kernel dimension.
  hosts-alt -- the same host computation, independently coded path
               (same file, different pullback assembly order) plus the
               filtration-consequence dimensions.

Every output is a JSON document of exact rational data.
"""
import sys, json
from fractions import Fraction as F

# ---------------------------------------------------------------- K = Q(a)
def kadd(x, y): return (x[0] + y[0], x[1] + y[1])
def kneg(x): return (-x[0], -x[1])
def ksub(x, y): return (x[0] - y[0], x[1] - y[1])
def kmul(x, y):
    # (x0 + x1 a)(y0 + y1 a), a^2 = -1 - a
    return (x[0] * y[0] - x[1] * y[1],
            x[0] * y[1] + x[1] * y[0] - x[1] * y[1])
def kconj(x):
    # conj(a) = a^2 = -1 - a ; conj(x0 + x1 a) = (x0 - x1) - x1 a
    return (x[0] - x[1], -x[1])
K0 = (F(0), F(0)); K1 = (F(1), F(0)); KA = (F(0), F(1))
KA2 = kconj(KA)  # a^2 = -1 - a
def kscal(q, x): return (q * x[0], q * x[1])

# ------------------------------------------------------- Hermitian handling
PAIRS4 = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]

def herm_vec(H, n):
    """Vectorize an n x n Hermitian matrix over K as a Q-vector of length n^2:
    diagonal entries (in Q), then for i<j the pair (x, y) of H[i][j] = x + y a."""
    v = []
    for i in range(n):
        assert H[i][i][1] == 0, "diagonal must be rational"
        v.append(H[i][i][0])
    for i in range(n):
        for j in range(i + 1, n):
            v.append(H[i][j][0]); v.append(H[i][j][1])
    return v

def herm_from_vec(v, n):
    H = [[K0] * n for _ in range(n)]
    idx = 0
    for i in range(n):
        H[i][i] = (v[idx], F(0)); idx += 1
    for i in range(n):
        for j in range(i + 1, n):
            H[i][j] = (v[idx], v[idx + 1]); idx += 2
            H[j][i] = kconj(H[i][j])
    return H

def zero_herm(n):
    return [[K0] * n for _ in range(n)]

# ------------------------------------------------------------- Q-linear algebra
class QSpan:
    """Incremental reduced row-echelon basis of a subspace of Q^d."""
    def __init__(self, d):
        self.d = d
        self.pivots = {}  # pivot index -> reduced vector (list of Fraction)

    def insert(self, v):
        v = list(v)
        for p in sorted(self.pivots):
            if v[p] != 0:
                f = v[p]
                row = self.pivots[p]
                v = [vi - f * ri for vi, ri in zip(v, row)]
        piv = None
        for i, vi in enumerate(v):
            if vi != 0:
                piv = i; break
        if piv is None:
            return False
        inv = F(1) / v[piv]
        v = [vi * inv for vi in v]
        for p in list(self.pivots):
            row = self.pivots[p]
            if row[piv] != 0:
                f = row[piv]
                self.pivots[p] = [ri - f * vi for ri, vi in zip(row, v)]
        self.pivots[piv] = v
        return True

    @property
    def rank(self):
        return len(self.pivots)

    def basis(self):
        return [self.pivots[p] for p in sorted(self.pivots)]

    def contains(self, v):
        v = list(v)
        for p in sorted(self.pivots):
            if v[p] != 0:
                f = v[p]
                row = self.pivots[p]
                v = [vi - f * ri for vi, ri in zip(v, row)]
        return all(vi == 0 for vi in v)

def nullspace(basis_rows, d):
    """Basis of {x in Q^d : B x = 0} for B given by basis_rows (independent)."""
    # RREF of B (rows already independent); free-variable basis.
    rows = [list(r) for r in basis_rows]
    piv_cols = []
    r = 0
    for c in range(d):
        piv = None
        for i in range(r, len(rows)):
            if rows[i][c] != 0:
                piv = i; break
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = F(1) / rows[r][c]
        rows[r] = [x * inv for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        piv_cols.append(c)
        r += 1
        if r == len(rows):
            break
    free = [c for c in range(d) if c not in piv_cols]
    out = []
    for fc in free:
        x = [F(0)] * d
        x[fc] = F(1)
        for i, pc in enumerate(piv_cols):
            x[pc] = -rows[i][fc]
        out.append(x)
    return out

def trace_pairing_vec(u, v, n):
    """Re Tr(X Y) for Hermitian X, Y given as Q-vectors (length n^2).
    Nondegenerate Q-bilinear form on the Hermitian space."""
    X = herm_from_vec(u, n); Y = herm_from_vec(v, n)
    tot = F(0)
    for i in range(n):
        for j in range(n):
            # (XY)_{ii} contribution: sum_j X[i][j] Y[j][i]; take a^0 part after sum
            pass
    # compute sum_{i,j} X[i][j] * conj(Y[i][j]) instead: <X,Y> = sum |.|, also
    # nondegenerate; use the Hilbert-Schmidt form sum_{ij} X_ij * conj(Y_ij),
    # whose rational part we take (it is already rational for Hermitian X, Y
    # summed over all i,j).
    s = K0
    for i in range(n):
        for j in range(n):
            s = kadd(s, kmul(X[i][j], kconj(Y[i][j])))
    assert s[1] == 0
    return s[0]

def orth_complement(basis_rows, d, n):
    """Basis of the orthogonal complement of span(basis_rows) in Q^d under
    the Hilbert-Schmidt pairing on Hermitian n x n matrices."""
    # complement = nullspace of the Gram-like map x -> (<b_i, x>)_i
    rows = []
    for b in basis_rows:
        row = []
        for c in range(d):
            e = [F(0)] * d; e[c] = F(1)
            row.append(trace_pairing_vec(b, e, n))
        rows.append(row)
    return nullspace(rows, d)

# ------------------------------------------------------------- constructions
def herm4_basis():
    out = []
    for i in range(4):
        H = zero_herm(4); H[i][i] = K1; out.append(H)
    for i in range(4):
        for j in range(i + 1, 4):
            H = zero_herm(4); H[i][j] = K1; H[j][i] = K1; out.append(H)
            H = zero_herm(4); H[i][j] = KA; H[j][i] = KA2; out.append(H)
    return out

def wedge_herm(A, B):
    """(2,2) Hermitian form on /\\^2 K^4 of the product of divisor classes
    A, B (Hermitian 4x4).  Entry for pairs p=(i,j), q=(k,l):
    A_ik B_jl - A_il B_jk + B_ik A_jl - B_il A_jk  (K-entries)."""
    W = zero_herm(6)
    for pi, (i, j) in enumerate(PAIRS4):
        for qi, (k, l) in enumerate(PAIRS4):
            t1 = ksub(kmul(A[i][k], B[j][l]), kmul(A[i][l], B[j][k]))
            t2 = ksub(kmul(B[i][k], A[j][l]), kmul(B[i][l], A[j][k]))
            W[pi][qi] = kadd(t1, t2)
    return W

def wedge_herm_alt(A, B):
    """Independent route: extract the (2,2) coefficients of the differential
    form alpha /\\ beta by reordering dz_i /\\ dbar z_j /\\ dz_k /\\ dbar z_l
    into (dz_p /\\ dz_q) /\\ (dbar z_r /\\ dbar z_s).  Entry for pairs
    p=(i,k), q=(j,l):  -(A_ij B_kl - A_kj B_il - A_il B_kj + A_kl B_ij).
    This equals -wedge_herm(A, B) entrywise (checked in run_core)."""
    W = zero_herm(6)
    for pi, (i, k) in enumerate(PAIRS4):
        for qi, (j, l) in enumerate(PAIRS4):
            t = kadd(ksub(kmul(A[i][j], B[k][l]), kmul(A[k][j], B[i][l])),
                     ksub(kmul(A[k][l], B[i][j]), kmul(A[i][l], B[k][j])))
            W[pi][qi] = kneg(t)
    return W

def wedge_span(mode="core"):
    bas = herm4_basis()
    sp = QSpan(36)
    vecs = []
    fn = wedge_herm_alt if mode == "core-alt" else wedge_herm
    for x in range(len(bas)):
        for y in range(x, len(bas)):
            v = herm_vec(fn(bas[x], bas[y]), 6)
            vecs.append(v)
            sp.insert(v)
    return sp, vecs

def plucker(N):
    """N: 4 rows x 2 cols over K.  Returns the Pluecker vector in K^6."""
    u = []
    for (i, j) in PAIRS4:
        u.append(ksub(kmul(N[i][0], N[j][1]), kmul(N[i][1], N[j][0])))
    return u

def rank1_herm(u):
    H = zero_herm(6)
    for p in range(6):
        for q in range(6):
            H[p][q] = kmul(u[p], kconj(u[q]))
    return H

def abelian_generators(mode):
    """Yield 4x2 matrices N over K from the chosen generating family."""
    if mode == "core":
        S = [K0, K1, KA, KA2]
    else:  # core-alt: signed generating set
        S = [K0, K1, kneg(K1), KA, kneg(KA), KA2, kneg(KA2)]
    row_pairs = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    if mode != "core":
        row_pairs = [(0, 1), (2, 3), (0, 3), (1, 2)]
    count = 0
    for (r1, r2) in row_pairs:
        others = [r for r in range(4) if r not in (r1, r2)]
        for order in (0, 1):
            for b00 in S:
                for b01 in S:
                    for b10 in S:
                        for b11 in S:
                            N = [[K0, K0] for _ in range(4)]
                            if order == 0:
                                N[r1] = [K1, K0]; N[r2] = [K0, K1]
                            else:
                                N[r1] = [K0, K1]; N[r2] = [K1, K0]
                            N[others[0]] = [b00, b01]
                            N[others[1]] = [b10, b11]
                            count += 1
                            yield N
    # column-scaled variants (multiply second column by a) for a subfamily
    for (r1, r2) in [(0, 1)]:
        others = [r for r in range(4) if r not in (r1, r2)]
        S2 = [K0, K1, KA]
        for b00 in S2:
            for b01 in S2:
                for b10 in S2:
                    for b11 in S2:
                        N = [[K0, K0] for _ in range(4)]
                        N[r1] = [K1, K0]; N[r2] = [K0, K1]
                        N[others[0]] = [b00, b01]
                        N[others[1]] = [b10, b11]
                        N = [[row[0], kmul(KA, row[1])] for row in N]
                        yield N

def abelian_span(mode):
    sp = QSpan(36)
    n_gen = 0
    for N in abelian_generators(mode):
        u = plucker(N)
        if all(x == K0 for x in u):
            continue
        n_gen += 1
        sp.insert(herm_vec(rank1_herm(u), 6))
    return sp, n_gen

def hermitian_value(Phi, u):
    """u^* Phi u in Q for Hermitian 6x6 Phi and u in K^6 (exact)."""
    s = K0
    for p in range(6):
        for q in range(6):
            s = kadd(s, kmul(kconj(u[p]), kmul(Phi[p][q], u[q])))
    assert s[1] == 0, "Hermitian value must be rational"
    return s[0]

def vanishing_space(mode):
    """Z = {Phi in Herm_6 : u^* Phi u = 0 for every decomposable u from the
    generating family}.  Returns (dimension, basis as Q-vectors)."""
    # coefficient rows: for each u, the Q-linear functional Phi -> u^* Phi u.
    # Build the functional's coefficient vector by evaluating on the Herm basis.
    basis_mats = []
    for i in range(6):
        H = zero_herm(6); H[i][i] = K1; basis_mats.append(H)
    for i in range(6):
        for j in range(i + 1, 6):
            H = zero_herm(6); H[i][j] = K1; H[j][i] = K1; basis_mats.append(H)
            H = zero_herm(6); H[i][j] = KA; H[j][i] = KA2; basis_mats.append(H)
    rows = []
    seen = set()
    for N in abelian_generators(mode):
        u = plucker(N)
        if all(x == K0 for x in u):
            continue
        row = tuple(hermitian_value(H, u) for H in basis_mats)
        if row in seen:
            continue
        seen.add(row)
        rows.append(list(row))
    # nullspace of the row system, in the herm_vec coordinate order:
    # basis_mats order matches herm_vec order (diagonal first, then pairs
    # with (1) and (a) entries) -- verify: herm_vec lists diag, then for
    # i<j the (x, y) of entry (i,j); basis_mats appends diag, then the
    # entry-1 matrix and the entry-a matrix per pair.  Same order.
    ns = nullspace(rows, 36)
    return len(ns), ns, len(rows)

def run_core(mode):
    # entry-level cross-check of the two wedge routes on test pairs
    bas0 = herm4_basis()
    for (x, y) in [(0, 5), (3, 9), (7, 12), (1, 15)]:
        w1 = wedge_herm(bas0[x], bas0[y])
        w2 = wedge_herm_alt(bas0[x], bas0[y])
        for p in range(6):
            for q in range(6):
                assert w2[p][q] == kneg(w1[p][q]), "wedge routes disagree"
    # diagonal sanity: wedge(diag(l), diag(l)) on pair (i,j) is 2 l_i l_j
    lam = [F(2), F(3), F(5), F(7)]
    D = zero_herm(4)
    for i in range(4):
        D[i][i] = (lam[i], F(0))
    Wd = wedge_herm(D, D)
    for pi, (i, j) in enumerate(PAIRS4):
        assert Wd[pi][pi] == (2 * lam[i] * lam[j], F(0))
    wsp, _ = wedge_span(mode)
    asp, n_gen = abelian_span(mode)
    combined = QSpan(36)
    for v in wsp.basis():
        combined.insert(v)
    for v in asp.basis():
        combined.insert(v)
    comp = orth_complement(combined.basis(), 36, 6)
    zdim, zbasis, n_eq = vanishing_space(mode)
    # checks: complement vectors are Hermitian (by construction), nonzero,
    # orthogonal to C; and Z compared with the complement.
    checks = {}
    checks["complement_orthogonal_to_C"] = all(
        trace_pairing_vec(c, b, 6) == 0 for c in comp for b in combined.basis())
    checks["complement_nonzero"] = all(any(x != 0 for x in c) for c in comp)
    # is every complement vector in Z?  (u^* c u == 0 for all decomposable u)
    if comp:
        basis_mats = []
        for i in range(6):
            H = zero_herm(6); H[i][i] = K1; basis_mats.append(H)
        for i in range(6):
            for j in range(i + 1, 6):
                H = zero_herm(6); H[i][j] = K1; H[j][i] = K1; basis_mats.append(H)
                H = zero_herm(6); H[i][j] = KA; H[j][i] = KA2; basis_mats.append(H)
        ok = True
        for c in comp:
            Phi = herm_from_vec(c, 6)
            for N in abelian_generators(mode):
                u = plucker(N)
                if all(x == K0 for x in u):
                    continue
                if hermitian_value(Phi, u) != 0:
                    ok = False; break
            if not ok:
                break
        checks["complement_lies_in_Z"] = ok
    checks["Z_dim_equals_complement_dim"] = (zdim == len(comp))
    # does the full rank-1 span (all u in K^6, not only decomposable) reach W?
    full = QSpan(36)
    import itertools
    small = [K0, K1, KA, KA2, kneg(K1)]
    cnt = 0
    for u in itertools.product(small, repeat=6):
        if all(x == K0 for x in u):
            continue
        cnt += 1
        if full.insert(herm_vec(rank1_herm(list(u)), 6)) and full.rank == 36:
            break
    checks["all_rank1_span_rank"] = full.rank
    out = {
        "mode": mode,
        "work_id": "hodge-t2-abelian-host-20261231",
        "dim_W_22": 36,
        "wedge_span_rank_divisor_products": wsp.rank,
        "abelian_span_rank": asp.rank,
        "abelian_generators_used": n_gen,
        "constructible_span_rank_C": combined.rank,
        "complement_dim": len(comp),
        "complement_basis": [[str(x) for x in c] for c in comp],
        "vanishing_space_Z_dim": zdim,
        "vanishing_space_Z_equations": n_eq,
        "checks": checks,
    }
    return out

# ------------------------------------------------------------------- hosts
def host_matrices():
    I = [[K1 if i == j else K0 for j in range(4)] for i in range(4)]
    def rows_from(extra):
        return [row[:] for row in I] + extra
    A = rows_from([[K0] * 4 for _ in range(5)])
    B = rows_from([
        [K1, K1, K0, K0],
        [K0, K0, K1, K1],
        [K1, K0, K1, K0],
        [K0, K1, K0, K1],
        [K1, K1, K1, K1],
    ])
    C = rows_from([
        [KA, K0, K0, K1],
        [K0, KA2, K1, K0],
        [K1, K0, KA, K0],
        [K0, K1, K0, KA2],
        [K1, K1, K1, K1],
    ])
    return {"A_coordinate": A, "B_addition_graph": B, "C_cm_twisted": C}

def pullback_ranks(M, reverse=False):
    """M: 9x4 over K.  Pullback on (1,1): H -> M^* H M, image =
    span of rank-one cross forms of the rows of M.  Pullback on (2,2):
    H -> S^* H S with S = /\\^2 M, image = span of cross forms of the
    columns of S (indexed by ambient pairs)."""
    # Pullback image = span over Q of S^* H S as H ranges over a Q-basis of
    # the ambient Hermitian space.  For a basis element supported at the
    # ambient index pair (i, j) with entry c in {1, a} (and conj(c) at
    # (j, i)), S^* H S has entries
    #   c * conj(s_i[q]) s_j[r] + conj(c) * conj(s_j[q]) s_i[r],
    # and for a diagonal basis element at i it is conj(s_i[q]) s_i[r],
    # where s_i is the i-th vector of the pullback matrix.
    def image_span(vecs, n_out):
        sp = QSpan(n_out * n_out)
        order = list(range(len(vecs)))
        if reverse:
            order = order[::-1]
        for ii in order:
            H = zero_herm(n_out)
            for q in range(n_out):
                for r in range(n_out):
                    H[q][r] = kmul(kconj(vecs[ii][q]), vecs[ii][r])
            sp.insert(herm_vec(H, n_out))
            for jj in order:
                if jj <= ii:
                    continue
                for c in (K1, KA):
                    H = zero_herm(n_out)
                    for q in range(n_out):
                        for r in range(n_out):
                            H[q][r] = kadd(
                                kmul(c, kmul(kconj(vecs[ii][q]), vecs[jj][r])),
                                kmul(kconj(c), kmul(kconj(vecs[jj][q]), vecs[ii][r])))
                    sp.insert(herm_vec(H, n_out))
        return sp
    # (1,1): pullback matrix rows are the rows of M (vectors in K^4)
    sp1 = image_span([row[:] for row in M], 4)
    # (2,2): S = /\^2 M, columns indexed by ambient pairs of rows
    pairs9 = [(i, j) for i in range(9) for j in range(i + 1, 9)]
    Scols = []
    for (i, j) in pairs9:
        col = []
        for (k, l) in PAIRS4:
            col.append(ksub(kmul(M[i][k], M[j][l]), kmul(M[i][l], M[j][k])))
        Scols.append(col)
    sp2 = image_span(Scols, 6)
    # rank of M over K and of S over K (K-rank via Q-span trick: use fractions
    # elimination over K directly)
    def krank(mat, nrows, ncols):
        A = [row[:] for row in mat]
        r = 0
        for c in range(ncols):
            piv = None
            for i in range(r, nrows):
                if A[i][c] != K0:
                    piv = i; break
            if piv is None:
                continue
            A[r], A[piv] = A[piv], A[r]
            pv = A[r][c]
            # inverse of pv in K: conj(pv)/Norm(pv)
            nrm = pv[0] * pv[0] - pv[0] * pv[1] + pv[1] * pv[1]  # |x+ya|^2 = x^2 - xy + y^2
            inv = (pv[0] - pv[1]) / nrm, (-pv[1]) / nrm
            # conj(pv) = (pv0 - pv1) - pv1 a ; divide by norm
            inv = ((pv[0] - pv[1]) / nrm, (-pv[1]) / nrm)
            A[r] = [kmul(inv, x) for x in A[r]]
            for i in range(nrows):
                if i != r and A[i][c] != K0:
                    f = A[i][c]
                    A[i] = [ksub(a, kmul(f, b)) for a, b in zip(A[i], A[r])]
            r += 1
        return r
    krank_M = krank(M, 9, 4)
    Smat = [[Scols[x][p] for x in range(len(pairs9))] for p in range(6)]
    # S as map K^6 -> K^36: rank = rank of its 36x6 matrix (rows = ambient pairs)
    Smat2 = [[Scols[x][p] for p in range(6)] for x in range(len(pairs9))]
    krank_S = krank(Smat2, len(pairs9), 6)
    return {
        "pullback_11_rank": sp1.rank,
        "pullback_22_rank": sp2.rank,
        "krank_M": krank_M,
        "krank_wedge2_M": krank_S,
        "pushforward_kernel_dim_22": 36 - sp2.rank,
    }

def run_hosts(mode):
    out = {"mode": mode, "work_id": "hodge-t2-abelian-host-20261231", "hosts": {}}
    for name, M in host_matrices().items():
        out["hosts"][name] = pullback_ranks(M, reverse=(mode == "hosts-alt"))
    if mode == "hosts-alt":
        # filtration consequence, recomputed from the alt core span
        wsp, _ = wedge_span()
        asp, _ = abelian_span("core-alt")
        combined = QSpan(36)
        for v in wsp.basis():
            combined.insert(v)
        for v in asp.basis():
            combined.insert(v)
        out["filtration_consequence"] = {
            "constructible_span_rank_C": combined.rank,
            "dim_W": 36,
            "candidate_F2_dims": sorted({combined.rank, 36}),
            "dim_W_mod_F2_candidates": sorted({36 - combined.rank, 0}),
        }
    return out

if __name__ == "__main__":
    mode = sys.argv[1]
    outpath = sys.argv[2]
    if mode in ("core", "core-alt"):
        res = run_core(mode)
    elif mode in ("hosts", "hosts-alt"):
        res = run_hosts(mode)
    else:
        raise SystemExit("unknown mode " + mode)
    with open(outpath, "w") as f:
        json.dump(res, f, indent=1, sort_keys=True)
    print("WROTE", outpath)
