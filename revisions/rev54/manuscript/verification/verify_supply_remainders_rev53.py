#!/usr/bin/env python3
"""Rev 53, Section 11.6.148 (item T43.4, frontier F52.4): the supply-form
remainders, ninth sharpening.

(i) Racetrack: Rev 52's acceptance (full-domain uniform bounds + neglected
gradient at each candidate + neglected Hessian at each candidate) met in
full still does not certify that a candidate survives as THE stabilizing
(global) minimum: the neglected term N(s) = -(1/4)(s-1)^4/(1+(s-3)^2)^3
has N(1) = N'(1) = N''(1) = 0 exactly, so the candidate s = 1 of
V0(s) = (s-1)^2/2 remains stationary with perturbed curvature exactly +1
(a strict local minimum), yet (V0+N)(3) = -2 < 0 = (V0+N)(1): the
candidate is displaced as the global minimum. The control record must
also carry the neglected term's global value comparison (its domain
infimum and an attaining point, or a certified global lower bound on the
perturbed potential).
(ii) Bath: an identifier carrying process class + phase schedule +
schedule anchor (initial phase) still certifies no alternating
background: the anchor names the initial phase but not the offset within
it. Two backgrounds on the same schedule (phases (6,2,1),(3,1,2),
durations (1,3)), both anchored at the first phase, at offsets 0 and 1/2
within it, share the full-period weighted asymmetry square 7/20 but have
length-1 window weighted asymmetry squares 4/5 vs 1/2. The identifier
must also carry the anchor offset (elapsed time within the initial
phase, equivalently its remaining duration).
(iii) L: prescription + effective tail bound + partial sum at the stated
height + a magnitude-only alternating certificate still certify no
value: flipping the sign of term 102 (just beyond the stated height 100)
leaves the partial sum at height 100, the prescription, the constant,
the pair and every term magnitude from the height onward unchanged, yet
shifts the value by exactly 1/51 (more than the certified precision
1/100) and falsifies the stated bound 1/201 at the stated height. The
certificate must carry SIGNED term data from the stated height onward.
(iv) No Rev 53 route (T43.1 spectral kind at fourth-moment strength,
T43.2 G1 affine classification, T43.3 joint delivery eleventh pass)
supplies any remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus,
mpmath only for log 2 tail numerics, as in the Rev 52 suite).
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
check(sp.simplify(N.subs(s, 1)) == 0, "N(1) = 0: neglected value at the candidate is 0")
check(dN.subs(s, 1) == 0, "N'(1) = 0: Rev 51 gradient-at-candidate field met in full")
check(d2N.subs(s, 1) == 0, "N''(1) = 0: Rev 52 Hessian-at-candidate field met in full")
V0 = t ** 2 / 2
Vp = V0 + N
check(sp.diff(Vp, s).subs(s, 1) == 0, "perturbed candidate remains stationary at s = 1")
check(sp.diff(Vp, s, 2).subs(s, 1) == 1,
      "perturbed curvature at the candidate is exactly +1: it survives as a strict LOCAL minimum")
check(sp.simplify(Vp.subs(s, 1)) == 0, "perturbed value at the candidate is exactly 0")
check(sp.simplify(N.subs(s, 3)) == -4, "N(3) = -4 exactly (the dip)")
check(sp.simplify(Vp.subs(s, 3)) == -2, "(V0+N)(3) = -2 exactly")
check(Vp.subs(s, 3) < Vp.subs(s, 1),
      "perturbed value at s = 3 is strictly below the candidate's: the candidate is NOT the global minimum")
# local survival is genuine: nearby points are strictly above the candidate
for d in (sp.Rational(1, 2), sp.Rational(-1, 2), sp.Rational(1, 4), sp.Rational(-1, 4)):
    check(Vp.subs(s, 1 + d) > 0, "perturbed value near s = 1 is > 0 (local minimum is strict)")
# domain-scan bounds (as in earlier passes, bounds are scan-stated)
grid = [sp.Rational(k, 20) for k in range(1, 401)]
check(all(abs(N.subs(s, g)) <= 6 for g in grid), "|N| <= 6 on the domain scan (scan bound; the dip value at s = 3 is exactly -4)")
check(all(abs(dN.subs(s, g)) <= 9 for g in grid), "|N'| <= 9 on the domain scan")
check(all(abs(d2N.subs(s, g)) <= 31 for g in grid), "|N''| <= 31 on the domain scan")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(AK=AK, AW=AW, c=c, ratio=AK / AW, split2=split2,
                tau2=1 / split2, asym2=(AK - AW) ** 2 / split2)


def bg_id(bt):
    return (bt["AK"], bt["AW"], bt["c"])


A = bath(6, 2, 1)
Bp = bath(3, 1, 2)
check(A["asym2"] == F(4, 5), "phase bath (6,2,1): asymmetry square 4/5 (stands)")
check(Bp["asym2"] == F(1, 5), "phase bath (3,1,2): asymmetry square 1/5 (stands)")
# Rev 52's sharpened identifier: class + ordered pair + schedule + anchor (initial phase = phase 0)
sched_record = ("alternating", bg_id(A), bg_id(Bp), (F(1), F(3)), 0)
phases = [A, Bp]
durations = [F(1), F(3)]


def window_weighted_offset(phases, durations, start, offset, window):
    """Duration-weighted asymmetry square over [0, window) of the cyclic
    schedule beginning in phase `start`, `offset` already elapsed in it."""
    num, den, elapsed = F(0), F(0), F(0)
    idx, remaining = start, durations[start] - offset
    while elapsed < window:
        take = min(remaining, window - elapsed)
        num += take * phases[idx]["asym2"]
        den += take
        elapsed += take
        idx = (idx + 1) % len(phases)
        remaining = durations[idx]
    return num / den


w_off0 = window_weighted_offset(phases, durations, 0, F(0), F(1))
w_offh = window_weighted_offset(phases, durations, 0, F(1, 2), F(1))
check(w_off0 == F(4, 5), "window 1, anchor phase A, offset 0: weighted asymmetry square 4/5")
check(w_offh == F(1, 2), "window 1, anchor phase A, offset 1/2: weighted asymmetry square 1/2")
check(w_off0 != w_offh,
      "same class + ordered pair + schedule + anchor, different offset: different alternating backgrounds")
check(window_weighted_offset(phases, durations, 0, F(0), F(4)) == F(7, 20),
      "full period from offset 0 gives 7/20 (stands)")
check(window_weighted_offset(phases, durations, 0, F(1, 2), F(4)) == F(7, 20),
      "full period from offset 1/2 also gives 7/20: period data cannot separate the offsets")


def reconstruct(ratio, tau2, AW):
    ratio, tau2, AW = F(ratio), F(tau2), F(AW)
    split2 = 1 / tau2
    AK = ratio * AW
    c2 = (split2 - (AK - AW) ** 2) / 4
    return AK, AW, c2, split2


AKr, AWr, c2r, _ = reconstruct(A["ratio"], A["tau2"], A["AW"])
check((AKr, AWr, c2r) == (F(6), F(2), F(1)),
      "constant-class reconstruction stands (11.6.126(ii) regression)")

# ---------------------------------------------------------------- (iii)
def Aalt(M):
    """Partial sum of the alternating harmonic series through term 2M."""
    return sum(F(1, k) if k % 2 == 1 else -F(1, k) for k in range(1, 2 * M + 1))


def term(k, flipped=False):
    base = F(1, k) if k % 2 == 1 else -F(1, k)
    return -base if (flipped and k == 102) else base


log2 = mp.log(2)
for M in (50, 100):
    a = Aalt(M)
    err = log2 - mp.mpf(a.numerator) / a.denominator
    check(err > 0 and err < mp.mpf(1) / (2 * M + 1),
          f"original tail bound 0 < log2 - A_2M < 1/(2M+1) at M={M} (stands)")
# partial sum at the stated height 100 is identical: the flip is at index 102 > 100
partial_orig = sum(term(k) for k in range(1, 101))
partial_flip = sum(term(k, flipped=True) for k in range(1, 101))
check(partial_orig == Aalt(50) and partial_flip == partial_orig,
      "partial sum at the stated height 100 is IDENTICAL for both series")
# magnitude certificate identical from the height onward
check(all(abs(term(k)) == abs(term(k, flipped=True)) for k in range(100, 2001)),
      "term MAGNITUDES from the height onward are identical for both series (indices 100..2000)")
mags = [abs(term(k)) for k in range(100, 501)]
check(all(mags[i] >= mags[i + 1] for i in range(len(mags) - 1)),
      "magnitudes are nonincreasing from the height (the alternating-certificate shape holds for both)")
check(term(102) == F(-1, 102) and term(102, flipped=True) == F(1, 102),
      "SIGNED term data at index 102 differ: a signed certificate separates the records")
val_shift = term(102, flipped=True) - term(102)
check(val_shift == F(1, 51), "sign-flipped value differs from log 2 by exactly 1/51")
check(val_shift > F(1, 100), "1/51 exceeds the certified precision 1/100")
check(val_shift > F(1, 201), "1/51 exceeds the stated bound 1/201 at the stated height")
tail_flip = (log2 + mp.mpf(1) / 51) - mp.mpf(partial_flip.numerator) / partial_flip.denominator
check(tail_flip > mp.mpf(1) / 201,
      "flipped tail at height 100 exceeds 1/201: the bound is false for the flipped series despite its identical magnitude certificate")
check(abs(tail_flip - ((log2 - mp.mpf(partial_orig.numerator) / partial_orig.denominator) + mp.mpf(1) / 51)) < mp.mpf(10) ** -40,
      "flipped tail = original tail + 1/51 exactly (to 40 digits)")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev53-v1",
    "status": "supply-remainders-ninth-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-global-value-comparison",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "pointwise_gradient_bound_sufficient": False,
    "candidate_derived_subdomain_uniform_bound_sufficient": False,
    "full_domain_uniform_bound_alone_certifies_candidate_survival": False,
    "full_domain_uniform_bound_and_gradient_at_candidate_certify_survival_as_minimum": False,
    "bounds_and_gradient_and_hessian_at_candidate_certify_global_survival": False,
    "neglected_value_at_candidate_rev53_example": "0",
    "neglected_gradient_at_candidate_rev53_example": "0",
    "neglected_hessian_at_candidate_rev53_example": "0",
    "perturbed_curvature_at_candidate_rev53_example": "1",
    "perturbed_value_at_s3_rev53_example": "-2",
    "candidate_remains_global_minimum_rev53_example": False,
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset",
    "free_string_background_tag_sufficient": False,
    "constant_class_identifier_sufficient_for_alternating_background": False,
    "process_class_identifier_without_phase_schedule_sufficient": False,
    "phase_schedule_without_anchor_sufficient": False,
    "phase_schedule_and_anchor_without_offset_sufficient": False,
    "alternating_weighted_asym2_schedule_1_3": "7/20",
    "alternating_window1_asym2_anchor_first_offset0": "4/5",
    "alternating_window1_asym2_anchor_first_offset_half": "1/2",
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-signed-term-certificate-and-partial-sum-at-stated-height",
    "summation_prescription_alone_certifies_finite_value": False,
    "tail_bound_form_alone_certifies_precision": False,
    "effective_tail_bound_and_pair_alone_certifies_value": False,
    "tail_bound_and_partial_sum_without_certificate_certify_value": False,
    "magnitude_only_certificate_certifies_value": False,
    "tail_bound_constant": "1",
    "tail_bound_precision_height_pair": ["1/100", "100"],
    "sign_flip_beyond_height_value_shift": "1/51",
    "sign_flip_beyond_height_index": "102",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev53_supplies_remainder": False,
    "g1_affine_classification_supplies_remainder": False,
    "d0_joint_eleventh_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_rev53_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_affine_classification_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_eleventh_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bounds_and_gradient_and_hessian_at_candidate_certify_global_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["candidate_remains_global_minimum_rev53_example"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["perturbed_value_at_s3_rev53_example"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate"; forged.append(f)
f = copy.deepcopy(HONEST); f["phase_schedule_and_anchor_without_offset_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor"; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_window1_asym2_anchor_first_offset_half"] = "4/5"; forged.append(f)
f = copy.deepcopy(HONEST); f["magnitude_only_certificate_certifies_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-with-certificate-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["sign_flip_beyond_height_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 19, "19 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev53")
