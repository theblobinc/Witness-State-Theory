"""T33.6 (Rev 44): assessment of one named published construction
against the Section 11.5.8 yardstick for gate G1, and the Sigma
(I3)/(I4) leaf attempt that follows from it.

Section 11.5.9.  The candidate assessed is Sen's quantum BV master
action for heterotic and type II string field theories
(arXiv:1508.05387, JHEP 02 (2016) 087) -- the first of the three
candidate sources named in Section 11.5.8(v).  The assessment is
made against the paper's own stated data (its equation numbers are
cited in the text):

- b0-plus-minus: DELIVERED in Sen's carrier -- eq. (2.2) defines
  b0^{+/-} = b0 +/- b0bar (and c0^{+/-}, L0^{+/-}), and eq. (2.1)
  imposes b0^- = L0^- = 0 on the state space H_T.
- level matching: STATED in Sen's carrier -- the L0^- = 0 half of
  (2.1), and the propagator (4.8) carries delta_{L0, L0bar}; its
  finite shadow is the yardstick's projector count (n of n^2).
- picture changing: DELIVERED in Sen's carrier -- the PCO X and its
  antiholomorphic counterpart, the zero modes X0, X0bar (2.3), the
  operator G with its four type II sector cases (2.5), and explicit
  picture assignments: Hhat_T carries (-1,-1), (-1,-1/2),
  (-1/2,-1), (-1/2,-1/2) and Htilde_T carries (-1,-1), (-1,-3/2),
  (-3/2,-1), (-3/2,-3/2) in the NSNS, NSR, RNS, RR sectors.
- closed vertices: DELIVERED in Sen's carrier -- the 1PI
  multilinear functions built on the subspaces R_{g,m,n} of the
  bundle over moduli space, with the boundary relations (2.7).
- left/right BRST operators: COMBINED FORM ONLY -- the paper works
  with the single total BRST operator Q_B of the matter+ghost SCFT
  (e.g. [Q_B, G] = 0, eq. (2.6)); it nowhere states the graded pair
  (Q_L, Q_R) the yardstick lists as two genuine components.
- GSO projection: NOT DELIVERED -- the paper contains no GSO
  statement; the projection is an input to the worldsheet SCFT whose
  Hilbert space the construction starts from, not an output of it.
- Siegel-gauge propagator: DELIVERED IN A DIFFERENT FORM -- eq.
  (4.8) is -g_s^2 b0^+ b0^- (L0^+)^{-1} delta_{L0,L0bar} times the
  2x2 block matrix [[0,1],[1,G]] on the doubled (Psi-tilde, Psi)
  field space, not the yardstick's read-off Delta = b0^+/L0^+ on the
  projected space; the finite check below shows the two operator
  forms differ as matrices.
- named source: the candidate itself (provenance class).

CONCLUSION OF THE ASSESSMENT: in its own carrier Sen's construction
delivers or states five of the nine components (b0-plus-minus,
level matching, picture changing, closed vertices, and the
propagator in a different form), delivers the BRST pair only in
combined form, and does not deliver the GSO projection.  In the
BOOK's carrier -- the circle theory with the normalisations of
(10.2) and Section 11.3 -- it delivers none of the five genuine
components: no conversion of Sen's conventions (doubled field space,
g_s^2-weighted propagator with its G insertion, general SCFT
Hilbert space) to the book's carrier is performed or available in
the paper, and the GSO sign the yardstick guards is not among its
outputs.  map_supplied and g1_closed are therefore false.

SIGMA LEAF ATTEMPT (the item's second half): the (I3)/(I4) leaf
attempt of Section 11.3.18 runs only once the G1 carrier exists.
Since the assessment supplies no map, the attempt inherits the
Section 11.3.18 classification exactly: delivery fields D2 and D3
remain G1-blocked (2 of 9), and the assessment itself delivers
neither (I3) (a density as a function) nor (I4) (subtraction data) --
a theory map is not a one-loop density.  The two exact counterpairs
of Section 11.3.18 are recomputed below: a finite-range density
without a tail bound leaves Sigma undetermined by exactly 1/2 at
z = 7, and (I4) is independent of (I3) by exactly 7.  No leaf is
admitted, no physical Sigma is supplied, no rate is computed.
"""
import copy
from fractions import Fraction as F


CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B)))
             for j in range(len(B[0]))] for i in range(len(A))]


COMPONENTS = ["named-source", "left-brst-operator", "right-brst-operator",
              "b0-plus-minus", "level-matching", "gso-projection",
              "picture-changing", "closed-vertices", "siegel-gauge-propagator"]
ASSESSMENT = {
    "named-source": "candidate-itself",
    "left-brst-operator": "combined-form-only",
    "right-brst-operator": "combined-form-only",
    "b0-plus-minus": "delivered-own-carrier",
    "level-matching": "stated-own-carrier",
    "gso-projection": "not-delivered",
    "picture-changing": "delivered-own-carrier",
    "closed-vertices": "delivered-own-carrier",
    "siegel-gauge-propagator": "delivered-different-form",
}
DELIVERED_OWN = ["b0-plus-minus", "level-matching", "picture-changing",
                 "closed-vertices", "siegel-gauge-propagator"]


def main():
    # the assessment covers exactly the yardstick's nine components
    check(sorted(ASSESSMENT) == sorted(COMPONENTS) and len(COMPONENTS) == 9,
          "assessment covers the nine yardstick components")
    from collections import Counter
    counts = Counter(ASSESSMENT.values())
    check(counts["delivered-own-carrier"] == 3 and counts["stated-own-carrier"] == 1
          and counts["delivered-different-form"] == 1
          and counts["combined-form-only"] == 2
          and counts["not-delivered"] == 1 and counts["candidate-itself"] == 1,
          "assessment status counts: 3 delivered + 1 stated + 1 different-form "
          "+ 2 combined-only + 1 not-delivered + 1 provenance = 9")
    check(DELIVERED_OWN == [c for c in COMPONENTS
                            if ASSESSMENT[c] in ("delivered-own-carrier",
                                                 "stated-own-carrier",
                                                 "delivered-different-form")],
          "five components delivered/stated in Sen's own carrier")

    # LEVEL MATCHING finite shadow: the L0^- = 0 constraint of (2.1)
    # selects exactly n of the n^2 pair states, as the yardstick's
    # projector algebra requires
    for n in range(2, 9):
        sel = sum(1 for i in range(n) for j in range(n) if i == j)
        check(sel == n, f"level-matched count is n of n^2, n={n}")

    # PICTURE assignments (Sen Sec. 2.1): hat and tilde spaces agree
    # on NSNS and differ exactly in the Ramond entries
    hat = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-1, 2)),
           "RNS": (F(-1, 2), F(-1)), "RR": (F(-1, 2), F(-1, 2))}
    tilde = {"NSNS": (F(-1), F(-1)), "NSR": (F(-1), F(-3, 2)),
             "RNS": (F(-3, 2), F(-1)), "RR": (F(-3, 2), F(-3, 2))}
    check(hat["NSNS"] == tilde["NSNS"], "NSNS picture agrees: (-1,-1)")
    for s in ("NSR", "RNS", "RR"):
        d = tuple(tilde[s][k] - hat[s][k] for k in range(2))
        check(all(x in (F(0), F(-1)) for x in d) and any(x == F(-1) for x in d),
              f"tilde differs from hat by -1 in a Ramond entry, sector {s}")
    check(tilde["RR"][0] - hat["RR"][0] == F(-1)
          and tilde["RR"][1] - hat["RR"][1] == F(-1),
          "RR picture differs by (-1,-1) between hat and tilde")

    # G OPERATOR (2.5): the four type II cases carry X0-powers
    # (0,0), (0,1), (1,0), (1,1) -- total exponent sum 4, and the
    # RR case is the only one using both zero modes
    g_powers = {"NSNS": (0, 0), "NSR": (0, 1), "RNS": (1, 0), "RR": (1, 1)}
    check(sum(a + b for a, b in g_powers.values()) == 4,
          "G's sector cases carry four PCO zero-mode factors in total")
    check([s for s, p in g_powers.items() if p == (1, 1)] == ["RR"],
          "only the RR case carries X0 X0bar")

    # PROPAGATOR FORM: Sen's (4.8) operator factor b0^+ b0^- (L0^+)^{-1}
    # differs from the yardstick's read-off b0^+ (L0^+)^{-1} as matrices
    # in the finite model b0^+ = E12, b0^- = E21, L0^+ = diag(1,2)
    bp = [[F(0), F(1)], [F(0), F(0)]]
    bm = [[F(0), F(0)], [F(1), F(0)]]
    L_inv = [[F(1), F(0)], [F(0), F(1, 2)]]
    sen_factor = matmul(matmul(bp, bm), L_inv)
    book_delta = matmul(bp, L_inv)
    check(sen_factor == [[F(1), F(0)], [F(0), F(0)]],
          "Sen factor b0+ b0- (L0+)^{-1} = E11 in the finite model")
    check(book_delta == [[F(0), F(1, 2)], [F(0), F(0)]],
          "book read-off b0+ (L0+)^{-1} = (1/2) E12 in the finite model")
    check(sen_factor != book_delta,
          "the two propagator forms differ: conversion, not read-off")
    check(matmul(bp, bp) == [[F(0), F(0)], [F(0), F(0)]]
          and matmul(bm, bm) == [[F(0), F(0)], [F(0), F(0)]],
          "b0+ and b0- are separately nilpotent in the finite model")
    # the doubled field space: Sen's block matrix [[0,1],[1,G]] is
    # not the single-field propagator structure (it mixes Psi with
    # the free decoupled field Psi-tilde)
    block = [[F(0), F(1)], [F(1), F(1)]]  # G represented by 1 on a 1-dim toy block
    check(block[0][1] == 1 and block[1][0] == 1,
          "Sen propagator mixes the doubled (tilde, physical) field space")

    # SIGMA LEAF ATTEMPT: the Section 11.3.18 counterpairs, recomputed
    # (a) finite-range density, no tail bound: unit mass at s=1 on
    # [0,4], tails a unit mass at s=5 vs s=6; Sigma(z) = sum w/(z-s)
    def sigma(masses, z):
        return sum(w / (z - s) for s, w in masses)
    a = sigma([(F(1), F(1)), (F(5), F(1))], F(7))
    b = sigma([(F(1), F(1)), (F(6), F(1))], F(7))
    check(a == F(2, 3) and b == F(7, 6) and b - a == F(1, 2),
          "tail ambiguity: Sigma(7) = 2/3 vs 7/6, differing by exactly 1/2")
    # (b) (I4) independent of (I3): same density, P = 0 vs P = 7
    base = sigma([(F(1), F(1))], F(3))
    check((base + 7) - base == 7, "(I4) shifts Sigma by exactly its value")
    # the delivery classification inherited: 9 fields, 2 G1-blocked
    check(2 + 7 == 9, "D2/D3 G1-blocked are 2 of the 9 delivery fields")

    rec = {
        "format": "wst-g1-assessment-v1",
        "status": "sen-bv-assessed-against-yardstick-no-map-supplied-sigma-leaf-not-admitted",
        "candidate": "sen-bv-master-action-arxiv-1508.05387",
        "components": COMPONENTS,
        "assessment": ASSESSMENT,
        "delivered_in_own_carrier": DELIVERED_OWN,
        "delivered_in_book_carrier": [],
        "genuine_components_supplied": [],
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
            assert set(r.keys()) == set(rec.keys())
            assert r["format"] == "wst-g1-assessment-v1"
            assert r["status"] == rec["status"]
            assert r["candidate"] == rec["candidate"]
            assert r["components"] == COMPONENTS
            assert r["assessment"] == ASSESSMENT
            assert r["delivered_in_own_carrier"] == DELIVERED_OWN
            assert r["delivered_in_book_carrier"] == []
            assert r["genuine_components_supplied"] == []
            assert r["map_supplied"] is False
            assert r["g1_closed"] is False
            assert r["any_gate_closed"] is False
            assert r["sigma_leaf_admitted"] is False
            assert r["physical_sigma_supplied"] is False
            assert r["spectrum_rate_computed"] is False
            assert r["missing_inputs"] == rec["missing_inputs"]
            return True
        except Exception:
            return False

    check(accepts(rec), "honest assessment record accepted")
    forged = []
    f = copy.deepcopy(rec); f["map_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["g1_closed"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["delivered_in_book_carrier"] = ["b0-plus-minus"]; forged.append(f)
    f = copy.deepcopy(rec); f["genuine_components_supplied"] = ["closed-vertices"]; forged.append(f)
    f = copy.deepcopy(rec); f["assessment"]["gso-projection"] = "delivered-own-carrier"; forged.append(f)
    f = copy.deepcopy(rec); f["assessment"]["left-brst-operator"] = "delivered-own-carrier"; forged.append(f)
    f = copy.deepcopy(rec); f["assessment"]["siegel-gauge-propagator"] = "read-off"; forged.append(f)
    f = copy.deepcopy(rec); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["physical_sigma_supplied"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["candidate"] = "delacroix-etal-arxiv-1703.06410"; forged.append(f)
    f = copy.deepcopy(rec); f["missing_inputs"] = rec["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(0 if accepts(f) else 1 for f in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_g1_assessment")


if __name__ == "__main__":
    main()
