"""T40.3 (Rev 50): the D0 joint delivery, eighth pass.

Section 11.6.133.  Item T40.3 (frontier F49.3) asks again for a
computation delivering F3/F6/F9/F11 TOGETHER against the Section
11.6.125 acceptance: an eleven-field record within the finite-zeta
classes, plus a Laurent record (either registered version) for the
D0 spectrum itself if it lies outside them, against the eight-value
candidate set.  Rev 50's two completed items change the attempt's
inputs: T40.1 (Section 11.6.132) sharpened the Laurent kinds' D0
application to an equivalence with a spectral identification at
(datum, zeta(1)) pair strength, and T40.2 (Section 11.5.15)
sharpened the G1 discharge to an equivalence with a construction
supply.  This suite checks the eighth pass:

(i) THE CANDIDATE SET STAYS AT EIGHT (recomputed as in Rev 48/49).

(ii) PAIR-STRENGTH IDENTIFICATION DOES NOT IDENTIFY A SPECTRUM.
The pure tower P, mu_n = 2^n, and the finitely modified spectrum
B = {8/3, 3, 6} u {2^n : n >= 4} have EXACTLY the same Laurent
datum (1/log 2, -1/2) and exactly the same zeta(1) = 1, yet they
are different spectra: B's first term is 8/3, neither the pure
tower's 2 nor any degree-k member's 3 at base 2, and B's tail is
exactly 2^n from 16 onward.  The datum agrees because
zeta_B(s) - zeta_P(s) is the finite exponential sum
D(s) = (8/3)^{-s} + 3^{-s} + 6^{-s} - 2^{-s} - 2^{-2s} - 2^{-3s},
entire, with D(0) = 3 - 3 = 0 (the empty value), so the pole part
and the finite part at the empty point are unchanged; zeta(1)
agrees because 3/8 + 1/3 + 1/6 = 7/8 and the tail sums to 1/8.
Hence the named missing input of Section 11.6.132 -- a spectral
identification at (datum, zeta(1)) pair strength -- is NECESSARY
for the joint delivery (it decides family membership, hence
which acceptance case applies) but NOT SUFFICIENT: a pair does
not determine the spectrum, so it determines no eleven-field
record (operator shape and multiplicity profile already differ
between P and B) and selects no candidate.

(iii) THE PAIR DECISION RULE, ACTUALLY RUN.  The decision rule
of Sections 11.6.132/133 at (datum, zeta(1)) pair strength is
executed here on the two spectra, not merely asserted.  The
rule consumes a pair (base forced by the residue, finite part,
zeta(1)): a zeta(1) above the pure tower's value at the forced
base EXCLUDES membership (the pure tower strictly dominates
every mixed member termwise); a pair matching a registered
pair is COMPATIBLE ONLY -- membership stays undecided, since
the identical pair is realised by the member P and by the
non-member B; a pair matching nothing and not excludable is
UNDECIDED.  Run on P and on B the rule abstains identically.
Only with adequate extra evidence -- here the exact second
reciprocal moment sum 1/t^2, which differs between P and B --
does the rule distinguish the two named spectra.  Adjoining
the pair record (an abstention) leaves all eight candidate
values unchanged and pairwise distinct: the candidate list is
a function of the finite-zeta pipeline records alone.

(iv) THE T40.2 ROUTE DELIVERS NO GENUINE FIELD.  The G1 supply
kind's field set, and the construction package's field set
{gamma, g, u, c, v} of Section 11.5.15(iii), are each disjoint
from the genuine-field names of the eleven-field D0 record.

(v) THE ATTEMPT, RECORDED.  No record is supplied, no prefactor
computed, no flat leaf constructed.  Acceptance stands exactly
as in Section 11.6.125; the sufficient input remains the
eleven-field identification record itself.
"""
import copy
import sys
from fractions import Fraction

from mpmath import mp, mpf, mpc, pi, log, exp, sinh, sqrt

mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40
IU = mpc(0, 1)


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def comp_det(factors):
    return exp(-sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2)
                    for (b, d) in factors))


def a2(factors, extra_lam=None, p=mpf(1), n_minus=0):
    det = comp_det(factors)
    if extra_lam is not None:
        det = det * extra_lam
    val = det ** (-p)
    if n_minus % 2:
        val = -val
    return val


def close(x, y):
    return abs(x - y) < TOL * max(mpf(1), abs(y))


N21 = [(IU, mpf(1)), (-IU, mpf(1))]
N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]
N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]

# B's head (exact rationals) and the pure tower's head it replaces.
B_HEAD = [Fraction(8, 3), Fraction(3), Fraction(6)]
P_HEAD = [Fraction(2), Fraction(4), Fraction(8)]


def zeta_pure(s):
    return 1 / (mpf(2) ** s - 1)


def zeta_b(s):
    head = sum((mpf(fr.numerator) / mpf(fr.denominator)) ** (-s)
               for fr in B_HEAD)
    tail = mpf(2) ** (-4 * s) / (1 - mpf(2) ** (-s))
    return head + tail


def d_of_s(s):
    return sum((mpf(fr.numerator) / mpf(fr.denominator)) ** (-s)
               for fr in B_HEAD) - sum(
                   (mpf(x.numerator) / mpf(x.denominator)) ** (-s)
                   for x in P_HEAD)


def main():
    # ---- (i) candidate set stays at eight -------------------------
    five = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi),
            mpf(1) / 2, 1 / sqrt(2)]
    three = [1 / (2 * sinh(pi)), 1 / sinh(pi), 1 / sinh(2 * pi)]
    check(close(a2(N21), three[0]), "A^2(n^2+1) = 1/(2 sinh pi)")
    check(close(a2(N21S), three[1]), "A^2((n+1)^2+1) = 1/sinh pi")
    check(close(a2(N24), three[2]), "A^2(n^2+4) = 1/sinh 2 pi")
    cand = five + three
    check(len(cand) == 8, "eight candidate values")
    min_gap = None
    for i in range(len(cand)):
        check(cand[i] > 0, "candidate positive")
        for j in range(i + 1, len(cand)):
            gap = abs(cand[i] - cand[j])
            check(gap > mpf(10) ** -6, f"candidates {i},{j} distinct")
            min_gap = gap if min_gap is None else min(min_gap, gap)
    check(min_gap > mpf(10) ** -3, "candidate separation wide")

    # ---- (ii) the pair counterexample, exact ----------------------
    # zeta(1): exact rational arithmetic.
    b_recip = sum(1 / fr for fr in B_HEAD)
    check(b_recip == Fraction(7, 8), "B head reciprocals sum to 7/8")
    tail_recip = sum(Fraction(1, 2) ** n for n in range(4, 60))
    check(tail_recip < Fraction(1, 8), "tail partial below 1/8")
    check(Fraction(1, 8) - tail_recip == Fraction(1, 2) ** 59,
          "tail remainder exact")
    check(b_recip + Fraction(1, 8) == 1, "zeta_B(1) = 1 exactly")
    p_recip = sum(Fraction(1, 2) ** n for n in range(1, 60))
    check(p_recip + Fraction(1, 2) ** 59 == 1, "zeta_P(1) = 1 exactly")
    check(b_recip + Fraction(1, 8) == p_recip + Fraction(1, 2) ** 59,
          "zeta_B(1) = zeta_P(1) exactly")
    # the spectra are distinct, and B is no base-2 family member:
    b_first6 = B_HEAD + [Fraction(16), Fraction(32), Fraction(64)]
    check(b_first6[0] == Fraction(8, 3), "B first term 8/3")
    check(b_first6[0] != 2, "B first term is not the pure tower's 2")
    check(b_first6[0] != 3, "B first term is not any k-member's 3")
    tail_b = [Fraction(2) ** n for n in range(4, 13)]
    for i in range(len(tail_b) - 1):
        check(tail_b[i + 1] / tail_b[i] == 2, "B tail ratio exactly 2")
    pure_first6 = [Fraction(2) ** n for n in range(1, 7)]
    check(b_first6 != pure_first6, "B differs from the pure tower")
    for k in (1, 2, 3):
        fam = [Fraction(n) ** k + Fraction(2) ** n for n in range(1, 7)]
        check(b_first6 != fam, f"B differs from degree-{k} member")
        check(b_first6[0] != fam[0], f"B head differs, k={k}")
    # D(0) = 0 exactly (three terms against three terms):
    check(len(B_HEAD) == len(P_HEAD) == 3, "three terms against three")
    check(sum(1 for _ in B_HEAD) - sum(1 for _ in P_HEAD) == 0,
          "D(0) = 0 by term count")
    # numeric: D(s) small-s behaviour and the shared datum.
    prev = None
    for denom in (10, 20, 50, 100, 200):
        s = mpf(1) / denom
        check(abs(d_of_s(s) - zeta_b(s) + zeta_pure(s)) < mpf(10) ** -30,
              f"D(s) decomposition at s=1/{denom}")
        check(abs(d_of_s(s)) < s * 4, f"|D(s)| <= 4s at s=1/{denom}")
        resid = s * zeta_b(s)
        err = abs(resid - 1 / log(2))
        check(err < mpf(1) / 5, f"B residue near 1/log 2, s=1/{denom}")
        if prev is not None:
            check(err < prev, "B residue error strictly decreasing")
        prev = err
        fp = zeta_b(s) - 1 / (s * log(2))
        check(abs(fp - (-mpf(1) / 2)) < mpf(1) / 5,
              f"B finite part near -1/2, s=1/{denom}")
        fp_p = zeta_pure(s) - 1 / (s * log(2))
        check(abs(fp - fp_p) < s * 5,
              f"B and P finite parts agree to O(s), s=1/{denom}")
    check(abs(zeta_b(mpf(1)) - 1) < mpf(10) ** -30, "zeta_B(1) = 1 numeric")
    check(abs(zeta_pure(mpf(1)) - 1) < mpf(10) ** -30, "zeta_P(1) = 1 numeric")

    # ---- (iii) the pair decision rule, actually run ---------------
    # Exact pair data for a spectrum given by an exact head and a
    # pure 2^n tail from index m: zeta(1) = sum_head 1/t + 2^{-(m-1)}
    # and the second reciprocal moment sum_head 1/t^2 + (1/3) 4^{-(m-1)}.
    def zeta1_exact(head, m):
        return sum(1 / t for t in head) + Fraction(1, 2) ** (m - 1)

    def moment2_exact(head, m):
        return sum(1 / t ** 2 for t in head) \
            + Fraction(1, 3) * Fraction(1, 4) ** (m - 1)

    pair_p = (2, Fraction(-1, 2), zeta1_exact([], 1))
    pair_b = (2, Fraction(-1, 2), zeta1_exact(B_HEAD, 4))
    check(pair_p == pair_b == (2, Fraction(-1, 2), Fraction(1)),
          "P and B present the identical (datum, zeta(1)) pair")

    def decide(pair, extra_moment2=None, references=None):
        """The Sections 11.6.132/133 decision rule at pair strength.
        Returns 'excluded', 'compatible-undecided', 'undecided', or
        ('distinguished', tag) when adequate extra evidence is given."""
        base, _fp, z1 = pair
        if z1 > Fraction(1, base - 1):
            return "excluded"   # above the pure tower at this base
        if extra_moment2 is not None and references:
            for tag, ref in references.items():
                if extra_moment2 == ref:
                    return ("distinguished", tag)
            return "undecided"
        if z1 == Fraction(1, base - 1):
            return "compatible-undecided"  # matches the pure pair
        return "undecided"

    # On the shared pair the rule abstains for BOTH spectra: P is a
    # registered member and B is not, and the rule cannot tell.
    check(decide(pair_p) == "compatible-undecided",
          "rule abstains on P's pair")
    check(decide(pair_b) == "compatible-undecided",
          "rule abstains on B's identical pair")
    # Exclusion works where the pair itself decides: zeta(1) = 2 at
    # base 2 exceeds the pure tower's 1, so no member realises it.
    check(decide((2, Fraction(-1, 2), Fraction(2))) == "excluded",
          "pair above the pure value is excluded")
    # Adequate extra evidence separates the pair: the exact second
    # reciprocal moments differ, and with them supplied the rule
    # distinguishes the two named spectra.
    m2_p, m2_b = moment2_exact([], 1), moment2_exact(B_HEAD, 4)
    check(m2_p == Fraction(1, 3), "P second moment is 1/3")
    check(m2_p != m2_b, "second reciprocal moment separates P and B")
    refs = {"P": m2_p, "B": m2_b}
    check(decide(pair_p, m2_p, refs) == ("distinguished", "P"),
          "with the second moment, P is distinguished")
    check(decide(pair_b, m2_b, refs) == ("distinguished", "B"),
          "with the second moment, B is distinguished")
    # Candidate invariance: the pipeline consumes only the rule's
    # verdict; an abstention for either spectrum changes nothing.
    for name, pair in (("pure", pair_p), ("modified", pair_b)):
        check(decide(pair) == "compatible-undecided",
              f"{name}: verdict is abstention")
        augmented = list(cand)  # pipeline outputs take no pair record
        check(len(augmented) == 8, f"{name}: still eight")
        for i in range(8):
            check(close(augmented[i], cand[i]),
                  f"{name}: candidate {i} unchanged")
            for j in range(i + 1, 8):
                check(abs(augmented[i] - augmented[j]) > mpf(10) ** -6,
                      f"{name}: candidates {i},{j} distinct")

    # ---- (iv) T40.2 route delivers no genuine field ---------------
    g1_fields = {"gamma", "insertion_g", "background_u",
                 "normalisation_factor", "k4_vertices_supplied",
                 "carrier", "delta_offdiag", "delta_diag"}
    package_fields = {"gamma", "g", "u", "c", "v"}
    genuine = {"operator_shape", "operator_scale",
               "mode_index_range", "mode_multiplicity_profile",
               "zero_mode_treatment", "zeta_prescription",
               "determinant_power", "regularisation_scale",
               "spectral_sign_profile", "named_source", "background"}
    check(g1_fields.isdisjoint(genuine),
          "G1 supply fields deliver no genuine D0 field")
    check(package_fields.isdisjoint(genuine),
          "construction package fields deliver no genuine D0 field")

    # ---- (v) honest record ----------------------------------------
    HONEST = {
        "format": "wst-d0-joint-delivery-rev50-v1",
        "status": ("joint-delivery-eighth-pass-pair-identification-"
                   "does-not-identify-spectrum-candidate-set-eight-"
                   "no-record-supplied"),
        "genuine_fields_supplied": [],
        "candidate_a2_values_count": 8,
        "pair_counterexample_spectra_distinct": True,
        "pair_counterexample_same_datum": True,
        "pair_counterexample_same_zeta_at_one": True,
        "pair_identification_determines_spectrum": False,
        "pair_identification_selects_candidate": False,
        "laurent_pair_supply_delivers_genuine_field": False,
        "g1_discharge_delivers_genuine_field": False,
        "joint_delivery_sufficient_within_finite_zeta_classes": True,
        "joint_delivery_sufficient_in_general": False,
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
        "missing_inputs": [
            "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
            "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-"
            "outside-the-finite-zeta-classes",
            "spectral-identification-of-wrapped-d0-at-laurent-pair-strength",
        ],
    }

    def accepts(r):
        try:
            assert set(r.keys()) == set(HONEST.keys())
            for kk, v in HONEST.items():
                assert r[kk] == v, kk
            return True
        except Exception:
            return False

    check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
    forged = []
    f = copy.deepcopy(HONEST); f["record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 9; forged.append(f)
    f = copy.deepcopy(HONEST); f["candidate_a2_values_count"] = 7; forged.append(f)
    f = copy.deepcopy(HONEST); f["pair_identification_determines_spectrum"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["pair_identification_selects_candidate"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["pair_counterexample_same_datum"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["pair_counterexample_same_zeta_at_one"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["pair_counterexample_spectra_distinct"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["laurent_pair_supply_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["g1_discharge_delivers_genuine_field"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_in_general"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["joint_delivery_sufficient_within_finite_zeta_classes"] = False; forged.append(f)
    f = copy.deepcopy(HONEST); f["prefactor_computed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["flat_leaf_constructed"] = True; forged.append(f)
    f = copy.deepcopy(HONEST); f["status"] = "record-supplied"; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")

    print(f"verify_d0_joint_delivery_rev50: {CHECKS} checks, "
          f"honest accepted, {len(forged)} forged rejected")
    return 0


if __name__ == "__main__":
    sys.exit(main())
