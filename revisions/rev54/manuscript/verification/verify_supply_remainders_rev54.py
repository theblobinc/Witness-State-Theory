#!/usr/bin/env python3
"""Rev 54, Section 11.6.157 (item T44.4, frontier F53.4): the supply-form
remainders, tenth sharpening.

(i) Racetrack: Rev 53's acceptance added the neglected term's global value
comparison, in the form "its domain infimum and an attaining point, OR a
certified global lower bound on the perturbed potential". The lower-bound
alternative is strictly weaker and does not suffice: the Rev 53 perturbed
potential V0+N (candidate s=1 displaced as global minimum, value -2 at
s=3) and the unperturbed V0 (candidate the global minimum, value 0 at
s=1) share every Rev 53 field -- full-domain scan bounds, neglected
gradient 0 and Hessian 0 at the candidate -- AND share a common certified
global lower bound -5 on the perturbed potential (scan-certified for
both), yet global survival differs. The comparison must be TIGHT: the
perturbed potential's domain infimum with an attaining point, or a
certified lower bound EQUAL to the candidate's perturbed value.
(ii) Bath: Rev 53's identifier added the anchor offset. An offset is
measured at an instant: the same identifier-plus-schedule-plus-anchor-
plus-offset, read at an epoch half a unit later, describes a different
background going forward (window-1 weighted asymmetry square 1/2, not
4/5); read a full period later it describes the same one (4/5). The
identifier must also carry the anchor epoch -- the reference instant at
which the offset is stated (equivalently, the offset together with its
epoch modulo the period).
(iii) L: Rev 53's certificate added SIGNED term data from the stated
height onward. A finite signed table -- signed terms from the height
through any stated finite check height -- still certifies no value:
flipping the sign of term 202, the first index beyond a check height of
200, leaves the partial sum at height 100, the prescription, the pair,
every magnitude, and every signed term through the check height
unchanged, yet shifts the value by exactly 1/101, falsifying the stated
bound 1/201 at the stated height. The certificate must carry a SIGN RULE:
a finite description deciding the sign at EVERY index from the stated
height onward (for the alternating harmonic series, sign(k) = (-1)^(k+1)),
against which the delivered series' signs are checked at all indices,
not only tabulated ones.
(iv) No Rev 54 route (T44.1 fifth-moment spectral kind, T44.2 G1 rational
classification, T44.3 D0 joint delivery twelfth pass) supplies any
remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus,
mpmath only for log 2 tail numerics, as in the Rev 53 suite).
"""
import copy
from fractions import Fraction as F

import sympy as sp
import mpmath as mp

mp.mp.dps = 60
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ---------------------------------------------------------------- (i)
s = sp.symbols("s", real=True)
t = s - 1
N = -sp.Rational(1, 4) * t ** 4 / (1 + (s - 3) ** 2) ** 3
dN = sp.simplify(sp.diff(N, s))
d2N = sp.simplify(sp.diff(N, s, 2))
V0 = t ** 2 / 2
VpA = V0 + N          # Rev 53 example: candidate displaced
VpB = V0              # unperturbed: candidate is the global minimum
# Rev 53 fields, met in full by BOTH potentials
check(sp.simplify(N.subs(s, 1)) == 0, "N(1) = 0 (stands)")
check(dN.subs(s, 1) == 0 and d2N.subs(s, 1) == 0,
      "neglected gradient and Hessian at the candidate are 0 (stands)")
check(sp.diff(VpA, s, 2).subs(s, 1) == 1 and sp.diff(VpB, s, 2).subs(s, 1) == 1,
      "both perturbed curvatures at the candidate are exactly +1")
check(sp.simplify(VpA.subs(s, 1)) == 0 and sp.simplify(VpB.subs(s, 1)) == 0,
      "both candidate values are exactly 0")
check(sp.simplify(VpA.subs(s, 3)) == -2, "Rev 53 dip: (V0+N)(3) = -2 (stands)")
check(VpA.subs(s, 3) < VpA.subs(s, 1),
      "case A: candidate is NOT the global minimum")
check(sp.simplify(VpB - t ** 2 / 2) == 0,
      "case B: perturbed potential is exactly (s-1)^2/2, a square over 2")
for g in [sp.Rational(k, 20) for k in range(1, 401)]:
    check(VpB.subs(s, g) >= 0, "case B scan: V0 >= 0 on the domain scan")
# a COMMON certified global lower bound -5 (scan-certified, as in prior passes)
grid = [sp.Rational(k, 20) for k in range(1, 401)]
check(all(VpA.subs(s, g) >= -5 for g in grid),
      "case A: perturbed potential >= -5 on the domain scan")
check(all(VpB.subs(s, g) >= -5 for g in grid),
      "case B: perturbed potential >= -5 on the domain scan")
check(all(abs(N.subs(s, g)) <= 6 for g in grid),
      "common scan bound |N| <= 6 covers both cases (case B has N = 0)")
# the tight forms DO separate the cases
check(sp.simplify(VpA.subs(s, 3)) == -2 and VpA.subs(s, 3) < 0,
      "tight form for A: an attaining point below the candidate value exists (s=3, -2)")
check(all(VpB.subs(s, g) >= 0 for g in grid),
      "tight form for B: lower bound 0 EQUALS the candidate value 0 on the scan")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(AK=AK, AW=AW, c=c, asym2=(AK - AW) ** 2 / split2)


A = bath(6, 2, 1)
Bp = bath(3, 1, 2)
check(A["asym2"] == F(4, 5) and Bp["asym2"] == F(1, 5),
      "phase asymmetry squares 4/5 and 1/5 (stand)")
phases = [A, Bp]
durations = [F(1), F(3)]
PERIOD = sum(durations)


def window_from_epoch(phases, durations, epoch, window):
    """Duration-weighted asymmetry square over [epoch, epoch+window) of the
    cyclic schedule whose phase 0 begins at time 0."""
    total = sum(durations)
    pos = epoch % total
    # locate phase and offset at the epoch
    idx, off = 0, pos
    while off >= durations[idx]:
        off -= durations[idx]
        idx = (idx + 1) % len(phases)
    num, den, elapsed = F(0), F(0), F(0)
    remaining = durations[idx] - off
    while elapsed < window:
        take = min(remaining, window - elapsed)
        num += take * phases[idx]["asym2"]
        den += take
        elapsed += take
        idx = (idx + 1) % len(phases)
        remaining = durations[idx]
    return num / den


check(window_from_epoch(phases, durations, F(0), F(1)) == F(4, 5),
      "epoch 0, offset 0 in phase A: window-1 value 4/5")
check(window_from_epoch(phases, durations, F(1, 2), F(1)) == F(1, 2),
      "same record read at epoch 1/2: window-1 value 1/2 -- a different background forward")
check(window_from_epoch(phases, durations, F(4), F(1)) == F(4, 5),
      "epoch one full period later: window-1 value 4/5 again (epoch matters mod period)")
check(window_from_epoch(phases, durations, F(9, 2), F(1)) == F(1, 2),
      "epoch 9/2 = period + 1/2: window-1 value 1/2 (consistent mod period)")
check(window_from_epoch(phases, durations, F(0), F(4)) == F(7, 20)
      and window_from_epoch(phases, durations, F(1, 2), F(4)) == F(7, 20),
      "full-period value 7/20 from either epoch (stands)")

# ---------------------------------------------------------------- (iii)
def term(k, flipped=False):
    base = F(1, k) if k % 2 == 1 else -F(1, k)
    return -base if (flipped and k == 202) else base


def sign_rule(k):
    return 1 if k % 2 == 1 else -1


CHECK_HEIGHT = 200
partial_orig = sum(term(k) for k in range(1, 101))
partial_flip = sum(term(k, flipped=True) for k in range(1, 101))
check(partial_orig == partial_flip,
      "partial sums at the stated height 100 are identical (flip at 202)")
check(all(term(k) == term(k, flipped=True) for k in range(100, CHECK_HEIGHT + 1)),
      "SIGNED term data from the height through the check height 200 are identical")
check(all(abs(term(k)) == abs(term(k, flipped=True)) for k in range(100, 2001)),
      "term magnitudes from the height onward are identical (indices 100..2000)")
check(term(202) == F(-1, 202) and term(202, flipped=True) == F(1, 202),
      "the first unchecked index 202 carries opposite signed terms")
val_shift = term(202, flipped=True) - term(202)
check(val_shift == F(1, 101), "value shift is exactly 1/101")
check(val_shift > F(1, 201), "1/101 exceeds the stated bound 1/201 at the stated height")
log2 = mp.log(2)
tail_flip = (log2 + mp.mpf(1) / 101) - mp.mpf(partial_flip.numerator) / partial_flip.denominator
check(tail_flip > mp.mpf(1) / 201,
      "flipped tail at height 100 exceeds 1/201: the stated bound is false for the flipped series")
check(all((term(k) > 0) == (sign_rule(k) > 0) for k in range(100, 2001)),
      "the parity sign rule decides the delivered series' sign at every index 100..2000")
check((term(202, flipped=True) > 0) != (sign_rule(202) > 0),
      "the flipped series VIOLATES the parity sign rule at index 202: a sign rule separates the records")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev54-v1",
    "status": "supply-remainders-tenth-sharpening-none-supplied",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison",
    "tight_global_value_comparison_means":
        "perturbed-potential-domain-infimum-and-attaining-point-or-certified-lower-bound-equal-to-candidate-value",
    "loose_certified_global_lower_bound_certifies_global_survival": False,
    "common_certified_lower_bound_rev54_example": "-5",
    "case_a_candidate_remains_global_minimum": False,
    "case_b_candidate_remains_global_minimum": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-anchor-epoch",
    "phase_schedule_anchor_and_offset_without_epoch_sufficient": False,
    "epoch_matters_modulo_period": True,
    "alternating_window1_asym2_epoch0": "4/5",
    "alternating_window1_asym2_epoch_half": "1/2",
    "alternating_window1_asym2_epoch_full_period": "4/5",
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-signed-term-rule-and-partial-sum-at-stated-height",
    "finite_signed_table_certifies_value": False,
    "signed_term_rule_required": True,
    "sign_flip_first_unchecked_index": "202",
    "sign_flip_first_unchecked_value_shift": "1/101",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev54_supplies_remainder": False,
    "g1_rational_classification_supplies_remainder": False,
    "d0_joint_twelfth_pass_supplies_remainder": False,
}


def accepts(rec):
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
forged = []
f = copy.deepcopy(HONEST); f["racetrack_provenance_supplied"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["neglected_terms_controlled"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_record_promoted"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_supplied_unbounded"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["simplicity_theorem_proved"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["spectral_kind_rev54_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_rational_classification_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_twelfth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["loose_certified_global_lower_bound_certifies_global_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_candidate_remains_global_minimum"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_b_candidate_remains_global_minimum"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["common_certified_lower_bound_rev54_example"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-global-value-comparison"; forged.append(f)
f = copy.deepcopy(HONEST); f["phase_schedule_anchor_and_offset_without_epoch_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset"; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_window1_asym2_epoch_half"] = "4/5"; forged.append(f)
f = copy.deepcopy(HONEST); f["finite_signed_table_certifies_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-with-signed-term-certificate-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["sign_flip_first_unchecked_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 20, "20 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev54")
