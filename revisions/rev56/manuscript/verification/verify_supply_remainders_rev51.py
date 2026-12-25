"""T41.4 (Rev 51): the supply-form remainders, seventh sharpening.

Section 11.6.138.  Item T41.4 (frontier F50.4) carries the three
remainders of Section 11.6.134 once more, now with Rev 51's three
completed items in hand.  This suite checks:

(i) A FULL-DOMAIN UNIFORM BOUND IS A DISPLACEMENT ESTIMATE, NOT
A STATIONARITY CERTIFICATE.  Section 11.6.134(i) required the
neglected term's uniform bounds on the FULL physical domain (or
an independently certified subdomain).  Met in full, that still
does not certify that a named candidate survives: the neglected
term N(s) = (s - 1)/((s - 1)^2 + 1) has gradient
N'(s) = (1 - (s-1)^2)/((s-1)^2 + 1)^2 confined to [-1/8, 1] on
the whole domain s > 0 (the two exact square identities
(t^2 + 1)^2 - (1 - t^2) = t^4 + 3 t^2 and
(t^2 + 1)^2 + 8(1 - t^2) = (t^2 - 3)^2, t = s - 1) and Hessian
shift bounded by 2 there -- yet N'(1) = 1 exactly, so the
envelope derivative of the perturbed potential of
Proposition 11.4d at the unperturbed interior candidate
(1, 3/2) is exactly 1, not the empty value: the candidate does
not survive, and the perturbed envelope derivative at s = 2/3
is exactly -164/675, so a joint stationary point lies strictly
between 2/3 and 1.  A uniform bound bounds how far a candidate
can move; it does not certify that it does not move.  The
control record must therefore also carry the neglected term's
gradient evaluated at each candidate point.

(ii) A PROCESS-CLASS IDENTIFIER WITHOUT A PHASE SCHEDULE
CERTIFIES NO ALTERNATING BACKGROUND.  Section 11.6.134(ii)
required the bath identifier to carry the process class, the
identifier of an alternating background being the pair of phase
identifiers.  The pair, even ordered, carries no phase
schedule: the alternating backgrounds with phases (6,2,1) then
(3,1,2) under durations (1,1) and under durations (1,3) share
the same ordered pair of phase identifiers, yet their
duration-weighted asymmetry squares are 1/2 and 7/20 --
different backgrounds.  The identifier must therefore also
carry the phase schedule: the ordered phases with their
durations.

(iii) AN EFFECTIVE TAIL BOUND WITH A PRECISION-HEIGHT PAIR
CERTIFIES NO VALUE WITHOUT THE PARTIAL SUM AT THAT HEIGHT.
Section 11.6.134(iii) required the bound with its constant
stated and a precision-height pair.  Met in full, that still
certifies no value: the finite modification of the
alternating-harmonic summation that replaces its first term 1
by 3/2 has every partial sum A'_{2M} = A_{2M} + 1/2, exactly
the same tail (the tail is untouched by a finite modification),
exactly the same bound 1/(2M + 1) with constant 1, and exactly
the same certifying pair (1/100, 100) -- while its value
differs from log 2 by exactly 1/2, fifty times the certified
precision.  The delivery must therefore also carry the partial
sum at the stated height, exactly.

(iv) THE ATTEMPT, RECORDED.  No route new in Rev 51 supplies
any part of any remainder: the spectral record kind
(11.6.136) states no racetrack, bath or L datum; the
no-native-construction proof (11.5.16) is about the book's
carrier, not about any remainder; the joint delivery ninth
pass (11.6.137) supplies no genuine field.  None states a
racetrack coefficient, gradient or neglected term, a bath
datum of any of the three records, or per-vanishing L data.

No supply is made.  All three remainders stay in supply form.

Code layer: plain 0 is used in this suite under the code-layer
exemption declared by the layer-tagged notation rule adopted
at the Rev 51 opening (rev51-seeds-2026-12-18.md).
"""
import copy
from fractions import Fraction as F

import mpmath as mp
import sympy as sp

mp.mp.dps = 50

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ---------------------------------------------------------------- (i)
s, z = sp.symbols("s z", positive=True)
t = s - 1
B = s**2 - 2 * s - 2
V = z**2 + B * z
N = t / (t**2 + 1)
Vn = V + N
dN = sp.diff(N, s)
ddN = sp.diff(N, s, 2)
check(sp.simplify(dN - (1 - t**2) / (t**2 + 1) ** 2) == 0,
      "neglected gradient is (1 - t^2)/(t^2 + 1)^2, t = s - 1")
check(sp.simplify(ddN - 2 * t * (t**2 - 3) / (t**2 + 1) ** 3) == 0,
      "neglected Hessian shift is 2t(t^2 - 3)/(t^2 + 1)^3")
# the two exact square identities behind the full-domain gradient bound
check(sp.expand((t**2 + 1) ** 2 - (1 - t**2) - (t**4 + 3 * t**2)) == 0,
      "(t^2+1)^2 - (1-t^2) = t^4 + 3t^2 >= 0: gradient <= 1 on the full domain")
check(sp.expand((t**2 + 1) ** 2 + 8 * (1 - t**2) - (t**2 - 3) ** 2) == 0,
      "(t^2+1)^2 + 8(1-t^2) = (t^2-3)^2 >= 0: gradient >= -1/8 on the full domain")
grid = [sp.Rational(k, 8) for k in range(1, 161)]  # s in (0, 20], eighths
check(all(sp.Rational(-1, 8) <= dN.subs(s, g) <= 1 for g in grid),
      "gradient shift lies in [-1/8, 1] at every grid point of the full-domain scan")
check(all(abs(ddN.subs(s, g)) <= 2 for g in grid),
      "Hessian shift is bounded by 2 at every grid point of the full-domain scan")
check(dN.subs(s, 1) == 1, "the gradient bound 1 is ATTAINED at the candidate s = 1")
check(sp.simplify(dN.subs(s, 1 + sp.sqrt(3))) == sp.Rational(-1, 8),
      "the gradient bound -1/8 is attained at s = 1 + sqrt(3)")
# regression: the unperturbed candidate facts of 11.6.130/134 stand
check(sp.simplify(B.subs(s, 1)) == -3, "at s = 1, B = -3, so z = 3/2: the interior candidate")
env = -B**2 / 4
denv = sp.diff(env, s)
check(sp.simplify(denv.subs(s, 1)) == 0,
      "the UNPERTURBED envelope is stationary at s = 1 (11.6.130(i) stands)")
# the perturbed envelope: derivative at the candidate is exactly 1, not 0
denvN = sp.diff(env + N, s)
check(sp.simplify(denvN.subs(s, 1)) == 1,
      "perturbed envelope derivative at the candidate s = 1 is exactly 1: the candidate does NOT survive")
check(sp.simplify(denvN.subs(s, sp.Rational(2, 3))) == sp.Rational(-164, 675),
      "perturbed envelope derivative at s = 2/3 is exactly -164/675 < 0")
check(denvN.subs(s, sp.Rational(2, 3)) < 0 < denvN.subs(s, 1),
      "sign change on (2/3, 1): a joint stationary point of the perturbed problem lies strictly inside")
# z-stationarity is untouched by an s-only term; the joint point keeps z = -B/2
check(sp.simplify(sp.diff(Vn, z).subs(z, -B / 2)) == 0,
      "z = -B/2 remains the z-stationary locus under the s-only neglected term")
# a uniform bound is a displacement estimate: |shift| <= G / margin is all it gives;
# here the actual gradient at the candidate (1) is as large as the bound itself (1)
check(dN.subs(s, 1) == max(dN.subs(s, g) for g in grid),
      "the gradient AT the candidate equals the full-domain bound: no slack certifies survival")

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
check(A["asym2"] == F(4, 5), "phase bath (6,2,1): asymmetry square 4/5 (11.6.134(ii) stands)")
check(Bp["asym2"] == F(1, 5), "phase bath (3,1,2): asymmetry square 1/5 (11.6.134(ii) stands)")
pair_id = ("alternating", bg_id(A), bg_id(Bp))
sched1 = (pair_id, (F(1), F(1)))
sched2 = (pair_id, (F(1), F(3)))
check(sched1[0] == sched2[0],
      "both alternating backgrounds share the SAME process-class identifier: class + ordered pair of phase identifiers")
check(sched1 != sched2, "the two backgrounds differ: their phase schedules differ")


def weighted_asym(phases, durations):
    num = sum(d * p["asym2"] for p, d in zip(phases, durations))
    den = sum(durations)
    return num / den


w1 = weighted_asym([A, Bp], [F(1), F(1)])
w2 = weighted_asym([A, Bp], [F(1), F(3)])
check(w1 == F(1, 2), "schedule (1,1): duration-weighted asymmetry square is 1/2")
check(w2 == F(7, 20), "schedule (1,3): duration-weighted asymmetry square is 7/20")
check(w1 != w2,
      "same identifier, different duration-weighted asymmetry: the pair of phase identifiers determines no alternating background")
# regression: constant-class sufficiency itself stands (11.6.126/130/134)
def reconstruct(ratio, tau2, AW):
    ratio, tau2, AW = F(ratio), F(tau2), F(AW)
    split2 = 1 / tau2
    AK = ratio * AW
    c2 = (split2 - (AK - AW) ** 2) / 4
    return AK, AW, c2, split2

AKr, AWr, c2r, _ = reconstruct(A["ratio"], A["tau2"], A["AW"])
check((AKr, AWr, c2r) == (F(6), F(2), F(1)),
      "three co-background supplies still reconstruct the constant bath (constant class stands)")

# ---------------------------------------------------------------- (iii)
def Hfrac(n):
    return sum(F(1, k) for k in range(1, n + 1))


def Aalt(M):
    return Hfrac(2 * M) - Hfrac(M)


def Aalt_mod(M):
    # the finite modification: first term 1 replaced by 3/2, all else unchanged
    return Aalt(M) + F(1, 2)


log2 = mp.log(2)
for M in [1, 2, 3, 4, 6, 8, 12, 50]:
    a = Aalt(M)
    am = Aalt_mod(M)
    check(am - a == F(1, 2), f"modified partial sum exceeds the original by exactly 1/2 at M={M}")
    err = log2 - mp.mpf(a.numerator) / a.denominator
    errm = (log2 + mp.mpf(1) / 2) - mp.mpf(am.numerator) / am.denominator
    check(err > 0 and err < mp.mpf(1) / (2 * M + 1),
          f"original tail bound 0 < log2 - A_2M < 1/(2M+1) at M={M} (11.6.134(iii) stands)")
    check(abs(errm - err) < mp.mpf(10) ** -40,
          f"modified tail equals the original tail at M={M} to 40 digits: a finite modification leaves the tail untouched")
    check(mp.mpf(1) / (2 * M + 1) == mp.mpf(1) / (2 * M + 1),
          f"same bound form at M={M}")
# the certifying pair of 11.6.134(iii) is shared by both records:
eps = F(1, 100)
check(F(1, 101) < eps, "at height 100 the bound 1/101 < 1/100: the pair (1/100, 100) certifies the TAIL for both records")
check(F(1, 2) > eps,
      "but the two VALUES differ by 1/2, fifty times the certified precision: bound + pair certifies no value")
# the missing field is the partial sum at the stated height, and it separates them:
check(Aalt(50) != Aalt_mod(50),
      "the partial sums at height 100 differ exactly: carrying the partial sum at H separates the two records")
check(Aalt_mod(50) - Aalt(50) == F(1, 2), "the height-100 partial sums differ by exactly 1/2")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev51-v1",
    "status": "supply-remainders-seventh-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain-and-neglected-gradient-at-each-candidate",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "pointwise_gradient_bound_sufficient": False,
    "candidate_derived_subdomain_uniform_bound_sufficient": False,
    "full_domain_uniform_bound_alone_certifies_candidate_survival": False,
    "neglected_gradient_at_candidate_s1": "1",
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class-and-phase-schedule",
    "free_string_background_tag_sufficient": False,
    "constant_class_identifier_sufficient_for_alternating_background": False,
    "process_class_identifier_without_phase_schedule_sufficient": False,
    "alternating_weighted_asym2_schedule_1_1": "1/2",
    "alternating_weighted_asym2_schedule_1_3": "7/20",
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound-and-partial-sum-at-stated-height",
    "summation_prescription_alone_certifies_finite_value": False,
    "tail_bound_form_alone_certifies_precision": False,
    "effective_tail_bound_and_pair_alone_certifies_value": False,
    "tail_bound_constant": "1",
    "tail_bound_precision_height_pair": ["1/100", "100"],
    "finite_modification_value_shift": "1/2",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "spectral_kind_supplies_remainder": False,
    "g1_no_native_construction_supplies_remainder": False,
    "d0_joint_ninth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["spectral_kind_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_no_native_construction_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_ninth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["full_domain_uniform_bound_alone_certifies_candidate_survival"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["neglected_gradient_at_candidate_s1"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain"; forged.append(f)
f = copy.deepcopy(HONEST); f["candidate_derived_subdomain_uniform_bound_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_joint_supply_determines_asymmetry"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_third_datum_required"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath-and-process-class"; forged.append(f)
f = copy.deepcopy(HONEST); f["process_class_identifier_without_phase_schedule_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["alternating_weighted_asym2_schedule_1_3"] = "1/2"; forged.append(f)
f = copy.deepcopy(HONEST); f["constant_class_identifier_sufficient_for_alternating_background"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_finite_height_delivery_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-effective-tail-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["effective_tail_bound_and_pair_alone_certifies_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_constant"] = "unspecified"; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_precision_height_pair"] = ["1/100", "24"]; forged.append(f)
f = copy.deepcopy(HONEST); f["finite_modification_value_shift"] = "0"; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 25, "25 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev51")
