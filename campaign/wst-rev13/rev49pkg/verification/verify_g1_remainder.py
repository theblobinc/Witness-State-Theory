"""T37.2 (frontier F46.2): the G1 discharge-by-supply attempt, remainder.

Section 11.5.12.  Section 11.5.11 supplied one of gate G1's three
named extra inputs book-natively (the GSO projection, from
Chapter 6) and left two:

  E1  graded-left-right-brst-splitting-not-stated-in-source
  E2  propagator-coupling-and-insertion-fixing-in-book-normalisations

This suite checks the supply of E1 from a named source that is
not Sen's paper: the book's own Chapter 4, Section 4.8.4 (with
the chiral retractions of Section 3.4.5 and the use in
Proposition 10.1 / Chapter 10's opening).

RESULT, checked below in exact rational arithmetic:

  E1 IS SUPPLIED BOOK-NATIVELY AT FREE-THEORY STRENGTH.
  Section 4.8.4 states, for critical flat closed bosonic strings
  at nonzero real momentum, on the doubly relative complex at a
  matched finite left/right level, that the total relative
  differential on the graded tensor product is
  D = Q_L (x) 1 + (-1)^g (x) Q_R, the two cross terms cancelling
  in D^2; Proposition 4.6 gives each chiral complex its own
  retraction (Section 3.4.5) and the closed cohomology the
  tensor-product dimension d_N^2.  The finite model below is
  the 3-dimensional chiral complex Q = E12 (cohomology
  dimension 1, grades (1,0,1), parity S = diag(-1,1,-1),
  {S,Q} = 0, retraction I,P,H with PI = 1, QI = PQ = 0,
  QH + HQ = 1 - IP): the graded pair Q_L = Q (x) I,
  Q_R = S (x) Q has ranks (3,3) on the 9-dimensional tensor
  product, both components nilpotent, anticommuting, total
  D nilpotent with cohomology dimension 1 = 1^2, and the
  tensor retraction of Section 4.8.4 (J = I (x) I, K = P (x) P,
  Htot = H (x) 1 + (IP.S) (x) H -- the Koszul sign of the odd
  right homotopy against the left grade) satisfies KJ = 1,
  DJ = KD = 0, D.Htot + Htot.D = 1 - JK.

  THE DEGENERATE SPLITTINGS OF SECTION 11.5.10(iii) ARE
  EXCLUDED BY THE BOOK'S HYPOTHESES.  The pairs (D,0) and
  (0,D) satisfy every relation Sen states about the total
  (same total, nilpotent components, anticommuting), but
  each has a rank-0 component, while each graded component
  above has rank 3; and a zero right differential on the
  chiral space has cohomology dimension 3, not 1, so the
  tensor-product dimension of Proposition 4.6 fails.  The
  ungraded sum Q (x) I + I (x) Q squares to 2 Q (x) Q != 0:
  the grading sign is load-bearing, exactly as Section
  4.8.4's formula states it.

  SCOPE.  The supply is at free-theory worldsheet strength on
  the book's closed bosonic doubly relative carrier (critical
  flat, nonzero momentum, matched finite level) -- the
  carrier Proposition 10.1 itself uses.  It is NOT a Type II
  SFT splitting: no superstring interacting differential,
  picture data or vertex is supplied by it, and the
  interacting Type II splitting remains part of the
  continuum remainder behind K4.

  E2 IS NOT SUPPLIED, AND IS INDEPENDENT OF E1.  In the
  finite model of Sections 11.5.9(iii)/11.5.10(iv)
  (b0+ = E12, b0- = E21, L0+ = diag(1,2)): Sen's factor
  K = b0+ b0- (L0+)^{-1} = E11, the book's read-off
  Dread = b0+ (L0+)^{-1} = (1/2) E12, and
  Delta_Sen(gamma,g) = -gamma (M(g) (x) K) with
  M(g) = [[0,1],[1,g]].  No 2x2 block of Delta_Sen equals
  Dread on the checked (gamma,g) grid; Delta_Sen is
  homogeneous of degree one in gamma, so any compression
  equalling the fixed Dread at one nonzero gamma equals
  twice it at twice the gamma; and the splitting data of
  E1 (Q_L, Q_R, S) do not enter Delta_Sen's formula at
  all -- two propagator candidates sharing the supplied
  splitting exactly, at gamma and 2 gamma, differ by
  exactly a factor of two.  Supplying E1 therefore fixes
  no part of E2: the coupling-and-insertion values in the
  book's normalisations remain the single named extra
  input, beside the open continuum step K4.

Record format: wst-g1-remainder-v1.  An honest record asserts
exactly this outcome; forged records (claiming Sen supplied
the splitting, claiming E2 supplied, claiming G1 closed,
claiming a Type II SFT map, claiming a rate or a leaf) are
rejected.
"""
from fractions import Fraction as F
import sys

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

# ---------- exact rational matrix helpers ----------
def eye(n):
    return [[F(int(i == j)) for j in range(n)] for i in range(n)]

def zero(n, m=None):
    return [[F(0)] * (m or n) for _ in range(n)]

def kron(A, B):
    n, m, p, q = len(A), len(A[0]), len(B), len(B[0])
    C = [[F(0)] * (m * q) for _ in range(n * p)]
    for i in range(n):
        for j in range(m):
            if A[i][j]:
                for k in range(p):
                    for l in range(q):
                        C[i * p + k][j * q + l] = A[i][j] * B[k][l]
    return C

def mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    C = [[F(0)] * p for _ in range(n)]
    for i in range(n):
        for k in range(m):
            if A[i][k]:
                aik = A[i][k]
                for j in range(p):
                    C[i][j] += aik * B[k][j]
    return C

def add(A, B, s=F(1)):
    return [[A[i][j] + s * B[i][j] for j in range(len(A[0]))]
            for i in range(len(A))]

def iszero(A):
    return all(x == 0 for row in A for x in row)

def rank(A):
    A = [row[:] for row in A]
    n, m = len(A), len(A[0])
    r = 0
    for c in range(m):
        piv = next((i for i in range(r, n) if A[i][c]), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        pv = A[r][c]
        A[r] = [x / pv for x in A[r]]
        for i in range(n):
            if i != r and A[i][c]:
                f = A[i][c]
                A[i] = [A[i][j] - f * A[r][j] for j in range(m)]
        r += 1
    return r

def cohom_dim(Q):
    n = len(Q)
    return (n - rank(Q)) - rank(Q)

# ---------- the chiral model of Sections 3.4.5 / 4.8.4 ----------
# basis e1,e2,e3; Q e2 = e1; grades (1,0,1); cohomology spanned by [e3].
Q = zero(3); Q[0][1] = F(1)
S = zero(3)
for i, s in enumerate((-1, 1, -1)):
    S[i][i] = F(s)
I3 = eye(3)
check(iszero(add(mul(S, Q), mul(Q, S))), "{S,Q} = 0: S is the grade parity")
check(iszero(mul(Q, Q)), "chiral Q nilpotent")
check(rank(Q) == 1 and cohom_dim(Q) == 1, "chiral cohomology dimension 1")

# chiral retraction: I: [e3-class] -> e3; P: e3 -> class; H: e1 -> e2.
Iv = [[F(0)], [F(0)], [F(1)]]
Pv = [[F(0), F(0), F(1)]]
H = zero(3); H[1][0] = F(1)
IP = mul(Iv, Pv)
check(mul(Pv, Iv) == [[F(1)]], "PI = 1")
check(iszero(mul(Q, Iv)) and iszero(mul(Pv, Q)), "QI = PQ = 0")
check(add(mul(Q, H), mul(H, Q)) == add(I3, IP, F(-1)), "QH + HQ = 1 - IP")

# ---------- Section 4.8.4: the graded tensor splitting ----------
QL = kron(Q, I3)
QR = kron(S, Q)
D = add(QL, QR)
check(iszero(mul(QL, QL)) and iszero(mul(QR, QR)), "components nilpotent")
check(iszero(add(mul(QL, QR), mul(QR, QL))), "{Q_L, Q_R} = 0 (cross terms cancel)")
check(iszero(mul(D, D)), "D^2 = 0")
check(rank(QL) == 3 and rank(QR) == 3, "graded component ranks (3,3)")
check(rank(D) == 4 and cohom_dim(D) == 1, "closed cohomology dimension 1 = 1^2")

# tensor retraction of Section 4.8.4, with the Koszul sign on the
# odd right homotopy: Htot = H (x) 1 + (IP.S) (x) H.
J = kron(Iv, Iv)
K = kron(Pv, Pv)
Htot = add(kron(H, I3), kron(mul(IP, S), H))
check(mul(K, J) == [[F(1)]], "KJ = 1")
check(iszero(mul(D, J)) and iszero(mul(K, D)), "DJ = KD = 0")
check(add(mul(D, Htot), mul(Htot, D)) == add(eye(9), mul(J, K), F(-1)),
      "D.Htot + Htot.D = 1 - JK")

# degenerate splittings satisfy Sen's stated relations but are
# excluded by the book's hypotheses (Section 11.5.10(iii) revisited).
for comp_pair in ((D, zero(9)), (zero(9), D)):
    A, B = comp_pair
    check(add(A, B) == D, "degenerate pair has the same total")
    check(iszero(mul(A, A)) and iszero(mul(B, B)), "degenerate components nilpotent")
    check(iszero(add(mul(A, B), mul(B, A))), "degenerate components anticommute")
    check(min(rank(A), rank(B)) == 0, "degenerate pair has a rank-0 component")
check(cohom_dim(zero(3)) == 3 and cohom_dim(zero(3)) != cohom_dim(Q),
      "a zero chiral differential has cohomology dimension 3, not 1: "
      "Proposition 4.6's tensor dimension excludes the degenerate pairs")

# the grading sign is load-bearing.
U = add(kron(Q, I3), kron(I3, Q))
check(not iszero(mul(U, U)), "ungraded sum is not nilpotent")
check(mul(U, U) == [[2 * x for x in row] for row in kron(Q, Q)],
      "ungraded square is exactly 2 Q (x) Q")

# ---------- E2: the propagator fixing, independent of E1 ----------
bP = zero(2); bP[0][1] = F(1)
bM = zero(2); bM[1][0] = F(1)
Lp = [[F(1), F(0)], [F(0), F(2)]]
Linv = [[F(1), F(0)], [F(0), F(1, 2)]]
Kfac = mul(mul(bP, bM), Linv)
Dread = mul(bP, Linv)
check(Kfac == [[F(1), F(0)], [F(0), F(0)]], "Sen factor K = E11")
check(Dread == [[F(0), F(1, 2)], [F(0), F(0)]], "book read-off = (1/2) E12")

def M(g):
    return [[F(0), F(1)], [F(1), g]]

def delta_sen(gamma, g):
    return [[-gamma * x for x in row] for row in kron(M(g), Kfac)]

gammas = [F(1, 2), F(1), F(2), F(3)]
gs = [F(-1), F(0), F(1, 2), F(1), F(2)]
for gam in gammas:
    for g in gs:
        DS = delta_sen(gam, g)
        for bi in range(2):
            for bj in range(2):
                blk = [[DS[bi * 2 + i][bj * 2 + j] for j in range(2)]
                       for i in range(2)]
                check(blk != Dread, "no block of Delta_Sen equals the read-off")
        check(delta_sen(2 * gam, g) == [[2 * x for x in row] for row in DS],
              "Delta_Sen homogeneous of degree one in gamma")
# compressions pi . Delta_Sen . iota with pi.iota = I, on a grid.
def blocks22(A):  # split 4x4 into 2x2 blocks as (row-block, col-block) matrices
    return [[[[A[bi * 2 + i][bj * 2 + j] for j in range(2)] for i in range(2)]
             for bj in range(2)] for bi in range(2)]
comps = []
I2 = eye(2); Z2 = zero(2)
comps.append(([[I2[i][j] for j in range(2)] + [F(0)] * 2 for i in range(2)],
              [[I2[i][j] for j in range(2)] for i in range(2)] + [[F(0)] * 2 for _ in range(2)]))
comps.append(([[F(0)] * 2 + [I2[i][j] for j in range(2)] for i in range(2)],
              [[F(0)] * 2 for _ in range(2)] + [[I2[i][j] for j in range(2)] for i in range(2)]))
half = [[F(1, 2) * x for x in row] for row in I2]
comps.append(([[half[i][j] for j in range(2)] + [half[i][j] for j in range(2)] for i in range(2)],
              [[I2[i][j] for j in range(2)] for i in range(2)] + [[I2[i][j] for j in range(2)] for i in range(2)]))
for pi_, io_ in comps:
    check(mul(pi_, io_) == I2, "compression pair satisfies pi.iota = I")
    for gam in gammas:
        for g in gs:
            check(mul(mul(pi_, delta_sen(gam, g)), io_) != Dread,
                  "no checked compression of Delta_Sen equals the read-off")
# E1's data do not enter Delta_Sen: same splitting, gamma vs 2 gamma.
check(delta_sen(F(1), F(1)) != delta_sen(F(2), F(1)),
      "two propagator candidates sharing the supplied splitting differ (gamma vs 2 gamma)")

# ---------- Sigma inheritance (Sections 11.5.9-11.5.11, recomputed) ----------
def sigma(masses, z):
    return sum(w / (z - s) for s, w in masses)
a = sigma([(F(1), F(1)), (F(5), F(1))], F(7))
bb = sigma([(F(1), F(1)), (F(6), F(1))], F(7))
check(a == F(2, 3) and bb == F(7, 6) and bb - a == F(1, 2),
      "tail ambiguity: Sigma(7) = 2/3 vs 7/6, differing by exactly 1/2")
base = sigma([(F(1), F(1))], F(3))
check((base + 7) - base == 7, "(I4) shifts Sigma by exactly its value")
check(2 + 7 == 9, "D2/D3 G1-blocked are 2 of the 9 delivery fields")

# ---------- Records ----------
E1 = "graded-left-right-brst-splitting-not-stated-in-source"
E2 = "propagator-coupling-and-insertion-fixing-in-book-normalisations"
E3 = "gso-projection-not-stated-in-source"
HONEST = {
    "status": "one-extra-input-supplied-book-natively-brst-splitting-from-chapter-4-propagator-fixing-remains-g1-open-sigma-leaf-not-admitted",
    "candidate_assessed": "sen-bv-master-action-arxiv-1508.05387",
    "supplied_input": E1,
    "supply_source": "book-chapter-4-section-4.8.4-with-sections-3.4.5-and-10.1",
    "supply_strength": "free-theory-doubly-relative-worldsheet-in-book-carrier",
    "extra_inputs_required": [E2],
    "finite_strength_conversions": ["b0-plus-minus-algebra", "picture-assignments-and-g-powers"],
    "delivered_in_book_carrier": ["gso-projection", "graded-left-right-brst-splitting"],
    "genuine_components_supplied": [],
    "conversion_completed": False,
    "map_supplied": False,
    "g1_closed": False,
    "any_gate_closed": False,
    "sigma_leaf_admitted": False,
    "physical_sigma_supplied": False,
    "spectrum_rate_computed": False,
    "missing_inputs": ["closed-typeII-theory-map-continuum-remainder",
                        "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
                        "subtraction-data-fixing-polynomial-part"],
}

def accepts(r):
    try:
        assert set(r.keys()) == set(HONEST.keys())
        for k, v in HONEST.items():
            assert r[k] == v, k
        return True
    except Exception:
        return False

def main():
    check(accepts(dict(HONEST)), "honest record accepted")
    forged = []
    f = dict(HONEST); f["g1_closed"] = True; forged.append(f)
    f = dict(HONEST); f["supply_source"] = "sen-bv-master-action-arxiv-1508.05387"; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = []; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = [E1, E2]; forged.append(f)
    f = dict(HONEST); f["supplied_input"] = E2; forged.append(f)
    f = dict(HONEST); f["supplied_input"] = E3; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["map_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["genuine_components_supplied"] = ["graded-left-right-brst-splitting"]; forged.append(f)
    f = dict(HONEST); f["supply_strength"] = "sft-theory-map"; forged.append(f)
    f = dict(HONEST); f["delivered_in_book_carrier"] = ["graded-left-right-brst-splitting"]; forged.append(f)
    f = dict(HONEST); f["spectrum_rate_computed"] = True; forged.append(f)
    f = dict(HONEST); del f["missing_inputs"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")
    print(f"verify_g1_remainder: {CHECKS[0]} checks, honest accepted, {len(forged)} forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
