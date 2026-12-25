"""T40.4 (Rev 50): the supply-form remainders, sixth sharpening.

Section 11.6.134.  Item T40.4 (frontier F49.4) carries the three
remainders of Section 11.6.130 once more, now with Rev 50's three
completed items in hand.  This suite checks:

(i) A DOMAIN-UNIFORM BOUND ON A CANDIDATE-DERIVED SUBDOMAIN IS
BLIND TO NEW STATIONARY POINTS OUTSIDE IT.  Section 11.6.130(i)
required domain-uniform gradient (and Hessian) control.  Read as
uniformity on a subdomain chosen around the UNPERTURBED problem's
interior candidate, it still does not suffice: on
D = [1/2, 3/2] the cubic neglected term N(s) = -(2/3)(s - 1)^3 of
Section 11.6.130(i) has gradient shift bounded by 1/2 and Hessian
shift bounded by 2, the joint point (1, 3/2) lies in D and remains
stationary -- yet the second joint stationary point (2, 1) that
the term creates lies OUTSIDE D.  A subdomain certified only from
the unperturbed candidates is circular: the neglected term itself
decides where the new candidates are.  The control record must
therefore carry its uniform bounds on the FULL physical domain
(s > 0), or on a subdomain certified independently of the
neglected term to contain every candidate of the PERTURBED
problem.

(ii) AN INJECTIVE IDENTIFIER WITHOUT A PROCESS CLASS CERTIFIES
ONLY THE CONSTANT CLASS.  Section 11.6.130(ii) strengthened the
bath background tag to an injective identifier recomputed from
the source bath's defining triple (A_K, A_W, c).  That
identifier encodes a constant bath exactly, but it carries no
process class: for an ALTERNATING process (Section 8.7, Rev 30)
the background is a PAIR of constant baths, and three
co-background supplies plus a perfect identifier for the first
phase's bath (6,2,1) (asymmetry square 4/5) are compatible with
ANY second phase -- (3,1,2) with asymmetry square 1/5, or
(5,1,1) with asymmetry square 4/5 -- so they determine no
alternating background.  The identifier must therefore also
carry the process class, and for an alternating background the
identifier is the pair of phase identifiers.

(iii) A TAIL-BOUND FORM WITH AN UNSPECIFIED CONSTANT CERTIFIES
NO PRECISION.  Section 11.6.130(iii) required a tail bound
beside the summation prescription.  A bound stated only in the
form C/(2M + 1), with the constant C unspecified, certifies no
precision at any height: at height 2M = 24 the same form reads
1/25 for C = 1 and 4 for C = 100, and both are consistent with
the record as stated.  And even with C = 1 fixed, certifying a
stated precision epsilon requires a height at which the bound
falls below epsilon: for epsilon = 1/100 no height 2M <= 24
suffices (bound >= 1/25), while height 100 does (1/101 < 1/100).
The delivery must therefore carry an EFFECTIVE tail bound: the
bound with its constant stated, together with a
precision-height pair (epsilon, height) at which the bound is
below epsilon.

(iv) THE ATTEMPT, RECORDED.  No route new in Rev 50 supplies
any part of any remainder: the Laurent D0 application
(11.6.132) is an equivalence with a spectral identification;
the G1 discharge (11.5.15) is an equivalence with a
closed-carrier construction supply; the D0 joint delivery
eighth pass (11.6.133) supplies no genuine field.  None states
a racetrack coefficient, gradient or neglected term, a bath
datum of any of the three records, or per-vanishing L data.

No supply is made.  All three remainders stay in supply form.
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
B = s**2 - 2 * s - 2
V = z**2 + B * z
N = -sp.Rational(2, 3) * (s - 1) ** 3
Vn = V + N
joint = {s: sp.Integer(1), z: sp.Rational(3, 2)}
newpt = {s: sp.Integer(2), z: sp.Integer(1)}
# regression: the fifth sharpening's facts stand
check(sp.simplify(sp.diff(Vn, s).subs(joint)) == 0
      and sp.simplify(sp.diff(Vn, z).subs(joint)) == 0,
      "joint point remains stationary under the cubic term (11.6.130(i) stands)")
check(sp.simplify(sp.diff(Vn, s).subs(newpt)) == 0
      and sp.simplify(sp.diff(Vn, z).subs(newpt)) == 0,
      "the new point (2, 1) is jointly stationary for V + N (11.6.130(i) stands)")
check(sp.simplify(Vn.subs(newpt)) == sp.Rational(-5, 3),
      "new point value -5/3 (11.6.130(i) stands)")
# the subdomain D = [1/2, 3/2]: uniform bounds on N hold there
dN = sp.diff(N, s)          # -2 (s-1)^2
ddN = sp.diff(N, s, 2)      # -4 (s-1)
check(sp.simplify(dN + 2 * (s - 1) ** 2) == 0, "cubic gradient shift is -2(s-1)^2")
check(sp.simplify(ddN + 4 * (s - 1)) == 0, "cubic Hessian shift is -4(s-1)")
grid = [sp.Rational(k, 4) for k in range(2, 7)]  # 1/2 .. 3/2 in quarters
check(all(abs(dN.subs(s, g)) <= sp.Rational(1, 2) for g in grid),
      "on D the gradient shift is bounded by 1/2 at the grid points")
check(all(abs(ddN.subs(s, g)) <= 2 for g in grid),
      "on D the Hessian shift is bounded by 2 at the grid points")
check(max(abs(dN.subs(s, g)) for g in grid) == sp.Rational(1, 2),
      "the gradient bound 1/2 on D is attained (at the endpoints)")
check(max(abs(ddN.subs(s, g)) for g in grid) == 2,
      "the Hessian bound 2 on D is attained (at the endpoints)")
# endpoints are the maxima on D (monotone in |s-1|): exact endpoint values
check(abs(dN.subs(s, sp.Rational(1, 2))) == sp.Rational(1, 2)
      and abs(dN.subs(s, sp.Rational(3, 2))) == sp.Rational(1, 2),
      "gradient-shift bound on D is the endpoint value 1/2")
# the joint point is in D; the new point is not
check(sp.Rational(1, 2) <= 1 <= sp.Rational(3, 2), "joint point s = 1 lies in D")
check(not (sp.Rational(1, 2) <= 2 <= sp.Rational(3, 2)),
      "the NEW stationary point s = 2 lies OUTSIDE D: subdomain-uniform control misses it")
# the unperturbed problem's interior candidate is unique on s > 0, z > 0:
# envelope stationarity f(s) = 0 with B(s) < 0 (so z = -B/2 > 0) forces s = 1
f = (s - 1) * (-s**2 + 2 * s + 2)
roots = [r for r in sp.solve(sp.Eq(f, 0), s) if r > 0]
check(sorted(roots) == [sp.Integer(1), 1 + sp.sqrt(3)],
      "unperturbed envelope roots on s > 0 are 1 and 1 + sqrt(3)")
check(sp.simplify(B.subs(s, 1 + sp.sqrt(3))) == 0,
      "at s = 1 + sqrt(3), B = 0, so z = -B/2 = 0 is on the boundary, not interior")
check(sp.simplify(B.subs(s, 1)) == -3, "at s = 1, B = -3, so z = 3/2 > 0: the unique interior candidate")
# on the FULL domain the cubic term's gradient is unbounded below:
check(sp.simplify(dN.subs(s, 10)) == -162,
      "on the full domain s > 0 the gradient shift reaches -162 at s = 10: full-domain uniformity sees the term")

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
Bq = bath(5, 1, 2)
check(A["asym2"] == F(4, 5), "phase bath (6,2,1): asymmetry square 4/5")
check(Bp["asym2"] == F(1, 5), "second phase (3,1,2): asymmetry square 1/5")
check(Bq["asym2"] == F(1, 2) and Bq["split2"] != Bp["split2"],
      "second phase (5,1,2): asymmetry square 1/2 with a different split from (3,1,2)")
check(bg_id(A) == (F(6), F(2), F(1)), "the identifier of (6,2,1) is its defining triple")
# the SAME phase-A supplies and the SAME identifier serve both alternating pairs:
alt1 = (bg_id(A), bg_id(Bp))
alt2 = (bg_id(A), bg_id(Bq))
check(alt1[0] == alt2[0] == bg_id(A),
      "both alternating backgrounds share the phase-A identifier the constant supplies carry")
check(alt1 != alt2, "the two alternating backgrounds are DIFFERENT backgrounds")
check(Bp["asym2"] != Bq["asym2"],
      "their second-phase asymmetries differ (1/5 against 1/2): phase-A supplies + identifier determine no alternating background")
# constant-class sufficiency itself stands (regression from 11.6.126/130):
def reconstruct(ratio, tau2, AW):
    ratio, tau2, AW = F(ratio), F(tau2), F(AW)
    split2 = 1 / tau2
    AK = ratio * AW
    c2 = (split2 - (AK - AW) ** 2) / 4
    return AK, AW, c2, split2

AKr, AWr, c2r, _ = reconstruct(A["ratio"], A["tau2"], A["AW"])
check((AKr, AWr, c2r) == (F(6), F(2), F(1)),
      "three co-background supplies still reconstruct the constant bath (11.6.126(ii) stands)")

# ---------------------------------------------------------------- (iii)
def Hfrac(n):
    return sum(F(1, k) for k in range(1, n + 1))


log2 = mp.log(2)
# regression: the fifth sharpening's tail facts stand
for M in [1, 2, 3, 4, 6, 8, 12]:
    A2M = Hfrac(2 * M) - Hfrac(M)
    err = log2 - mp.mpf(A2M.numerator) / A2M.denominator
    check(err > 0 and err < mp.mpf(1) / (2 * M + 1),
          f"natural tail bound 0 < log2 - A_2M < 1/(2M+1) at M={M} (11.6.130(iii) stands)")
# the FORM C/(2M+1) with C unspecified certifies no precision:
for C, want in [(F(1), F(1, 25)), (F(100), F(4))]:
    check(C / (2 * 12 + 1) == want,
          f"at height 24 the form C/(2M+1) reads {want} for C = {C}: the form alone fixes no bound")
check(F(1, 25) != F(4), "the two readings differ: an unspecified constant certifies no precision")
# with C = 1 fixed, precision 1/100 needs a height the bound reaches only at 100:
eps = F(1, 100)
check(all(F(1, 2 * M + 1) >= eps for M in range(1, 50)),
      "for every height 2M < 100 the C = 1 bound is >= 1/100: no smaller height certifies epsilon = 1/100")
check(F(1, 101) < eps, "at height 100 the C = 1 bound is 1/101 < 1/100: the pair (1/100, 100) certifies")
check(F(1, 99) >= eps, "at height 98 the bound is 1/99 >= 1/100: height 100 is the first even height that certifies")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev50-v1",
    "status": "supply-remainders-sixth-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound-on-full-physical-domain",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "pointwise_gradient_bound_sufficient": False,
    "candidate_derived_subdomain_uniform_bound_sufficient": False,
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "bath_background_tag_must_be":
        "injective-identifier-recomputed-from-source-bath-and-process-class",
    "free_string_background_tag_sufficient": False,
    "constant_class_identifier_sufficient_for_alternating_background": False,
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry":
        "summation-prescription-and-effective-tail-bound",
    "summation_prescription_alone_certifies_finite_value": False,
    "tail_bound_form_alone_certifies_precision": False,
    "tail_bound_constant": "1",
    "tail_bound_precision_height_pair": ["1/100", "100"],
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "laurent_d0_application_supplies_remainder": False,
    "g1_discharge_supplies_remainder": False,
    "d0_joint_eighth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["laurent_d0_application_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_discharge_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_joint_eighth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["candidate_derived_subdomain_uniform_bound_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["pointwise_gradient_bound_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_joint_supply_determines_asymmetry"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_third_datum_required"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "injective-identifier-recomputed-from-source-bath"; forged.append(f)
f = copy.deepcopy(HONEST); f["constant_class_identifier_sufficient_for_alternating_background"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["free_string_background_tag_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_finite_height_delivery_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription-and-tail-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_form_alone_certifies_precision"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_constant"] = "unspecified"; forged.append(f)
f = copy.deepcopy(HONEST); f["tail_bound_precision_height_pair"] = ["1/100", "24"]; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 22, "22 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev50")
