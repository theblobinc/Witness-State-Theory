#!/usr/bin/env python3
"""Rev 56, Section 11.6.179 (item T46.4, frontier F55.4): the supply-form
remainders, twelfth sharpening.

(i) Racetrack: Rev 55's acceptance added the TIGHT global value comparison
ON THE FULL JOINT DOMAIN, with the domain named as a field. A comparison on
a named BOUNDED joint domain still certifies no survival on the physical
domain: with V0(s,rho) = (s-1)^2/2 + rho^2/2 and N(rho) = -rho^4/4, on the
named domain D = [0,2] x [-1,1] the perturbed potential V0+N is >= 0 with
infimum 0 attained at the candidate (1,0) -- the tight full-joint comparison
on D, met in full, with exactly the same fields as for N = 0 -- yet outside
D, (V0+N)(1,2) = -2 < 0. The record must carry a DOMAIN-COMPLETENESS field:
either the named domain IS the full physical domain, or a certified
EXTERIOR lower bound >= the candidate's value outside the named domain.
(ii) Bath: Rev 55's identifier added the ABSOLUTE anchor epoch with cycle
index and a horizon-or-repetition statement. Two schedules can share the
phases, durations, absolute epoch fields and the stated horizon field
("finite, observation horizon 5, terminal symmetric phase thereafter") yet
differ in the TERMINAL-ONSET epoch: schedule A runs its cycles to t = 5,
schedule B to t = 4. Readings at epochs 0 and 1/2 agree (4/5, 1/2); the
window-1 reading at absolute epoch 4 is 4/5 for A and 0 for B. The
identifier must carry the terminal-onset epoch (equivalently the cycle-run
length) as its own field, distinct from the observation horizon.
(iii) L: Rev 55's certificate added the FULL SIGNED-TERM RULE, with the
delivered series' terms CHECKED against it. Finite checks decide nothing
beyond their range: inflating term 2002 -- the first index beyond the
Rev 55 suite's check range 2000 -- from -1/2002 to -101/2002 keeps the
partial sum at height 100, the stated rule, the prescription, the bound
and every checked term identical, and keeps the parity sign rule at every
index, yet shifts the value by exactly -50/1001 and falsifies the stated
bound 1/201. The certificate must carry a RULE-TO-SERIES BINDING PROOF: a
finite identity proof binding ALL partial sums to the rule (for the
alternating harmonic series, the identity S_{2m} = H_{2m} - H_m, proved by
its exact induction step), not term checks over any finite range.
(iv) No Rev 56 route (T46.1 seventh-moment spectral kind, T46.2 G1
transcendental closure, T46.3 D0 joint delivery fourteenth pass) supplies
any remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus,
mpmath only for log 2 tail numerics, as in the Rev 55 suite).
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
s, rho = sp.symbols("s rho", real=True)
V0 = (s - 1) ** 2 / 2 + rho ** 2 / 2
N = -rho ** 4 / 4
VpA = V0 + N          # tight on the named bounded domain, displaced outside it
VpB = V0              # unperturbed: candidate is the global minimum everywhere
CAND = {s: 1, rho: 0}
check(VpA.subs(CAND) == 0 and VpB.subs(CAND) == 0,
      "both candidate values are exactly 0")
# On the named domain D = [0,2] x [-1,1]: rho^2/2 - rho^4/4 = rho^2(2-rho^2)/4 >= 0
check(sp.simplify(rho ** 2 / 2 - rho ** 4 / 4 - rho ** 2 * (2 - rho ** 2) / 4) == 0,
      "perturbed rho-part on D is rho^2(2-rho^2)/4")
grid_s = [sp.Rational(k, 20) for k in range(0, 41)]
grid_rD = [sp.Rational(k, 20) for k in range(-20, 21)]
for g1 in grid_s:
    for g2 in grid_rD:
        check(VpA.subs({s: g1, rho: g2}) >= 0,
              "case A on named domain D: >= 0 (tight comparison on D met in full)")
        check(VpB.subs({s: g1, rho: g2}) >= 0,
              "case B on named domain D: >= 0 (same fields)")
check(VpA.subs({s: 1, rho: 1}) == sp.Rational(1, 4) and VpB.subs({s: 1, rho: 1}) == sp.Rational(1, 2),
      "on D the two potentials differ in value but not in the comparison fields (inf 0, attained)")
# Outside D the cases separate
check(VpA.subs({s: 1, rho: 2}) == -2, "case A exterior: (V0+N)(1,2) = -2 < 0")
check(VpA.subs({s: 1, rho: 2}) < VpA.subs(CAND),
      "case A: candidate is NOT the physical-domain global minimum")
check(VpB.subs({s: 1, rho: 2}) == 2, "case B exterior: V0(1,2) = 2 >= 0")
check(sp.simplify(VpB - ((s - 1) ** 2 + rho ** 2) / 2) == 0,
      "case B: potential is exactly a sum of squares over 2 (exterior bound holds trivially)")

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
OBS_HORIZON = F(5)


def window_cyclic(epoch, window):
    total = sum(durations)
    pos = epoch % total
    idx, off = 0, pos
    while off >= durations[idx]:
        off -= durations[idx]
        idx = (idx + 1) % len(phases)
    num, elapsed = F(0), F(0)
    remaining = durations[idx] - off
    while elapsed < window:
        take = min(remaining, window - elapsed)
        num += take * phases[idx]["asym2"]
        elapsed += take
        idx = (idx + 1) % len(phases)
        remaining = durations[idx]
    return num / window


def window_run_to(epoch, window, run_to):
    """Cycles run to run_to (terminal onset); terminal symmetric phase after."""
    if epoch >= run_to:
        return TERM["asym2"]
    if epoch + window <= run_to:
        return window_cyclic(epoch, window)
    first = run_to - epoch
    v_first = window_cyclic(epoch, first)
    return (first * v_first + (window - first) * TERM["asym2"]) / window


RUN_A, RUN_B = F(5), F(4)   # same stated observation horizon 5; onsets differ
for ep, want in [(F(0), F(4, 5)), (F(1, 2), F(1, 2))]:
    check(window_run_to(ep, F(1), RUN_A) == want, f"schedule A epoch {ep}: {want}")
    check(window_run_to(ep, F(1), RUN_B) == want, f"schedule B epoch {ep}: {want} (same fields)")
check(window_run_to(F(4), F(1), RUN_A) == F(4, 5),
      "schedule A (onset 5), absolute epoch 4, cycle index 1: window-1 value 4/5")
check(window_run_to(F(4), F(1), RUN_B) == F(0),
      "schedule B (onset 4), absolute epoch 4, cycle index 1: window-1 value 0")
check(window_run_to(F(9, 2), F(1), RUN_A) == F(2, 5),
      "schedule A, epoch 9/2: half cyclic phase 4/5, half terminal: 2/5")
check(window_run_to(F(9, 2), F(1), RUN_B) == F(0),
      "schedule B, epoch 9/2: terminal throughout: 0")
check(F(4) // PERIOD == 1 and F(4) % PERIOD == 0,
      "absolute epoch 4 = cycle index 1, residue 0, for both schedules")

# ---------------------------------------------------------------- (iii)
def term(k, inflated=False):
    base = F(1, k) if k % 2 == 1 else -F(1, k)
    return F(-101, 2002) if (inflated and k == 2002) else base


def sign_rule(k):
    return 1 if k % 2 == 1 else -1


def signed_term_rule(k):
    return F(sign_rule(k), k)


PRIOR_CHECK_HEIGHT = 2000
partial_orig = sum(term(k) for k in range(1, 101))
partial_infl = sum(term(k, inflated=True) for k in range(1, 101))
check(partial_orig == partial_infl,
      "partial sums at the stated height 100 are identical (inflation at 2002)")
check(all(term(k) == term(k, inflated=True) for k in range(100, PRIOR_CHECK_HEIGHT + 1)),
      "every term CHECKED in Rev 55 (through 2000) is identical for both series")
check(all(term(k) == signed_term_rule(k) for k in range(100, PRIOR_CHECK_HEIGHT + 1)),
      "the full signed-term rule is verified for the original on the whole prior check range")
check(all(term(k, inflated=True) == signed_term_rule(k) for k in range(100, PRIOR_CHECK_HEIGHT + 1)),
      "the inflated series ALSO passes every prior-range check: finite checks do not separate")
check(all((term(k, inflated=True) > 0) == (sign_rule(k) > 0) for k in range(100, 3001)),
      "the parity sign rule holds for the inflated series at every index 100..3000")
check(term(2002) == F(-1, 2002) and term(2002, inflated=True) == F(-101, 2002),
      "index 2002: original -1/2002, inflated -101/2002, same sign")
val_shift = term(2002, inflated=True) - term(2002)
check(val_shift == F(-50, 1001), "value shift is exactly -50/1001")
check(abs(val_shift) > F(1, 201), "50/1001 exceeds the stated bound 1/201 at the stated height")
log2 = mp.log(2)
tail_infl = (log2 - mp.mpf(50) / 1001) - mp.mpf(partial_infl.numerator) / partial_infl.denominator
check(abs(tail_infl) > mp.mpf(1) / 201,
      "inflated tail at height 100 exceeds 1/201 in absolute value: the stated bound is false for it")
# The binding proof: S_{2m} = H_{2m} - H_m as an identity in m.
def H(n):
    return sum(F(1, k) for k in range(1, n + 1))


def S(n):
    return sum(term(k) for k in range(1, n + 1))


for m in range(1, 61):
    check(S(2 * m) == H(2 * m) - H(m), f"binding identity S_2m = H_2m - H_m at m={m}")
    step_lhs = (H(2 * m + 2) - H(m + 1)) - (H(2 * m) - H(m))
    step_rhs = term(2 * m + 1) + term(2 * m + 2)
    check(step_lhs == step_rhs == F(1, 2 * m + 1) - F(1, 2 * m + 2),
          f"induction step of the binding identity is exact at m={m}")
S2002_infl = sum(term(k, inflated=True) for k in range(1, 2003))
check(S2002_infl != H(2002) - H(1001),
      "the inflated series FAILS the binding identity at partial sum 2002: the identity proof separates")
check(S2002_infl - S(2002) == F(-50, 1001), "identity failure equals the exact value shift")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev56-v1",
    "status": "supply-remainders-twelfth-sharpening-none-supplied",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison-on-full-joint-domain-and-domain-completeness-or-certified-exterior-lower-bound",
    "named_domain_comparison_alone_certifies_physical_survival": False,
    "case_a_tight_on_named_domain": True,
    "case_a_candidate_remains_physical_global_minimum": False,
    "case_a_exterior_value_at_rho2": "-2",
    "case_b_candidate_remains_physical_global_minimum": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-absolute-anchor-epoch-with-cycle-index-and-horizon-or-repetition-statement-and-terminal-onset-epoch",
    "horizon_statement_alone_determines_terminal_onset": False,
    "observation_horizon_example": "5",
    "schedule_a_terminal_onset": "5",
    "schedule_b_terminal_onset": "4",
    "alternating_window1_asym2_epoch4_onset5": "4/5",
    "alternating_window1_asym2_epoch4_onset4": "0",
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-full-signed-term-rule-and-rule-to-series-binding-proof-and-partial-sum-at-stated-height",
    "finite_term_checks_certify_value": False,
    "rule_to_series_binding_proof_required": True,
    "binding_identity": "S_{2m}=H_{2m}-H_m",
    "magnitude_flip_first_unchecked_index": "2002",
    "magnitude_flip_value_shift": "-50/1001",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev56_supplies_remainder": False,
    "g1_transcendental_rev56_supplies_remainder": False,
    "d0_joint_fourteenth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_rev56_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_transcendental_rev56_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_fourteenth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["named_domain_comparison_alone_certifies_physical_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_candidate_remains_physical_global_minimum"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_b_candidate_remains_physical_global_minimum"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_exterior_value_at_rho2"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison-on-full-joint-domain"; forged.append(f)
f = copy.deepcopy(HONEST); f["horizon_statement_alone_determines_terminal_onset"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_window1_asym2_epoch4_onset4"] = "4/5"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-absolute-anchor-epoch-with-cycle-index-and-horizon-or-repetition-statement"; forged.append(f)
f = copy.deepcopy(HONEST); f["finite_term_checks_certify_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-with-full-signed-term-rule-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["magnitude_flip_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["magnitude_flip_first_unchecked_index"] = "202"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 21, "21 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev56")
