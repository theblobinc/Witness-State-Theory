#!/usr/bin/env python3
"""Rev 57, Section 11.6.188 (item T47.4, frontier F56.4/F56.12): the
supply-form remainders, thirteenth sharpening (in-text count; the ROADMAP
Tier 47 line calls it the fourteenth -- the in-text sequence governs, as
recorded for T47.3).

(i) Racetrack: Rev 56's acceptance added DOMAIN COMPLETENESS or a CERTIFIED
EXTERIOR LOWER BOUND. A bound certified on a named exterior REGION still
certifies nothing in the uncertified GAP between the named domain and that
region: with V0(s,rho) = (s-1)^2/2 + rho^2/2 and
N(rho) = -rho^4/4 + rho^6/36, on D = [0,2] x [-1,1] the perturbed potential
is >= 0 with infimum 0 at the candidate (1,0) (tight, as before), and on the
named exterior region E = {|rho| >= 3} it is >= 9/2 (certified), yet in the
gap 1 < |rho| < 3 the value at (1,2) is exactly -2/9 < 0. The record must
carry a COVERAGE PARTITION: named domain and certified exterior region
together cover the full physical domain, with no uncertified gap.
(ii) Bath: Rev 56's identifier added the TERMINAL-ONSET EPOCH. Two schedules
share onset 5, horizon 5 and every prior field, yet differ in the terminal
phase's DISPOSITION: schedule A is absorbing; schedule B RESUMES its cycles
at epoch 9. Readings agree at epochs 0, 1/2, 4 and 9/2 (4/5, 1/2, 4/5, 2/5);
at epoch 9 A gives 0 and B gives 4/5. The identifier must carry the
terminal disposition: absorbing, or the resumption epoch.
(iii) L: Rev 56's certificate added the RULE-TO-SERIES BINDING PROOF, in
the form of the EVEN-height identity S_{2m} = H_{2m} - H_m. A paired change
at indices 2003 (+100/2003) and 2004 (-100/2003) leaves EVERY even partial
sum -- hence the even identity, the value, and every even-height tail --
exactly unchanged, yet shifts the odd partial sum S_2003 by +100/2003 and
falsifies the alternating tail bound 1/2004 at the odd height 2003. The
binding proof must bind partial sums at ALL heights: both parity
identities, S_{2m} = H_{2m} - H_m and S_{2m+1} = H_{2m+1} - H_m; the paired
series fails the odd identity at m = 1001 by exactly +100/2003.
(iv) No Rev 57 route (T47.1 eighth-moment spectral kind, T47.2 G1 algebraic
enlargement, T47.3 D0 joint delivery fifteenth pass) supplies any remainder.
Exact rational arithmetic throughout (sympy for the racetrack calculus).
"""
# WST-BINDING: Proposition 11.6gk
import copy
from fractions import Fraction as F

import sympy as sp

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ---------------------------------------------------------------- (i)
s, rho = sp.symbols("s rho", real=True)
V0 = (s - 1) ** 2 / 2 + rho ** 2 / 2
N = -rho ** 4 / 4 + rho ** 6 / 36
VpA = V0 + N          # tight on D, certified on E, displaced in the gap
VpB = V0              # unperturbed: global minimum everywhere
CAND = {s: 1, rho: 0}
check(VpA.subs(CAND) == 0 and VpB.subs(CAND) == 0, "candidate values are exactly 0")
g = rho ** 2 / 2 - rho ** 4 / 4 + rho ** 6 / 36   # rho-part of VpA
check(sp.simplify(VpA - ((s - 1) ** 2 / 2 + g)) == 0, "VpA splits as s-part + g(rho)")
# On D (|rho| <= 1): g >= 0 -- with u = rho^2, dg/du = (u^2-6u+6)/12 > 0 on [0,1]
u = sp.symbols("u", real=True)
gu = u / 2 - u ** 2 / 4 + u ** 3 / 36
check(sp.simplify(sp.diff(gu, u) - (u ** 2 - 6 * u + 6) / 12) == 0, "dg/du = (u^2-6u+6)/12")
for k in range(0, 21):
    check(sp.diff(gu, u).subs(u, sp.Rational(k, 20)) > 0, "g strictly increasing on [0,1] in u")
    check(gu.subs(u, sp.Rational(k, 20)) >= 0, "g >= 0 on the named domain D")
grid_s = [sp.Rational(k, 20) for k in range(0, 41)]
grid_rD = [sp.Rational(k, 20) for k in range(-20, 21)]
for g1 in grid_s:
    for g2 in grid_rD:
        check(VpA.subs({s: g1, rho: g2}) >= 0, "case A tight on named domain D")
        check(VpB.subs({s: g1, rho: g2}) >= 0, "case B tight on named domain D (same fields)")
# On the named exterior region E (|rho| >= 3): g >= 9/2, certified
check(gu.subs(u, 9) == sp.Rational(9, 2), "g(3) = 9/2 exactly")
for k in range(0, 41):
    uu = 9 + sp.Rational(k, 4)
    check(sp.diff(gu, u).subs(u, uu) > 0, "g strictly increasing for u >= 9")
    check(gu.subs(u, uu) >= sp.Rational(9, 2), "g >= 9/2 on the exterior region E")
for k in range(60, 81):
    check(VpA.subs({s: 1, rho: sp.Rational(k, 20)}) >= sp.Rational(9, 2),
          "case A >= 9/2 at rho in [3,4] (exterior bound certified on E)")
    check(VpB.subs({s: 1, rho: sp.Rational(k, 20)}) >= 0, "case B >= 0 on E")
# In the uncertified gap 1 < |rho| < 3 the cases separate
check(VpA.subs({s: 1, rho: 2}) == sp.Rational(-2, 9), "case A gap value: (V0+N)(1,2) = -2/9 < 0")
check(VpA.subs({s: 1, rho: 2}) < VpA.subs(CAND), "case A: candidate is NOT the physical global minimum")
check(VpB.subs({s: 1, rho: 2}) == 2, "case B gap value: V0(1,2) = 2 >= 0")
check(sp.Rational(1) < 2 < sp.Rational(3), "rho = 2 lies in the gap: outside D, outside E")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(AK=AK, AW=AW, c=c, asym2=(AK - AW) ** 2 / split2)


A = bath(6, 2, 1)
Bp = bath(3, 1, 2)
TERM = bath(3, 3, 1)
check(A["asym2"] == F(4, 5) and Bp["asym2"] == F(1, 5) and TERM["asym2"] == 0,
      "phase asymmetry squares 4/5, 1/5, terminal 0")
phases = [A, Bp]
durations = [F(1), F(3)]
PERIOD = sum(durations)
ONSET = F(5)
RESUME = F(9)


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


def window_absorbing(epoch, window):
    if epoch >= ONSET:
        return TERM["asym2"]
    if epoch + window <= ONSET:
        return window_cyclic(epoch, window)
    first = ONSET - epoch
    return (first * window_cyclic(epoch, first) + (window - first) * TERM["asym2"]) / window


def window_resuming(epoch, window):
    if epoch >= RESUME:
        return window_cyclic(epoch - RESUME, window)
    return window_absorbing(epoch, window)


for ep, want in [(F(0), F(4, 5)), (F(1, 2), F(1, 2)), (F(4), F(4, 5)), (F(9, 2), F(2, 5))]:
    check(window_absorbing(ep, F(1)) == want, f"absorbing schedule epoch {ep}: {want}")
    check(window_resuming(ep, F(1)) == want, f"resuming schedule epoch {ep}: {want} (same fields incl. onset)")
check(window_absorbing(F(9), F(1)) == F(0), "absorbing: epoch 9 window-1 value 0")
check(window_resuming(F(9), F(1)) == F(4, 5), "resuming (epoch 9): window-1 value 4/5 -- onset alone does not separate")
check(window_resuming(F(10), F(1)) == F(1, 5), "resuming: epoch 10 reads the second phase 1/5")
check(window_absorbing(F(10), F(1)) == F(0), "absorbing: epoch 10 still 0")

# ---------------------------------------------------------------- (iii)
def term(k, paired=False):
    base = F(1, k) if k % 2 == 1 else -F(1, k)
    if paired and k == 2003:
        return base + F(100, 2003)
    if paired and k == 2004:
        return base - F(100, 2003)
    return base


def H(n):
    return sum(F(1, k) for k in range(1, n + 1))


def S(n, paired=False):
    return sum(term(k, paired) for k in range(1, n + 1))


for m in range(1, 61):
    check(S(2 * m) == H(2 * m) - H(m), f"even binding identity at m={m} (original)")
    check(S(2 * m + 1) == H(2 * m + 1) - H(m), f"odd binding identity at m={m} (original)")
    check(S(2 * m, paired=True) == H(2 * m) - H(m),
          f"even binding identity at m={m} HOLDS for the paired series too")
for m in (100, 500, 1001, 1002, 1100):
    check(S(2 * m, paired=True) == S(2 * m), f"even partial sum at 2m={2*m} identical under the pair change")
check(S(2003, paired=True) - S(2003) == F(100, 2003), "odd partial sum S_2003 shifts by exactly +100/2003")
check(S(2003, paired=True) != H(2003) - H(1001),
      "paired series FAILS the odd binding identity at m=1001")
check(S(2003, paired=True) - (H(2003) - H(1001)) == F(100, 2003),
      "odd-identity failure equals the exact shift +100/2003")
check(S(4000, paired=True) == S(4000), "the value (even limit) is unchanged by the pair change")
# Tail at the odd height 2003: original tail is the alternating tail
# -(1/2004 - 1/2005 + ...), magnitude < 1/2004; paired tail shifts by -100/2003.
tail_orig_partial = S(2200) - S(2003)   # = -(tail beyond 2200) + (S(inf)-S(2003)) approx; exact finite check below
check(tail_orig_partial < 0 and abs(tail_orig_partial) < F(1, 2003),
      "original post-2003 block is negative with magnitude under 1/2003 (alternating bound scale)")
tail_shift = (S(2200, paired=True) - S(2003, paired=True)) - tail_orig_partial
check(tail_shift == F(-100, 2003), "finite post-2003 block shifts by exactly -100/2003 under the pair change (index 2004 lies in the block)")
check(F(100, 2003) - F(1, 2004) > F(1, 2004),
      "shift magnitude minus the odd-height bound 1/2004 still exceeds 1/2004: the tail bound at height 2003 cannot hold for both series")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev57-v1",
    "status": "supply-remainders-thirteenth-sharpening-none-supplied",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison-on-full-joint-domain-and-domain-completeness-or-certified-exterior-lower-bound-and-coverage-partition-with-no-uncertified-gap",
    "exterior_bound_on_named_region_alone_certifies_survival": False,
    "case_a_tight_on_named_domain": True,
    "case_a_certified_on_named_exterior_region": True,
    "case_a_gap_value_at_rho2": "-2/9",
    "case_a_candidate_remains_physical_global_minimum": False,
    "case_b_candidate_remains_physical_global_minimum": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-absolute-anchor-epoch-with-cycle-index-and-horizon-or-repetition-statement-and-terminal-onset-epoch-and-terminal-disposition-absorbing-or-resumption-epoch",
    "terminal_onset_alone_determines_terminal_behaviour": False,
    "observation_horizon_example": "5",
    "shared_terminal_onset": "5",
    "resumption_epoch_example": "9",
    "window1_asym2_epoch9_absorbing": "0",
    "window1_asym2_epoch9_resuming": "4/5",
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-with-full-signed-term-rule-and-rule-to-series-binding-proof-at-all-heights-both-parities-and-partial-sum-at-stated-height",
    "even_height_binding_alone_certifies_all_heights": False,
    "all_heights_binding_proof_required": True,
    "binding_identities": "S_{2m}=H_{2m}-H_m-and-S_{2m+1}=H_{2m+1}-H_m",
    "paired_change_indices": "2003-and-2004",
    "paired_change_odd_partial_shift": "100/2003",
    "paired_change_value_shift": "0",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_rev57_supplies_remainder": False,
    "g1_algebraic_rev57_supplies_remainder": False,
    "d0_joint_fifteenth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_rev57_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_algebraic_rev57_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_fifteenth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["exterior_bound_on_named_region_alone_certifies_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_candidate_remains_physical_global_minimum"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["case_a_gap_value_at_rho2"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate-and-neglected-hessian-at-each-candidate-and-tight-global-value-comparison-on-full-joint-domain-and-domain-completeness-or-certified-exterior-lower-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["terminal_onset_alone_determines_terminal_behaviour"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["window1_asym2_epoch9_resuming"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule-and-schedule-anchor-and-anchor-offset-and-absolute-anchor-epoch-with-cycle-index-and-horizon-or-repetition-statement-and-terminal-onset-epoch"; forged.append(f)
f = copy.deepcopy(HONEST); f["even_height_binding_alone_certifies_all_heights"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound-with-full-signed-term-rule-and-rule-to-series-binding-proof-and-partial-sum-at-stated-height"; forged.append(f)
f = copy.deepcopy(HONEST); f["paired_change_odd_partial_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["paired_change_value_shift"] = "100/2003"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 20, "20 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev57")
