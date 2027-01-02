#!/usr/bin/env python3
"""Rev 55, Section 11.6.168 (item T45.4, frontier F54.4): the supply-form
remainders, eleventh sharpening.

(i) Racetrack: Rev 54's acceptance added the TIGHT global value comparison
-- the perturbed potential's domain infimum with an attaining point, or a
certified lower bound EQUAL to the candidate's perturbed value. Every
exhibited verification of that comparison in the passes is on the
candidate's stationary slice (the one-variable family in s). Tightness on
the slice does not suffice: with the joint potential
V0(s,rho) = (s-1)^2/2 + rho^2/2 and neglected term N(rho) = -rho^4/4, the
perturbed potential agrees with V0 on the whole slice rho = 0 (slice-tight:
infimum 0, attained at s = 1, lower bound 0 equal to the candidate value),
the neglected gradient and Hessian vanish at the candidate (1,0), and both
perturbed curvatures there are +1 -- yet jointly (V0+N)(1,2) = -2 < 0, so
the candidate is NOT the joint global minimum, while for N = 0 it is. The
tight comparison must be taken on the FULL JOINT physical domain (all
moduli directions), and the record must name that domain.
(ii) Bath: Rev 54's identifier added the anchor epoch, equivalently the
offset with its epoch MODULO the period. That equivalence is a property
of indefinite exact repetition, which is not a field of the Rev 54
record. On a schedule with finite horizon H = 4 (the Rev 54 phases and
durations, then a terminal symmetric phase of asymmetry square 0), the
record read at epoch 0 has window-1 value 4/5; read at epoch 4 -- the
same epoch modulo the period -- its forward window lies in the terminal
phase and has value 0, not 4/5. The identifier must carry the ABSOLUTE
anchor epoch (its cycle index) together with the schedule's horizon /
repetition statement; mod-period reading is sufficient only under a
stated indefinite-repetition field.
(iii) L: Rev 54's certificate added a SIGN RULE deciding the sign at
every index from the stated height onward. A sign rule alone still
certifies no value: inflating the MAGNITUDE of term 202 -- the first
index beyond the Rev 54 check height 200 -- from 1/202 to 101/202, with
its sign kept at the rule's value (-1), leaves the partial sum at height
100, the prescription, the pair, every signed term through the check
height, and the sign at EVERY index (the parity rule holds for both
series at all indices) unchanged, yet shifts the value by exactly
-50/101, falsifying the stated bound 1/201 at the stated height. The
certificate must carry a FULL SIGNED-TERM RULE: a finite description
deciding the signed term -- sign AND magnitude -- at every index from
the stated height onward (for the alternating harmonic series,
term(k) = (-1)^(k+1)/k), checked at all indices.
(iv) No Rev 55 route (T45.1 sixth-moment spectral kind, T45.2 G1 atlas
totality, T45.3 D0 joint delivery thirteenth pass) supplies any remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus,
mpmath only for log 2 tail numerics, as in the Rev 54 suite).
"""
# WST-BINDING: Proposition 11.6fs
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
s, rho = sp.symbols("s rho", real=True)
V0 = (s - 1) ** 2 / 2 + rho ** 2 / 2
N = -rho ** 4 / 4
VpA = V0 + N          # slice-tight, jointly displaced
VpB = V0              # unperturbed: candidate is the joint global minimum
CAND = {s: 1, rho: 0}
check(N.subs(CAND) == 0, "N(1,0) = 0 (stands)")
check(sp.diff(N, s).subs(CAND) == 0 and sp.diff(N, rho).subs(CAND) == 0,
      "neglected gradient at the candidate is 0 in both directions")
check(sp.diff(N, rho, 2).subs(CAND) == 0 and sp.diff(N, s, 2).subs(CAND) == 0,
      "neglected Hessian at the candidate is 0")
check(sp.diff(VpA, s, 2).subs(CAND) == 1 and sp.diff(VpA, rho, 2).subs(CAND) == 1,
      "case A perturbed curvatures at the candidate are exactly +1, +1")
check(sp.diff(VpB, s, 2).subs(CAND) == 1 and sp.diff(VpB, rho, 2).subs(CAND) == 1,
      "case B perturbed curvatures at the candidate are exactly +1, +1")
check(VpA.subs(CAND) == 0 and VpB.subs(CAND) == 0,
      "both candidate values are exactly 0")
# the slice rho = 0: both potentials coincide with (s-1)^2/2 there
check(sp.simplify(VpA.subs(rho, 0) - (s - 1) ** 2 / 2) == 0,
      "case A on the slice rho=0 is exactly (s-1)^2/2")
check(sp.simplify(VpB.subs(rho, 0) - (s - 1) ** 2 / 2) == 0,
      "case B on the slice rho=0 is exactly (s-1)^2/2")
grid_s = [sp.Rational(k, 20) for k in range(1, 401)]
for g in grid_s:
    check(VpA.subs({rho: 0, s: g}) >= 0, "case A slice scan point >= 0 (slice-tight)")
    check(VpB.subs({rho: 0, s: g}) >= 0, "case B slice scan point >= 0 (slice-tight, same fields)")
# the joint domain separates them
check(VpA.subs({s: 1, rho: 2}) == -2, "case A joint dip: (V0+N)(1,2) = -2")
check(VpA.subs({s: 1, rho: 2}) < VpA.subs(CAND),
      "case A: candidate is NOT the joint global minimum")
check(VpA.subs({s: 1, rho: 4}) == -56 and VpA.subs({s: 1, rho: 6}) == -306,
      "case A joint values at rho=4,6 are -56, -306 (unbounded below along rho)")
check(sp.simplify(VpB - ((s - 1) ** 2 + rho ** 2) / 2) == 0,
      "case B: perturbed potential is exactly a sum of squares over 2")
grid_r = [sp.Rational(k, 10) for k in range(0, 61)]
for g1 in grid_s[::20]:
    for g2 in grid_r:
        check(VpB.subs({s: g1, rho: g2}) >= 0, "case B joint scan point >= 0 (joint infimum 0 at the candidate)")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(AK=AK, AW=AW, c=c, asym2=(AK - AW) ** 2 / split2)


A = bath(6, 2, 1)
Bp = bath(3, 1, 2)
TERM = bath(3, 3, 1)
check(A["asym2"] == F(4, 5) and Bp["asym2"] == F(1, 5) and TERM["asym2"] == 0,
      "phase asymmetry squares 4/5, 1/5, terminal 0 (stand)")
phases = [A, Bp]
durations = [F(1), F(3)]
PERIOD = sum(durations)
HORIZON = F(4)


def window_from_epoch(phases, durations, epoch, window):
    total = sum(durations)
    pos = epoch % total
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


def window_finite_horizon(epoch, window):
    """Forward window value when the cyclic schedule runs only to
    HORIZON and a terminal symmetric phase holds thereafter."""
    if epoch >= HORIZON:
        return TERM["asym2"]
    if epoch + window <= HORIZON:
        return window_from_epoch(phases, durations, epoch, window)
    first = HORIZON - epoch
    v_first = window_from_epoch(phases, durations, epoch, first)
    return (first * v_first + (window - first) * TERM["asym2"]) / window


check(window_from_epoch(phases, durations, F(0), F(1)) == F(4, 5),
      "indefinitely repeated schedule, epoch 0: window-1 value 4/5 (stands)")
check(window_from_epoch(phases, durations, F(4), F(1)) == F(4, 5),
      "indefinitely repeated schedule, epoch 4 = epoch 0 mod period: 4/5 (stands, conditional)")
check(window_finite_horizon(F(0), F(1)) == F(4, 5),
      "finite-horizon schedule, epoch 0: window-1 value 4/5")
check(window_finite_horizon(F(1, 2), F(1)) == F(1, 2),
      "finite-horizon schedule, epoch 1/2 (within horizon): window-1 value 1/2")
check(window_finite_horizon(F(4), F(1)) == F(0),
      "finite-horizon schedule, epoch 4: forward window is the terminal phase, value 0 -- NOT 4/5")
check(window_finite_horizon(F(9, 2), F(1)) == F(0),
      "finite-horizon schedule, epoch 9/2: value 0, not the mod-period reading 1/2")
check(window_finite_horizon(F(4), F(1)) != window_from_epoch(phases, durations, F(4), F(1)),
      "mod-period reading is FALSE for the finite-horizon schedule at epoch 4")
check(F(4) % PERIOD == 0 and F(9, 2) % PERIOD == F(1, 2),
      "epochs 4 and 9/2 have the same mod-period residues as 0 and 1/2")

# ---------------------------------------------------------------- (iii)
def term(k, inflated=False):
    base = F(1, k) if k % 2 == 1 else -F(1, k)
    return F(-101, 202) if (inflated and k == 202) else base


def sign_rule(k):
    return 1 if k % 2 == 1 else -1


def signed_term_rule(k):
    return F(sign_rule(k), k)


CHECK_HEIGHT = 200
partial_orig = sum(term(k) for k in range(1, 101))
partial_infl = sum(term(k, inflated=True) for k in range(1, 101))
check(partial_orig == partial_infl,
      "partial sums at the stated height 100 are identical (inflation at 202)")
check(all(term(k) == term(k, inflated=True) for k in range(100, CHECK_HEIGHT + 1)),
      "signed terms from the height through the check height 200 are identical")
check(all((term(k) > 0) == (sign_rule(k) > 0) for k in range(100, 2001)),
      "the parity SIGN rule holds for the original series at every index 100..2000")
check(all((term(k, inflated=True) > 0) == (sign_rule(k) > 0) for k in range(100, 2001)),
      "the parity SIGN rule ALSO holds for the inflated series at every index: sign rule does not separate")
check(term(202) == F(-1, 202) and term(202, inflated=True) == F(-101, 202),
      "index 202: original term -1/202, inflated term -101/202, same sign")
check(all(abs(term(k)) == abs(term(k, inflated=True)) for k in range(100, 2001) if k != 202),
      "magnitudes identical at every index 100..2000 except 202")
val_shift = term(202, inflated=True) - term(202)
check(val_shift == F(-50, 101), "value shift is exactly -50/101")
check(abs(val_shift) > F(1, 201), "50/101 exceeds the stated bound 1/201 at the stated height")
log2 = mp.log(2)
tail_infl = (log2 - mp.mpf(50) / 101) - mp.mpf(partial_infl.numerator) / partial_infl.denominator
check(abs(tail_infl) > mp.mpf(1) / 201,
      "inflated tail at height 100 exceeds 1/201 in absolute value: the stated bound is false for it")
check(all(term(k) == signed_term_rule(k) for k in range(100, 2001)),
      "the FULL signed-term rule term(k)=(-1)^(k+1)/k decides the original series at every index 100..2000")
check(term(202, inflated=True) != signed_term_rule(202),
      "the inflated series VIOLATES the full signed-term rule at index 202: the term rule separates the records")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev55-v1",
    "status": "supply-remainders-eleventh-sharpening-none-supplied",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison-on-full-joint-domain",
    "tight_global_value_comparison_domain":
        "full-joint-physical-domain-all-moduli-directions",
    "slice_tight_comparison_certifies_joint_global_survival": False,
    "case_a_slice_tight": True,
    "case_a_candidate_remains_joint_global_minimum": False,
    "case_a_joint_value_at_rho2": "-2",
    "case_b_candidate_remains_joint_global_minimum": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-absolute-anchor-epoch-with-cycle-index-and-horizon-or-repetition-statement",
    "epoch_modulo_period_sufficient_in_general": False,
    "epoch_modulo_period_sufficient_under_stated_indefinite_repetition": True,
    "finite_horizon_example": "4",
    "alternating_window1_asym2_epoch0": "4/5",
    "alternating_window1_asym2_epoch4_mod_period_reading": "4/5",
    "alternating_window1_asym2_epoch4_finite_horizon_actual": "0",
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-full-signed-term-rule-and-partial-sum-at-stated-height",
    "sign_rule_alone_certifies_value": False,
    "full_signed_term_rule_required": True,
    "magnitude_flip_first_unchecked_index": "202",
    "magnitude_flip_value_shift": "-50/101",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev55_supplies_remainder": False,
    "g1_atlas_rev55_supplies_remainder": False,
    "d0_joint_thirteenth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_rev55_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_atlas_rev55_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_thirteenth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["slice_tight_comparison_certifies_joint_global_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_candidate_remains_joint_global_minimum"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_b_candidate_remains_joint_global_minimum"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_joint_value_at_rho2"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["tight_global_value_comparison_domain"] = "candidate-stationary-slice"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison"; forged.append(f)
f = copy.deepcopy(HONEST); f["epoch_modulo_period_sufficient_in_general"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_window1_asym2_epoch4_finite_horizon_actual"] = "4/5"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-anchor-epoch"; forged.append(f)
f = copy.deepcopy(HONEST); f["sign_rule_alone_certifies_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-with-signed-term-rule-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["magnitude_flip_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 21, "21 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev55")
