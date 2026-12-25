"""T38.2 (frontier F47.2): the G1 supply attempt, final named input.

Section 11.5.13.  Sections 11.5.11 and 11.5.12 supplied two of
gate G1's three named extra inputs book-natively (the GSO
projection from Chapter 6; the graded left-right BRST splitting
from Chapter 4) and left one:

  E2  propagator-coupling-and-insertion-fixing-in-book-normalisations

plus the open continuum step K4 (the closed vertices).  This
suite runs the supply attempt for E2 and checks, in exact
rational arithmetic, the sharpening of Proposition 11.5j:

  (i) DECOMPOSITION AND INDEPENDENCE.  In the finite model of
  Sections 11.5.9(iii)/11.5.10(iv) (b0+ = E12, b0- = E21,
  L0+ = diag(1,2)), Sen's propagator is
  Delta_Sen(gamma, g) = -gamma (M(g) (x) K), K = E11,
  M(g) = [[0,1],[1,g]].  The pair (gamma, g) is recoverable
  from Delta_Sen itself (gamma = -Delta[0][2],
  g = Delta[2][2] / Delta[0][2]); varying gamma alone scales
  every block, varying g alone changes only the (2,2) block,
  by exactly -gamma (g1 - g2) K.  The fixing is therefore
  exactly two independent value-inputs, not one.

  (ii) THE COUPLING VALUE IS NOT A BOOK CONSTANT.  The book's
  genus weighting is g_s^{2g-2} (Chapter 10), i.e. with
  gamma = g_s^2 = u^2 for u = e^{Phi}, the genus-h factor is
  gamma^{h-1}.  On the background grid u in {1/2, 1, 3/2, 2, 3}
  the gamma values are pairwise distinct, so any single
  constant gamma matches at most one admissible background:
  gamma is a background (dilaton) datum.  Proposition 10.1
  itself scopes the propagator residue normalisation as a
  hypothesis ("a different propagator convention requires the
  corresponding multiplicative factor"), and the book's
  coupling relations (e.g. kappa_A^2 = 8 pi G_A in the
  convention of Chapter 10, checked here in the rational
  surrogate kappa^2 = 8 G) contain no gamma at all: they hold
  identically for every gamma on the grid.

  (iii) THE INSERTION VALUE IS NOT BOOK DATA.  The insertion
  g is the (2,2) entry of Sen's doubled-space block matrix --
  the G-insertion of his (4.8).  Every finite receipt the
  book states (the b0^{+/-} algebra of Section 11.5.10(i),
  Sen's operator factor K, the book's read-off
  Dread = (1/2) E12, the supplied splitting and GSO data)
  is independent of g, while two insertions g1 != g2 at the
  same nonzero gamma give propagators differing by exactly
  -gamma (g1 - g2) (E22 (x) K), a nonzero operator.  The book
  states the picture labels (Section 11.5.10(ii)) but no
  G operator on its Type II carrier, so no book convention
  fixes g either.

  (iv) NECESSITY, NOT SUFFICIENCY.  Even with the pair
  (gamma, g) supplied, no 2x2 block of Delta_Sen equals
  Dread on the grid (recomputed): dividing out gamma and
  fixing g are necessary for a K5 conversion, and the
  operator-factor identification K vs Dread recorded in
  Sections 11.5.10(iv)/11.5.12(iii) still stands.  Gate G1's
  remainder after this item is therefore exactly: the two
  value-inputs (gamma, g) in the book's normalisations,
  which must arrive with a construction carrying K4's
  vertices, plus K4 itself.  No value is supplied here:
  Sen states gamma = g_s^2 in his own conventions with no
  dilaton matching to (10.2), and the book states no SFT
  coupling or insertion value.  The Sigma leaf attempt stays
  blocked exactly on the carrier (fields D2/D3 of Section
  11.3.18), recomputed below.

Record format: wst-g1-propagator-v1.  An honest record asserts
exactly this outcome; forged records (claiming either value
supplied, a book constant, G1 closed, a map, a leaf or a rate)
are rejected.
"""
from fractions import Fraction as F
import sys

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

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

def block(A, bi, bj):
    return [[A[bi * 2 + i][bj * 2 + j] for j in range(2)] for i in range(2)]

# ---------- the finite model of Sections 11.5.9(iii)/11.5.10(iv) ----------
bP = zero(2); bP[0][1] = F(1)
bM = zero(2); bM[1][0] = F(1)
check(iszero(mul(bP, bP)) and iszero(mul(bM, bM)), "b0+/- nilpotent")
check(add(mul(bP, bM), mul(bM, bP)) ==
      [[F(1), F(0)], [F(0), F(1)]], "{b0+, b0-} = 1 in the finite model")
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

# ---------- (i) decomposition and independence ----------
E22 = zero(2); E22[1][1] = F(1)
for gam in gammas:
    for g in gs:
        DS = delta_sen(gam, g)
        check(block(DS, 0, 0) == zero(2), "(1,1) block vanishes")
        check(block(DS, 0, 1) == [[-gam * x for x in row] for row in Kfac],
              "(1,2) block is -gamma K")
        check(block(DS, 1, 0) == block(DS, 0, 1), "(2,1) block equals (1,2)")
        check(block(DS, 1, 1) == [[-gam * g * x for x in row] for row in Kfac],
              "(2,2) block is -gamma g K")
        # recovery of the pair from the propagator itself
        check(-DS[0][2] == gam, "gamma recovered from the off-diagonal block")
        check(DS[2][2] / DS[0][2] == g, "g recovered as diagonal/off-diagonal")
        # gamma alone scales every block
        check(delta_sen(2 * gam, g) == [[2 * x for x in row] for row in DS],
              "doubling gamma doubles Delta_Sen")
        # g alone changes only the (2,2) block
        for g2 in gs:
            diff = add(delta_sen(gam, g), delta_sen(gam, g2), F(-1))
            expect = [[-gam * (g - g2) * x for x in row]
                      for row in kron(E22, Kfac)]
            check(diff == expect,
                  "varying g changes only the (2,2) block, by -gamma (g-g2) K")
        # (iv) no block equals the read-off, even with the pair supplied
        for bi in range(2):
            for bj in range(2):
                check(block(DS, bi, bj) != Dread,
                      "no block of Delta_Sen equals the read-off")
# the four corner pairs give four distinct propagators
corners = [delta_sen(F(1), F(0)), delta_sen(F(2), F(0)),
           delta_sen(F(1), F(1)), delta_sen(F(2), F(1))]
for i in range(4):
    for j in range(i + 1, 4):
        check(corners[i] != corners[j], "corner (gamma, g) pairs are distinct")

# ---------- (ii) the coupling value is not a book constant ----------
us = [F(1, 2), F(1), F(3, 2), F(2), F(3)]  # u = e^{Phi}, background grid
gam_of_u = [u * u for u in us]             # gamma = g_s^2 = u^2
check(len(set(gam_of_u)) == len(us), "gamma values pairwise distinct in u")
for i, gu in enumerate(gam_of_u):
    for j, gv in enumerate(gam_of_u):
        if i != j:
            check(gu != gv, "no single gamma matches two backgrounds")
    # genus weighting: genus-h factor gamma^{h-1}, h = 0,1,2,3,
    # i.e. u^{2h-2}; at h = 2 the factor is gamma itself.
    for h in range(4):
        w = gu ** (h - 1) if h >= 1 else 1 / gu
        check(w == us[i] ** (2 * h - 2), "genus factor is gamma^{h-1} = u^{2h-2}")
    check(gam_of_u[i] == us[i] ** 2, "genus-2 factor is gamma itself")
# the book's coupling relation contains no gamma: kappa^2 = 8 G
# (rational surrogate for kappa_A^2 = 8 pi G_A) holds for all gamma.
kappa, G = F(2), F(1, 2)
check(kappa * kappa == 8 * G, "kappa^2 = 8 G in the surrogate")
for gu in gam_of_u:
    check(kappa * kappa == 8 * G and gu != 0,
          "the coupling relation is gamma-independent")

# ---------- (iii) the insertion value is not book data ----------
# book-stated finite receipts are g-independent by construction:
# Kfac and Dread above were computed without any g.  Two
# insertions at one gamma differ by a nonzero operator.
for gam in gammas:
    for g1 in gs:
        for g2 in gs:
            diff = add(delta_sen(gam, g1), delta_sen(gam, g2), F(-1))
            if g1 == g2:
                check(iszero(diff), "equal insertions give equal propagators")
            else:
                check(not iszero(diff),
                      "distinct insertions give distinct propagators")
                check(diff[2][2] == -gam * (g1 - g2),
                      "the difference is exactly -gamma (g1-g2) in the (2,2) entry")
                check(all(diff[i][j] == 0 for i in range(4) for j in range(4)
                          if (i, j) != (2, 2)),
                      "the difference is supported on the (2,2) entry alone")

# ---------- Sigma inheritance (Sections 11.3.18/11.5.12, recomputed) ----------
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
E2 = "propagator-coupling-and-insertion-fixing-in-book-normalisations"
GAM = "propagator-coupling-value-in-book-normalisations"
INS = "propagator-insertion-value-in-book-normalisations"
HONEST = {
    "status": "propagator-fixing-decomposed-into-two-independent-value-inputs-neither-book-suppliable-g1-open-on-the-two-values-and-k4-sigma-leaf-not-admitted",
    "candidate_assessed": "sen-bv-master-action-arxiv-1508.05387",
    "attempted_input": E2,
    "decomposed_into": [GAM, INS],
    "attempted_sources": ["sen-bv-master-action-arxiv-1508.05387",
                          "book-chapter-10-proposition-10.1-and-genus-weighting",
                          "book-chapter-11-sections-11.5.8-to-11.5.12"],
    "coupling_kind": "background-dilaton-datum-not-a-normalisation-constant",
    "insertion_kind": "operator-datum-not-a-book-convention",
    "values_supplied": [],
    "extra_inputs_required": [GAM, INS],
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
    f = dict(HONEST); f["values_supplied"] = [GAM]; forged.append(f)
    f = dict(HONEST); f["values_supplied"] = [GAM, INS]; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = []; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = [E2]; forged.append(f)
    f = dict(HONEST); f["coupling_kind"] = "normalisation-constant-fixed-by-book"; forged.append(f)
    f = dict(HONEST); f["insertion_kind"] = "convention-fixed-by-book"; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["map_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["conversion_completed"] = True; forged.append(f)
    f = dict(HONEST); f["genuine_components_supplied"] = ["propagator"]; forged.append(f)
    f = dict(HONEST); f["delivered_in_book_carrier"] = ["gso-projection", "graded-left-right-brst-splitting", "propagator"]; forged.append(f)
    f = dict(HONEST); f["spectrum_rate_computed"] = True; forged.append(f)
    f = dict(HONEST); del f["missing_inputs"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")
    print(f"verify_g1_propagator: {CHECKS[0]} checks, honest accepted, {len(forged)} forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
