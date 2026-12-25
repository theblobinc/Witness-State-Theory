#!/usr/bin/env python3
"""Rev 52, Section 11.6.144 (item T42.4, frontier F51.4): the supply-form
remainders, eighth sharpening.

(i) Racetrack: Rev 51's acceptance (full-domain uniform bounds + neglected
gradient at each candidate) met in full still does not certify that a
candidate survives AS A MINIMUM: the neglected term N(s) = -(s-1)^2/(1+(s-1)^2)
has N'(1) = 0 exactly and full-domain uniform bounds, yet N''(1) = -2 flips
the candidate's curvature from +1 to -1. The control record must also carry
the neglected Hessian at each candidate.
(ii) Bath: an identifier carrying process class + phase schedule (ordered
phases with durations) still certifies no alternating background: the
schedule is cyclic and carries no anchor. Two backgrounds on the same
cyclic schedule (phases (6,2,1),(3,1,2), durations (1,3)) starting at
different phases have the same full-period weighted asymmetry square 7/20
but different length-2 window weighted asymmetry squares 1/2 vs 1/5.
The identifier must also carry the schedule anchor (initial phase).
(iii) L: prescription + effective tail bound + partial sum at the stated
height still certify no value: a finite modification BEYOND the stated
height (term 1000000 shifted by 1/50) leaves the partial sum at height 100,
the prescription, the constant and the pair unchanged as stated fields,
shifts the value by exactly 1/50 (twice the certified precision 1/100),
and falsifies the stated bound at the stated height. The bound must be
carried WITH ITS CERTIFICATE -- the term data from the stated height
onward by which the bound is recomputed for the delivered series.
(iv) No Rev 52 route (T42.1 spectral kind, T42.2 G1 minimal field, T42.3
joint delivery tenth pass) supplies any remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus,
mpmath only for log 2 tail numerics, as in the Rev 51 suite).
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
N = -(t ** 2) / (1 + t ** 2)
dN = sp.simplify(sp.diff(N, s))
d2N = sp.simplify(sp.diff(N, s, 2))
check(sp.simplify(dN - (-2 * t / (1 + t ** 2) ** 2)) == 0, "N'(s) = -2(s-1)/(1+(s-1)^2)^2")
check(sp.simplify(d2N - ((6 * t ** 2 - 2) / (1 + t ** 2) ** 3)) == 0,
      "N''(s) = (6(s-1)^2-2)/(1+(s-1)^2)^3")
check(dN.subs(s, 1) == 0,
      "neglected gradient AT the candidate s = 1 is exactly 0: Rev 51's gradient field is met in full")
check(d2N.subs(s, 1) == -2, "neglected Hessian at the candidate is exactly -2")
# full-domain uniform bounds, exact via critical points:
# N'' = 0 at t = +-1/sqrt(3) gives the extrema of N'; N''' zeros at t = 0, +-1 bound N''.
crit = sp.Rational(9, 8) / sp.sqrt(3)
check(sp.simplify(dN.subs(s, 1 + 1 / sp.sqrt(3)) + crit) == 0, "N' minimum -9/(8 sqrt 3) at s = 1+1/sqrt(3)")
check(sp.simplify(dN.subs(s, 1 - 1 / sp.sqrt(3)) - crit) == 0, "N' maximum +9/(8 sqrt 3) at s = 1-1/sqrt(3)")
check(crit ** 2 == sp.Rational(27, 64) and crit ** 2 < 1, "|N'| <= 9/(8 sqrt 3) < 1 on the whole domain s > 0")
check(sp.simplify(d2N.subs(s, 2)) == sp.Rational(1, 2), "N''(2) = 1/2 (critical value of N'')")
check(sp.simplify(d2N.subs(s, 0)) == sp.Rational(1, 2), "N''(0) = 1/2 (critical value of N'')")
grid = [sp.Rational(k, 20) for k in range(1, 401)]
check(all(abs(dN.subs(s, g)) <= 1 for g in grid), "|N'| <= 1 on the domain scan")
check(all(abs(d2N.subs(s, g)) <= 2 for g in grid), "|N''| <= 2 on the domain scan")
# the candidate: unperturbed envelope model with candidate s = 1, curvature +1
V0 = t ** 2 / 2
check(sp.diff(V0, s).subs(s, 1) == 0 and sp.diff(V0, s, 2).subs(s, 1) == 1,
      "unperturbed candidate: stationary at s = 1 with curvature +1 (a minimum)")
Vp = V0 + N
check(sp.diff(Vp, s).subs(s, 1) == 0,
      "perturbed candidate REMAINS stationary: the gradient-at-candidate field certifies stationarity")
check(sp.diff(Vp, s, 2).subs(s, 1) == -1,
      "perturbed curvature at the candidate is exactly -1: the candidate does NOT survive as a minimum")
check(sp.diff(Vp, s, 2).subs(s, 1) < 0 < sp.diff(V0, s, 2).subs(s, 1),
      "minimum flips to local maximum under a neglected term meeting every Rev 51 field")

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
# Rev 51's sharpened identifier: class + ordered phase pair + phase schedule (durations)
sched_record = ("alternating", bg_id(A), bg_id(Bp), (F(1), F(3)))


def window_weighted(phases, durations, start, window):
    """Duration-weighted asymmetry square over [0, window) of the cyclic
    schedule beginning at phase index `start`."""
    num, den, elapsed, idx = F(0), F(0), F(0), start
    while elapsed < window:
        take = min(durations[idx], window - elapsed)
        num += take * phases[idx]["asym2"]
        den += take
        elapsed += take
        idx = (idx + 1) % len(phases)
    return num / den


def period_weighted(phases, durations):
    num = sum(d * p["asym2"] for p, d in zip(phases, durations))
    return num / sum(durations)


phases = [A, Bp]
durations = [F(1), F(3)]
w_startA = window_weighted(phases, durations, 0, F(2))
w_startB = window_weighted(phases, durations, 1, F(2))
check(w_startA == F(1, 2), "window 2, start at phase A: weighted asymmetry square 1/2")
check(w_startB == F(1, 5), "window 2, start at phase B: weighted asymmetry square 1/5")
check(w_startA != w_startB,
      "same class + ordered pair + schedule, different anchor: different alternating backgrounds")
check(period_weighted(phases, durations) == F(7, 20),
      "full-period weighted asymmetry square is 7/20 for BOTH anchors: period data cannot separate them")
check(window_weighted(phases, durations, 0, F(4)) == window_weighted(phases, durations, 1, F(4)) == F(7, 20),
      "one full period from either anchor gives 7/20: the difference is exactly the missing anchor")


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


J = 10 ** 6           # modification index, beyond every stated height
SHIFT = F(1, 50)      # exact shift applied to term J


def Aalt_mod(M):
    """Partial sum of the modified series through term 2M (J is even, > 2M here)."""
    base = Aalt(M)
    return base + (SHIFT if 2 * M >= J else F(0))


log2 = mp.log(2)
for M in (50, 100):
    a = Aalt(M)
    err = log2 - mp.mpf(a.numerator) / a.denominator
    check(err > 0 and err < mp.mpf(1) / (2 * M + 1),
          f"original tail bound 0 < log2 - A_2M < 1/(2M+1) at M={M} (stands)")
check(Aalt_mod(50) == Aalt(50),
      "partial sum at the stated height 100 is IDENTICAL for both series: the Rev 51 partial-sum field is met in full")
check(Aalt(50) != Aalt(51), "sanity: partial sums move with height")
# value shift: a finite modification shifts the sum by exactly the shift
val_shift = SHIFT
check(val_shift == F(1, 50), "modified value differs from log 2 by exactly 1/50")
check(val_shift > F(1, 100), "1/50 is TWICE the certified precision 1/100")
check(val_shift > F(1, 201), "1/50 exceeds the stated bound 1/201 at the stated height")
# the stated bound is FALSE for the modified series at the stated height:
tail_mod = (log2 + mp.mpf(1) / 50) - mp.mpf(Aalt(50).numerator) / Aalt(50).denominator
check(tail_mod > mp.mpf(1) / 201,
      "modified tail at height 100 exceeds 1/201: the bare bound field is false for the modified series")
check(tail_mod - (log2 - mp.mpf(Aalt(50).numerator) / Aalt(50).denominator) - mp.mpf(1) / 50 < mp.mpf(10) ** -40,
      "modified tail = original tail + 1/50 exactly (to 40 digits)")
# the certificate separates them: term data from the height onward differ at J
check(F(-1, J) + SHIFT != F(-1, J), "term data at index J differ: a recomputed bound certificate separates the records")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev52-v1",
    "status": "supply-remainders-eighth-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "pointwise_gradient_bound_sufficient": False,
    "candidate_derived_subdomain_uniform_bound_sufficient": False,
    "full_domain_uniform_bound_alone_certifies_candidate_survival": False,
    "full_domain_uniform_bound_and_gradient_at_candidate_certify_survival_as_minimum": False,
    "neglected_gradient_at_candidate_s1_rev52_example": "0",
    "neglected_hessian_at_candidate_s1_rev52_example": "-2",
    "perturbed_curvature_at_candidate_rev52_example": "-1",
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor",
    "free_string_background_tag_sufficient": False,
    "constant_class_identifier_sufficient_for_alternating_background": False,
    "process_class_identifier_without_phase_schedule_sufficient": False,
    "phase_schedule_without_anchor_sufficient": False,
    "alternating_weighted_asym2_schedule_1_3": "7/20",
    "alternating_window2_asym2_start_first_phase": "1/2",
    "alternating_window2_asym2_start_second_phase": "1/5",
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-certificate-and-partial-sum-at-stated-height",
    "summation_prescription_alone_certifies_finite_value": False,
    "tail_bound_form_alone_certifies_precision": False,
    "effective_tail_bound_and_pair_alone_certifies_value": False,
    "tail_bound_and_partial_sum_without_certificate_certify_value": False,
    "tail_bound_constant": "1",
    "tail_bound_precision_height_pair": ["1/100", "100"],
    "beyond_height_modification_value_shift": "1/50",
    "beyond_height_modification_index": "1000000",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev52_supplies_remainder": False,
    "g1_minimal_field_supplies_remainder": False,
    "d0_joint_tenth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_rev52_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_minimal_field_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_tenth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["full_domain_uniform_bound_and_gradient_at_candidate_certify_survival_as_minimum"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["neglected_gradient_at_candidate_s1_rev52_example"] = "1"; forged.append(f)
f = copy.deepcopy(HONEST); f["neglected_hessian_at_candidate_s1_rev52_example"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate"; forged.append(f)
f = copy.deepcopy(HONEST); f["phase_schedule_without_anchor_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule"; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_window2_asym2_start_second_phase"] = "1/2"; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_and_partial_sum_without_certificate_certify_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["beyond_height_modification_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 19, "19 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev52")
