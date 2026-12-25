"""T32.2 (Rev 43): the theory-map yardstick for gate G1.

Section 11.5.8.  The scoping study's first step for gate G1: a
conventions-and-scope document listing exactly which closed Type II
SFT data the book's carrier requires, and what Section 11.5.4's finite
projector algebra must be the finite shadow of -- the yardstick
against which any candidate theory map, ours or the literature's, is
measured.  Gates G2-G6 are scoped against Section 11.5.5 in the
same pass.

CLASSIFICATION (stated in the text from Sections 11.5.3-11.5.5):
- PROVENANCE (1): the named source -- not a datum a construction
  outputs; it names the construction, and form alone cannot
  distinguish a supplied map from a forged one (Section 11.6.8(i)
  logic, applied to maps).
- SHADOW-DETERMINED (2): level matching and the GSO projection --
  their finite shadows are fixed completely by Section 11.5.4's
  projector algebra (P, G idempotent and commuting, P L0 = P L0bar,
  tr PG); a candidate map is measured first by whether its finite
  shadow reproduces that algebra exactly, and the GSO sign choice
  remains guarded data (the two choices give tr PG = 2 vs 1 at 3x3,
  Section 11.5.6).
- READ-OFF (1): the Siegel-gauge propagator -- once b0+ and L0+ are
  stated on the projected space, Delta = b0+/L0+ is a formula, not a
  choice; its finite shadow is Section 11.5.4's pseudoinverse
  identity.  (Its convergence at the physical ratio is gate G4, not
  part of the map.)
- GENUINE CONTINUUM DATA (5): the left and right BRST operators,
  b0-plus-minus, picture changing, and the closed vertices -- none is
  fixed by any book datum, and each is load-bearing in the finite
  models below: the graded (signed) tensor construction is what makes
  Q_L + Q_R nilpotent (the ungraded sum squares to 2 Q (x) Q != 0)
  and b0+ / b0- nilpotent (the ungraded cross terms do not cancel);
  picture assignments are integer/half-integer labels the projector
  algebra does not determine (two distinct assignments share one
  shadow).

SUPPLY ATTEMPT (this run): published closed Type II SFT constructions
exist -- Sen's BV master action for heterotic and type II theories
(arXiv:1508.05387), Sen's gauge-invariant 1PI action for the NS sector
(arXiv:1411.7478), reviewed in de Lacroix et al. (arXiv:1703.06410)
-- but each is stated in its own conventions, none has been assessed
against this yardstick in the book's carrier (the circle theory, the
(10.2)/Section 11.3 normalisations), and assessing one against the
yardstick is itself the next step, not a discharge.  No map is
supplied, gate G1 is not closed, and no other gate is closed.
"""
import copy
from fractions import Fraction as F


CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def matmul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)]
            for i in range(n)]


def matadd(A, B, s=F(1)):
    return [[A[i][j] + s * B[i][j] for j in range(len(A[0]))]
            for i in range(len(A))]


def kron(A, B):
    return [[A[i][j] * B[k][l] for j in range(len(A[0])) for l in range(len(B[0]))]
            for i in range(len(A)) for k in range(len(B))]


def trace(A):
    return sum(A[i][i] for i in range(len(A)))


def eye(n):
    return [[F(1) if i == j else F(0) for j in range(n)] for i in range(n)]


def zero(n, m=None):
    return [[F(0)] * (m or n) for _ in range(n)]


COMPONENTS = ["named-source", "left-brst-operator", "right-brst-operator",
              "b0-plus-minus", "level-matching", "gso-projection",
              "picture-changing", "closed-vertices", "siegel-gauge-propagator"]
CLASSES = {
    "provenance": ["named-source"],
    "shadow-determined": ["level-matching", "gso-projection"],
    "read-off": ["siegel-gauge-propagator"],
    "genuine-continuum": ["left-brst-operator", "right-brst-operator",
                          "b0-plus-minus", "picture-changing", "closed-vertices"],
}
YARDSTICK_TESTS = ["shadow-fidelity", "gso-separation",
                   "level-matching-dimension", "graded-b0-algebra",
                   "graded-brst-pair", "picture-independence"]
GATES_SCOPED = {
    "G2": "amplitudes-in-the-g1-carrier",
    "G3": "coverage-of-the-g1-vertices",
    "G4": "sewing-in-the-g1-propagator-cutkosky-half-published",
    "G5": "tachyon-free-solution-of-the-g1-equations",
    "G6": "normalisation-given-g1-and-g4-most-self-contained",
}
SOURCES = ["sen-bv-master-action-arxiv-1508.05387",
           "sen-1pi-ns-sector-arxiv-1411.7478",
           "delacroix-etal-closed-ssft-review-arxiv-1703.06410"]


def main():
    # partition: the four classes are disjoint and cover all nine components
    flat = [c for v in CLASSES.values() for c in v]
    check(sorted(flat) == sorted(COMPONENTS) and len(flat) == 9,
          "classification partitions the nine components")
    check([len(v) for v in CLASSES.values()] == [1, 2, 1, 5],
          "class sizes are 1/2/1/5")

    # SHADOW-FIDELITY + LEVEL-MATCHING-DIMENSION: the projector algebra
    # of Section 11.5.4 on pair bases of sizes 2..8, exact rationals
    for n in range(2, 9):
        N = n * n
        idx = [(i, j) for i in range(n) for j in range(n)]
        P = [[F(1) if (a == b and idx[a][0] == idx[a][1]) else F(0)
              for b in range(N)] for a in range(N)]
        L0 = [[F(idx[a][0]) if a == b else F(0) for b in range(N)] for a in range(N)]
        Lb = [[F(idx[a][1]) if a == b else F(0) for b in range(N)] for a in range(N)]
        S = [[F((-1) ** idx[a][0]) if a == b else F(0) for b in range(N)] for a in range(N)]
        I = eye(N)
        G = [[(I[a][b] + S[a][b]) / 2 for b in range(N)] for a in range(N)]
        check(matmul(P, P) == P, f"P idempotent n={n}")
        check(matmul(G, G) == G, f"G idempotent n={n}")
        check(matmul(P, G) == matmul(G, P), f"P,G commute n={n}")
        check(matmul(P, L0) == matmul(P, Lb), f"P L0 = P L0bar n={n}")
        check(trace(P) == n, f"level-matched dimension is n of n^2, n={n}")
        check(trace(matmul(P, G)) == (n + 1) // 2, f"tr PG = ceil(n/2), n={n}")

    # GSO-SEPARATION: flipping the GSO sign choice changes the guarded
    # quantity of Section 11.5.6 (G1) by exactly 1 at 3x3
    n, N = 3, 9
    idx = [(i, j) for i in range(n) for j in range(n)]
    P = [[F(1) if (a == b and idx[a][0] == idx[a][1]) else F(0)
          for b in range(N)] for a in range(N)]
    I = eye(N)
    traces = []
    for sgn in (1, -1):
        S = [[F(sgn * (-1) ** idx[a][0]) if a == b else F(0)
              for b in range(N)] for a in range(N)]
        G = [[(I[a][b] + S[a][b]) / 2 for b in range(N)] for a in range(N)]
        check(matmul(G, G) == G and matmul(P, G) == matmul(G, P),
              f"both GSO choices satisfy the receipt, sgn={sgn}")
        traces.append(trace(matmul(P, G)))
    check(traces == [F(2), F(1)], "GSO choices separated: tr PG = 2 vs 1")

    # GRADED B0 ALGEBRA: b, c a fermionic oscillator pair; the graded
    # (parity-signed) right operators make b0+ and b0- nilpotent and
    # the two sectors anticommute; the ungraded choice does neither
    b = [[F(0), F(1)], [F(0), F(0)]]
    c = [[F(0), F(0)], [F(1), F(0)]]
    Z = [[F(1), F(0)], [F(0), F(-1)]]
    I2, I4 = eye(2), eye(4)
    check(matmul(b, b) == zero(2) and matmul(c, c) == zero(2), "b^2 = c^2 = 0")
    check(matadd(matmul(b, c), matmul(c, b)) == I2, "{b,c} = 1")
    bL, bR = kron(b, I2), kron(Z, b)
    cL, cR = kron(c, I2), kron(Z, c)
    check(matmul(bL, bL) == zero(4) and matmul(bR, bR) == zero(4),
          "graded bL, bR nilpotent")
    check(matadd(matmul(bL, bR), matmul(bR, bL)) == zero(4),
          "graded sectors anticommute")
    check(matadd(matmul(bL, cL), matmul(cL, bL)) == I4, "{bL,cL} = 1")
    check(matadd(matmul(bR, cR), matmul(cR, bR)) == I4, "{bR,cR} = 1")
    check(matadd(matmul(bL, cR), matmul(cR, bL)) == zero(4), "{bL,cR} = 0")
    for s in (1, -1):
        bp = matadd(bL, bR, F(s))
        check(matmul(bp, bp) == zero(4), f"b0-sign nilpotent, s={s}")
    bR_naive = kron(I2, b)
    bp_naive = matadd(bL, bR_naive)
    check(matmul(bp_naive, bp_naive) != zero(4),
          "ungraded b0+ is not nilpotent: grading is genuine data")

    # GRADED BRST PAIR: Q = E12 nilpotent with Q (x) Q != 0; graded
    # Q_R makes Q_L + Q_R nilpotent, the ungraded sum does not
    Q = [[F(0), F(1), F(0)], [F(0), F(0), F(0)], [F(0), F(0), F(0)]]
    Z3 = [[F(1), F(0), F(0)], [F(0), F(-1), F(0)], [F(0), F(0), F(1)]]
    I3 = eye(3)
    check(matmul(Q, Q) == zero(3), "Q^2 = 0")
    QQ = kron(Q, Q)
    check(sum(1 for row in QQ for x in row if x != 0) == 1, "Q (x) Q != 0 (one entry)")
    QL, QR = kron(Q, I3), kron(Z3, Q)
    check(matmul(QL, QL) == zero(9) and matmul(QR, QR) == zero(9),
          "QL, QR nilpotent")
    check(matadd(matmul(QL, QR), matmul(QR, QL)) == zero(9),
          "graded QL, QR anticommute")
    QT = matadd(QL, QR)
    check(matmul(QT, QT) == zero(9), "graded total BRST nilpotent")
    QTn = matadd(QL, kron(I3, Q))
    check(matmul(QTn, QTn) == [[2 * x for x in row] for row in QQ],
          "ungraded total squares to 2 Q (x) Q != 0")

    # PICTURE-INDEPENDENCE: the projector shadow is identical for two
    # distinct picture assignments -- picture is data the shadow
    # does not determine
    sectors = ["NSNS", "NSR", "RNS", "RR"]
    pic_a = {"NSNS": (-1, -1), "NSR": (-1, F(-1, 2)),
             "RNS": (F(-1, 2), -1), "RR": (F(-1, 2), F(-1, 2))}
    pic_b = dict(pic_a); pic_b["RR"] = (F(-3, 2), F(-1, 2))
    shadow = tuple(trace(matmul(
        [[F(1) if (a == bb and [(i, j) for i in range(n) for j in range(n)][a][0]
              == [(i, j) for i in range(n) for j in range(n)][a][1]) else F(0)
          for bb in range(n * n)] for a in range(n * n)],
        eye(n * n))) for n in (2, 3, 4))
    check(pic_a != pic_b and set(pic_a) == set(sectors),
          "two distinct picture assignments on the same sectors")
    check(shadow == (F(2), F(3), F(4)),
          "shadow (level-matched dimensions) is picture-independent")

    # SUPPLY ATTEMPT record discipline
    rec = {
        "format": "wst-theory-map-yardstick-v1",
        "status": "yardstick-stated-g1-supply-attempted-no-map-supplied",
        "components": COMPONENTS,
        "classes": CLASSES,
        "yardstick_tests": YARDSTICK_TESTS,
        "gates_scoped": GATES_SCOPED,
        "sources_considered": SOURCES,
        "genuine_components_supplied": [],
        "map_supplied": False,
        "g1_closed": False,
        "any_gate_closed": False,
        "missing_input": "closed-typeII-theory-map-continuum-remainder",
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-theory-map-yardstick-v1"
            assert r["status"] == rec["status"]
            assert r["components"] == COMPONENTS
            assert r["classes"] == CLASSES
            assert r["yardstick_tests"] == YARDSTICK_TESTS
            assert r["gates_scoped"] == GATES_SCOPED
            assert r["sources_considered"] == SOURCES
            assert r["genuine_components_supplied"] == []
            assert r["map_supplied"] is False
            assert r["g1_closed"] is False
            assert r["any_gate_closed"] is False
            assert r["missing_input"] == rec["missing_input"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest yardstick record accepted")
    forged = []
    f = copy.deepcopy(rec); f["map_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["g1_closed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["any_gate_closed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_components_supplied"] = ["closed-vertices"]; forged.append(f)
    f = copy.deepcopy(rec); f["classes"]["shadow-determined"].append("picture-changing"); forged.append(f)
    f = copy.deepcopy(rec); f["classes"]["genuine-continuum"] = f["classes"]["genuine-continuum"][:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["components"] = COMPONENTS[:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["yardstick_tests"] = YARDSTICK_TESTS[:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "map-supplied"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_theory_map_yardstick")


if __name__ == "__main__":
    main()
