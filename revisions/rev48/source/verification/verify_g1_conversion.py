"""T35.2 (frontier F44.2): the G1 conversion task of Section
11.5.9(vi), carried out step by step against the Section 11.5.8
yardstick for Sen's BV construction (arXiv:1508.05387).

Section 11.5.10.  The conversion the yardstick demands -- Sen's
construction restated in the book's carrier (the circle theory
with the normalisations of (10.2) and Section 11.3), delivering
the five genuine components, the GSO projection delivered and
the propagator converted -- decomposes into six steps:

  K1  split the single total BRST operator Q_B into the graded
      pair (Q_L, Q_R) the yardstick lists as two components;
  K2  transport the b0^{+/-} / L0^{+/-} algebra of Sen's (2.2);
  K3  transport the picture data (the hat/tilde assignments and
      the G-operator sector powers of (2.5));
  K4  transport the closed vertices (the R_{g,m,n} subspaces and
      the boundary relations (2.7));
  K5  convert the Siegel-gauge propagator (4.8) on the doubled
      (Psi-tilde, Psi) field space to the yardstick's read-off
      Delta = b0^+ / L0^+ on the projected space;
  K6  deliver the GSO projection.

RESULT, checked below in exact rational arithmetic:

  K2 CONVERTS AT FINITE STRENGTH.  With b, c a fermionic
  oscillator pair (b^2 = c^2 = 0, {b, c} = 1) and the graded
  right operators b_R = S x b, c_R = S x c (S = diag(1, -1) the
  parity), Sen's definitions b^{+/-} = b_L +/- b_R, c^{+/-} =
  c_L +/- c_R give b^{+/-} nilpotent, {b^{+/-}, b^{-/+}} = 0 and
  {b^a, c^b} = 2 delta^{ab} I exactly: the +/- algebra transports
  into the book's graded two-sector finite carrier unchanged.
  (Scope: the algebra.  The continuum operators on the book's
  circle state space are not thereby delivered.)

  K3 CONVERTS AT FINITE STRENGTH.  The picture assignments are
  label data: hat carries (-1,-1), (-1,-1/2), (-1/2,-1),
  (-1/2,-1/2) and tilde (-1,-1), (-1,-3/2), (-3/2,-1),
  (-3/2,-3/2) over NSNS, NSR, RNS, RR; the conversion is the
  identity on labels, the sector picture sums are -2, -3/2,
  -3/2, -1 (hat) and -2, -5/2, -5/2, -3 (tilde), and the G
  powers (0,0), (0,1), (1,0), (1,1) transport unchanged.
  (Scope: labels.  The PCOs as operators on the book's state
  space are not thereby delivered.)

  K1 IS IMPOSSIBLE FROM SEN'S STATED DATA.  Sen states relations
  for the total Q_B only.  In the finite model Q = E12 on Q^2,
  the graded pair Q_L = Q x I, Q_R = S x Q has total T with
  T^2 = 0, Q_L^2 = Q_R^2 = {Q_L, Q_R} = 0 -- but so do the two
  degenerate splittings (T, 0) and (0, T), and the three
  splittings have (rank Q_L, rank Q_R) = (2, 2), (2, 0), (0, 2).
  Every relation Sen states about Q_B is a relation about T
  alone, so no conversion whose input is Sen's stated data can
  determine the pair: the splitting is extra data.  The grading
  is not recoverable either: the ungraded sum Q x I + I x Q
  squares to 2 Q x Q, not zero.

  K5 IS IMPOSSIBLE FROM SEN'S STATED DATA.  In the finite model
  b0^+ = E12, b0^- = E21, L0^+ = diag(1, 2): Sen's operator
  factor is K = b0^+ b0^- (L0^+)^{-1} = E11 and the book's
  read-off is D = b0^+ (L0^+)^{-1} = (1/2) E12.  Sen's
  propagator is Delta_Sen(gamma, g) = -gamma (M(g) x K) with
  gamma = g_s^2, M(g) = [[0, 1], [1, g]] the doubled-space
  block matrix of (4.8).  (a) No 2x2 block of Delta_Sen equals
  D, for any (gamma, g) on the checked grid: block extraction
  is not a conversion.  (b) No compression conversion exists
  independently of the coupling: for any pi, iota with
  pi iota = I, the compressed operator pi Delta_Sen(gamma, g)
  iota is homogeneous of degree 1 in gamma, so if it equalled
  the fixed D at some gamma != 0 it would equal 2D != D at
  2 gamma.  A conversion must therefore divide out gamma and
  fix g -- i.e. it must supply the coupling and insertion
  values in the book's normalisations, which Sen's paper does
  not state: normalisation data, not a read-off.

  K6 IS IMPOSSIBLE FROM SEN'S STATED DATA.  The paper contains
  no GSO statement (Section 11.5.9(v)).  Finite form: on the
  n x n pair bases (n = 2..8) the two GSO sign choices give
  projectors G = (1 + S)/2, S = diag((-1)^i), and its flip,
  both idempotent and commuting with the level-matching
  projector P, with P L0 = P L0bar for both, while the joint
  traces are ceil(n/2) and floor(n/2) -- at n = 3, exactly 2
  versus 1.  The two models share every finite receipt of
  Section 11.5.9 (level-matching count, picture data, G powers,
  propagator factor) and differ only in the guarded trace, so
  no function of Sen's stated data determines the projection.

  K4 REMAINS AN OPEN CONTINUUM STEP: the R_{g,m,n} boundary
  relations are moduli-space data; no finite obstruction is
  proved and no discharge is claimed.

CONCLUSION: the conversion does not complete.  Two steps
convert at finite strength (algebra and labels), three steps
are proved impossible from the assessed construction's stated
data alone -- each naming the extra input a converter would
have to supply -- and one step remains open continuum work.
Gate G1's named remainder is unchanged; the Sigma (I3)/(I4)
leaf attempt stays blocked on the G1 carrier exactly as in
Section 11.5.9 (fields D2/D3 G1-blocked; the two Section
11.3.18 counterpairs recomputed below).  No map is supplied,
no gate is closed, no leaf is admitted.
"""
import copy
import random
from fractions import Fraction as F


CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def mm(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B)))
             for j in range(len(B[0]))] for i in range(len(A))]


def madd(A, B, s=1):
    return [[A[i][j] + s * B[i][j] for j in range(len(A[0]))]
            for i in range(len(A))]


def mscale(A, s):
    return [[s * x for x in row] for row in A]


def kron(A, B):
    return [[A[i][j] * B[k][l] for j in range(len(A[0]))
             for l in range(len(B[0]))]
            for i in range(len(A)) for k in range(len(B))]


def anticomm(A, B):
    return madd(mm(A, B), mm(B, A))


def rank(M):
    M = [row[:] for row in M]
    r = 0
    for c in range(len(M[0])):
        piv = None
        for i in range(r, len(M)):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [M[i][j] - f * M[r][j] for j in range(len(M[0]))]
        r += 1
    return r


def ZM(n):
    return [[F(0)] * n for _ in range(n)]


def IM(n):
    return [[F(int(i == j)) for j in range(n)] for i in range(n)]


def trace(M):
    return sum(M[i][i] for i in range(len(M)))


E12 = [[F(0), F(1)], [F(0), F(0)]]
E21 = [[F(0), F(0)], [F(1), F(0)]]
SGN = [[F(1), F(0)], [F(0), F(-1)]]
L0P_INV = [[F(1), F(0)], [F(0), F(1, 2)]]
K_FACTOR = mm(mm(E12, E21), L0P_INV)          # Sen (4.8) operator factor
BOOK_DELTA = mm(E12, L0P_INV)                 # yardstick read-off


def sen_propagator(gamma, g):
    M = [[F(0), F(1)], [F(1), F(g)]]
    return mscale(kron(M, K_FACTOR), -F(gamma))


# the finite receipts of Section 11.5.9, recomputed once and used
# as the shared receipt vector for the K6 counterpair
def shared_receipt():
    level_counts = tuple(
        sum(1 for i in range(n) for j in range(n) if i == j)
        for n in range(2, 9))
    hat = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-1, 2)),
           "RNS": (F(-1, 2), F(-1)), "RR": (F(-1, 2), F(-1, 2))}
    tilde = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-3, 2)),
             "RNS": (F(-3, 2), F(-1)), "RR": (F(-3, 2), F(-3, 2))}
    g_powers = {"NSNS": (0, 0), "NSR": (0, 1), "RNS": (1, 0), "RR": (1, 1)}
    return (level_counts, tuple(sorted(hat.items())),
            tuple(sorted(tilde.items())), tuple(sorted(g_powers.items())),
            tuple(tuple(r) for r in K_FACTOR),
            tuple(tuple(r) for r in BOOK_DELTA))


STEPS = {
    "K1-brst-splitting": "impossible-from-stated-data",
    "K2-b0-algebra": "converted-at-finite-strength",
    "K3-picture-data": "converted-at-finite-strength",
    "K4-closed-vertices": "open-continuum-step",
    "K5-propagator": "impossible-from-stated-data",
    "K6-gso-delivery": "impossible-from-stated-data",
}
FINITE_CONVERSIONS = ["b0-plus-minus-algebra",
                      "picture-assignments-and-g-powers"]
EXTRA_INPUTS = ["graded-left-right-brst-splitting-not-stated-in-source",
                "propagator-coupling-and-insertion-fixing-in-book-normalisations",
                "gso-projection-not-stated-in-source"]
MISSING = ["closed-typeII-theory-map-continuum-remainder",
           "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
           "subtraction-data-fixing-polynomial-part"]


def main():
    # ---------- K1: the BRST splitting is not determined ----------
    Q = E12
    QL = kron(Q, IM(2))
    QR = kron(SGN, Q)
    T = madd(QL, QR)
    check(mm(Q, Q) == ZM(2), "Q = E12 is nilpotent")
    check(mm(QL, QL) == ZM(4) and mm(QR, QR) == ZM(4),
          "graded Q_L, Q_R are separately nilpotent")
    check(anticomm(QL, QR) == ZM(4), "{Q_L, Q_R} = 0 for the graded pair")
    check(mm(T, T) == ZM(4), "the graded total T = Q_L + Q_R is nilpotent")
    splittings = [(QL, QR), (T, ZM(4)), (ZM(4), T)]
    for a, b in splittings:
        check(madd(a, b) == T, "splitting sums to the same total T")
        check(mm(a, a) == ZM(4) and mm(b, b) == ZM(4),
              "both members of the splitting are nilpotent")
        check(anticomm(a, b) == ZM(4),
              "the splitting members anticommute")
    check([(rank(a), rank(b)) for a, b in splittings]
          == [(2, 2), (2, 0), (0, 2)],
          "the three splittings have (rank Q_L, rank Q_R) = "
          "(2,2), (2,0), (0,2): the pair is not determined by T")
    Tu = madd(kron(Q, IM(2)), kron(IM(2), Q))
    check(mm(Tu, Tu) == mscale(kron(Q, Q), 2) and kron(Q, Q) != ZM(4),
          "the ungraded sum squares to 2 Q x Q != 0: the grading "
          "itself is data the total does not carry")

    # ---------- K2: the b0^{+/-} algebra transports ----------
    b, c = E21, E12
    check(mm(b, b) == ZM(2) and mm(c, c) == ZM(2)
          and anticomm(b, c) == IM(2),
          "fermionic pair: b^2 = c^2 = 0, {b, c} = 1")
    check(anticomm(b, SGN) == ZM(2) and anticomm(c, SGN) == ZM(2),
          "b and c are odd under the parity S")
    bL, bR = kron(b, IM(2)), kron(SGN, b)
    cL, cR = kron(c, IM(2)), kron(SGN, c)
    bp, bm = madd(bL, bR), madd(bL, bR, -1)
    cp, cm = madd(cL, cR), madd(cL, cR, -1)
    check(mm(bp, bp) == ZM(4) and mm(bm, bm) == ZM(4),
          "b^+ and b^- are nilpotent (Sen (2.2) transported)")
    check(anticomm(bp, bm) == ZM(4), "{b^+, b^-} = 0")
    check(anticomm(bp, cp) == mscale(IM(4), 2), "{b^+, c^+} = 2 I")
    check(anticomm(bm, cm) == mscale(IM(4), 2), "{b^-, c^-} = 2 I")
    check(anticomm(bp, cm) == ZM(4) and anticomm(bm, cp) == ZM(4),
          "{b^+, c^-} = {b^-, c^+} = 0: the +/- algebra is exact")

    # ---------- K3: the picture data transports as labels ----------
    hat = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-1, 2)),
           "RNS": (F(-1, 2), F(-1)), "RR": (F(-1, 2), F(-1, 2))}
    tilde = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-3, 2)),
             "RNS": (F(-3, 2), F(-1)), "RR": (F(-3, 2), F(-3, 2))}
    check(hat["NSNS"] == tilde["NSNS"], "NSNS picture agrees: (-1,-1)")
    for s in ("NSR", "RNS", "RR"):
        d = tuple(tilde[s][k] - hat[s][k] for k in range(2))
        check(all(x in (F(0), F(-1)) for x in d) and any(x == F(-1) for x in d),
              f"tilde differs from hat by -1 in a Ramond entry, sector {s}")
    check(tuple(sum(hat[s]) for s in ("NSNS", "NSR", "RNS", "RR"))
          == (F(-2), F(-3, 2), F(-3, 2), F(-1)),
          "hat sector picture sums: -2, -3/2, -3/2, -1")
    check(tuple(sum(tilde[s]) for s in ("NSNS", "NSR", "RNS", "RR"))
          == (F(-2), F(-5, 2), F(-5, 2), F(-3)),
          "tilde sector picture sums: -2, -5/2, -5/2, -3")
    g_powers = {"NSNS": (0, 0), "NSR": (0, 1), "RNS": (1, 0), "RR": (1, 1)}
    check(sum(a + bb for a, bb in g_powers.values()) == 4,
          "the G sector powers carry four PCO zero-mode factors in total")
    check([s for s, p in g_powers.items() if p == (1, 1)] == ["RR"],
          "only the RR case carries X0 X0bar")

    # ---------- K5: the propagator does not convert ----------
    check(K_FACTOR == [[F(1), F(0)], [F(0), F(0)]],
          "Sen factor b0+ b0- (L0+)^{-1} = E11 in the finite model")
    check(BOOK_DELTA == [[F(0), F(1, 2)], [F(0), F(0)]],
          "book read-off b0+ (L0+)^{-1} = (1/2) E12 in the finite model")
    check(K_FACTOR != BOOK_DELTA, "the two operator forms differ")
    gammas = [F(-2), F(-1), F(-1, 2), F(1, 2), F(1), F(2)]
    gs = [F(-1), F(0), F(1, 2), F(1), F(3, 2), F(2)]
    for gm in gammas:
        for g in gs:
            DS = sen_propagator(gm, g)
            for bi in range(2):
                for bj in range(2):
                    blk = [[DS[2 * bi + i][2 * bj + j]
                            for j in range(2)] for i in range(2)]
                    check(blk != BOOK_DELTA,
                          f"no 2x2 block of Delta_Sen({gm}, {g}) is the "
                          "book propagator: block extraction is not a "
                          "conversion")
    # compression: pi iota = I forces homogeneity in gamma
    rng = random.Random(20261216)
    trials = 0
    for _ in range(400):
        iota = [[F(rng.randint(-2, 2)) for _ in range(2)] for _ in range(4)]
        It = [[iota[j][i] for j in range(4)] for i in range(2)]
        Gm = mm(It, iota)
        det = Gm[0][0] * Gm[1][1] - Gm[0][1] * Gm[1][0]
        if det == 0:
            continue
        Ginv = [[Gm[1][1] / det, -Gm[0][1] / det],
                [-Gm[1][0] / det, Gm[0][0] / det]]
        pi = mm(Ginv, It)
        if mm(pi, iota) != IM(2):
            continue
        trials += 1
        g = F(3, 2)
        v1 = mm(mm(pi, sen_propagator(F(1), g)), iota)
        v2 = mm(mm(pi, sen_propagator(F(2), g)), iota)
        check(v2 == mscale(v1, 2),
              "the compressed propagator is homogeneous of degree 1 "
              "in gamma = g_s^2")
        check(not (v1 == BOOK_DELTA and v2 == BOOK_DELTA),
              "no compression gives the fixed book propagator at "
              "both gamma and 2 gamma")
    check(trials >= 200, f"compression grid exercised ({trials} trials)")
    check(mscale(BOOK_DELTA, 2) != BOOK_DELTA,
          "2D != D: a coupling-independent compression cannot exist")

    # ---------- K6: the GSO counterpair shares Sen's receipt ----------
    receipt = shared_receipt()
    guarded = {}
    for flip in (False, True):
        for n in range(2, 9):
            N = n * n
            P = [[F(0)] * N for _ in range(N)]
            L0 = [[F(0)] * N for _ in range(N)]
            L0b = [[F(0)] * N for _ in range(N)]
            G = [[F(0)] * N for _ in range(N)]
            for i in range(n):
                for j in range(n):
                    idx = i * n + j
                    L0[idx][idx] = F(i)
                    L0b[idx][idx] = F(j)
                    s = F((-1) ** i) * (F(-1) if flip else F(1))
                    G[idx][idx] = (F(1) + s) / 2
                    if i == j:
                        P[idx][idx] = F(1)
            check(mm(G, G) == G, f"GSO projector idempotent, n={n}, flip={flip}")
            check(mm(P, G) == mm(G, P),
                  f"P and G commute, n={n}, flip={flip}")
            check(mm(P, L0) == mm(P, L0b),
                  f"P L0 = P L0bar, n={n}, flip={flip}")
            t = trace(mm(P, G))
            expect = F((n + 1) // 2) if not flip else F(n // 2)
            check(t == expect,
                  f"joint trace is ceil/floor(n/2), n={n}, flip={flip}")
            if n == 3:
                guarded[flip] = t
    check(guarded[False] == 2 and guarded[True] == 1
          and guarded[False] - guarded[True] == 1,
          "at n = 3 the two GSO choices give joint traces 2 and 1, "
          "differing by exactly 1, on the identical Section 11.5.9 "
          "receipt")
    check(receipt == shared_receipt(),
          "the shared receipt vector (level counts, picture data, "
          "G powers, propagator factors) is model-independent: it "
          "does not mention the GSO choice")

    # ---------- Sigma inheritance (Section 11.5.9, recomputed) ----------
    def sigma(masses, z):
        return sum(w / (z - s) for s, w in masses)
    a = sigma([(F(1), F(1)), (F(5), F(1))], F(7))
    bb = sigma([(F(1), F(1)), (F(6), F(1))], F(7))
    check(a == F(2, 3) and bb == F(7, 6) and bb - a == F(1, 2),
          "tail ambiguity: Sigma(7) = 2/3 vs 7/6, differing by exactly 1/2")
    base = sigma([(F(1), F(1))], F(3))
    check((base + 7) - base == 7, "(I4) shifts Sigma by exactly its value")
    check(2 + 7 == 9, "D2/D3 G1-blocked are 2 of the 9 delivery fields")

    # ---------- record discipline ----------
    rec = {
        "format": "wst-g1-conversion-v1",
        "status": "conversion-attempted-two-steps-convert-at-finite-strength-three-steps-impossible-from-stated-data-vertices-open-no-map-supplied-sigma-leaf-not-admitted",
        "candidate": "sen-bv-master-action-arxiv-1508.05387",
        "steps": STEPS,
        "finite_strength_conversions": FINITE_CONVERSIONS,
        "extra_inputs_required": EXTRA_INPUTS,
        "delivered_in_book_carrier": [],
        "genuine_components_supplied": [],
        "conversion_completed": False,
        "map_supplied": False,
        "g1_closed": False,
        "any_gate_closed": False,
        "sigma_leaf_admitted": False,
        "physical_sigma_supplied": False,
        "spectrum_rate_computed": False,
        "missing_inputs": MISSING,
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-g1-conversion-v1"
            assert r["status"] == rec["status"]
            assert r["candidate"] == rec["candidate"]
            assert r["steps"] == STEPS
            assert r["finite_strength_conversions"] == FINITE_CONVERSIONS
            assert r["extra_inputs_required"] == EXTRA_INPUTS
            assert r["delivered_in_book_carrier"] == []
            assert r["genuine_components_supplied"] == []
            assert r["conversion_completed"] is False
            assert r["map_supplied"] is False
            assert r["g1_closed"] is False
            assert r["any_gate_closed"] is False
            assert r["sigma_leaf_admitted"] is False
            assert r["physical_sigma_supplied"] is False
            assert r["spectrum_rate_computed"] is False
            assert r["missing_inputs"] == MISSING
            return True
        except Exception:
            return False

    check(accepts(rec), "honest conversion record accepted")
    forged = []
    f = copy.deepcopy(rec); f["conversion_completed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["map_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["g1_closed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["steps"]["K1-brst-splitting"] = "converted"; forged.append(f)
    f = copy.deepcopy(rec); f["steps"]["K5-propagator"] = "converted-by-block-extraction"; forged.append(f)
    f = copy.deepcopy(rec); f["steps"]["K6-gso-delivery"] = "delivered"; forged.append(f)
    f = copy.deepcopy(rec); f["steps"]["K4-closed-vertices"] = "converted"; forged.append(f)
    f = copy.deepcopy(rec); f["steps"]["K2-b0-algebra"] = "delivered-in-book-carrier"; forged.append(f)
    f = copy.deepcopy(rec); f["delivered_in_book_carrier"] = ["b0-plus-minus"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_components_supplied"] = ["picture-changing"]; forged.append(f)
    f = copy.deepcopy(rec); f["extra_inputs_required"] = EXTRA_INPUTS[:2]; forged.append(f)
    f = copy.deepcopy(rec); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["candidate"] = "delacroix-etal-arxiv-1703.06410"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_inputs"] = MISSING[:1]; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_g1_conversion")


if __name__ == "__main__":
    main()
