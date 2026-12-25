"""T39.4 (Rev 49): the supply-form remainders, fifth sharpening.

Section 11.6.130.  Item T39.4 (frontier F48.4) carries the three
remainders of Section 11.6.126 once more, now with Rev 49's three
completed items in hand.  This suite checks:

(i) POINTWISE GRADIENT CONTROL IS BLIND TO NEW STATIONARY POINTS.
Section 11.6.126(i) required a gradient bound beside the
coordinate system and the matrix-level Hessian bound.  Read as a
bound AT THE JOINT POINT, it still does not suffice: the cubic
neglected term N(s) = -(2/3)(s - 1)^3 has gradient shift exactly
0 and Hessian shift exactly the zero matrix AT the joint point
(s, z) = (1, 3/2) of Proposition 11.4d's potential, so it passes
every pointwise quantity the fourth sharpening required -- yet
it creates a SECOND joint stationary point at (s, z) = (2, 1),
a saddle of value -5/3 against the joint point's -9/4.
Stationarity on the envelope reduces to
(s - 1)(-s^2 + 2s + 2) = 2(s - 1)^2, i.e.
(s - 1)(2 - s)(2 + s) = 0.  The control record must therefore
carry DOMAIN-UNIFORM bounds (gradient and Hessian bounds on the
whole physical domain, or on a stated subdomain containing every
candidate joint point), not pointwise bounds at the joint point.

(ii) A COMMON BACKGROUND TAG SUFFICES ONLY IF THE TAG IS AN
INJECTIVE, RECOMPUTABLE IDENTIFIER OF THE BACKGROUND.
Section 11.6.126(ii) required the three bath supplies to carry a
common background tag.  If the tag is a free string, the mixed
supply of Section 11.6.126(ii) -- ratio and timescale from the
bath (6,2,1), scale from the bath (3,1,2) -- can carry the SAME
string on all three records, pass the tag-equality check, and
still reconstruct to the wrong bath (asymmetry square 1/5
against 4/5).  If instead the tag is the canonical encoding of
the source bath's defining triple (A_K, A_W, c), tag equality is
background equality: the mixed supply's tags differ and the
mixing is detected, while a genuine co-background supply's tags
agree.  The tag must be recomputed from the source bath, not
asserted.

(iii) A SUMMATION PRESCRIPTION WITHOUT A TAIL BOUND CERTIFIES NO
FINITE-HEIGHT VALUE.  Section 11.6.126(iii) required the
all-height L triple to carry its summation prescription.  The
prescription names the limit, but a delivery is checked at
finite height, and for the alternating-harmonic instance the
natural-order partial sums A_{2M} = H_{2M} - H_M approach log 2
with error in (0, 1/(2M + 1)) -- positive, and below the first
omitted term, but nonzero at every finite height; the
rearranged sums approach (3/2) log 2 with their own tail.  A
prescription alone therefore certifies no value to any stated
precision at any finite height: the delivery must additionally
carry a tail bound (the error as a function of height, or an
absolute-convergence flag with its majorant).

(iv) THE ATTEMPT, RECORDED.  No route new in Rev 49 supplies
any part of any remainder: the extended Laurent kind (11.6.128)
carries spectral-zeta data for named towers; the G1 supply kind
(11.5.14) is closed-carrier data; the D0 seventh pass (11.6.129)
concerns the identification record.  None states a racetrack
coefficient, gradient or neglected term, a bath datum of any of
the three records, or per-vanishing L data.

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
joint = {s: sp.Integer(1), z: sp.Rational(3, 2)}
check(sp.simplify(sp.diff(V, s).subs(joint)) == 0, "base s-gradient 0 at joint point")
check(sp.simplify(sp.diff(V, z).subs(joint)) == 0, "base z-gradient 0 at joint point")
check(sp.simplify(V.subs(joint)) == sp.Rational(-9, 4), "base value -9/4 at joint point")

N = -sp.Rational(2, 3) * (s - 1) ** 3
check(sp.simplify(sp.diff(N, s).subs(joint)) == 0,
      "cubic term: gradient shift AT the joint point is exactly 0")
check(sp.simplify(sp.diff(N, s, 2).subs(joint)) == 0,
      "cubic term: Hessian shift AT the joint point is exactly 0")
check(sp.simplify(sp.diff(N, z)) == 0 and sp.simplify(sp.diff(N, s, z)) == 0,
      "cubic term has no z-dependence: full pointwise Hessian shift is the zero matrix")
Vn = V + N
check(sp.simplify(sp.diff(Vn, s).subs(joint)) == 0
      and sp.simplify(sp.diff(Vn, z).subs(joint)) == 0,
      "the joint point REMAINS stationary under the cubic term (pointwise control passes)")
# envelope: z-stationarity forces z = -B/2; s-stationarity on the envelope:
zsol = sp.solve(sp.diff(Vn, z), z)
check(zsol == [-B / 2], "z-stationarity forces z = -B/2")
env = sp.expand(sp.diff(Vn, s).subs(z, -B / 2))
f = (s - 1) * (-s**2 + 2 * s + 2)
check(sp.simplify(env - (f - 2 * (s - 1) ** 2)) == 0,
      "envelope equation: (s-1)(-s^2+2s+2) = 2(s-1)^2 required")
check(sp.factor(f - 2 * (s - 1) ** 2) == -(s - 1) * (s - 2) * (s + 2)
      or sp.simplify((f - 2 * (s - 1) ** 2) + (s - 1) * (s - 2) * (s + 2)) == 0,
      "envelope equation factorises as (s-1)(2-s)(2+s) = 0")
roots = [r for r in sp.solve(sp.Eq(f - 2 * (s - 1) ** 2, 0), s) if r > 0]
check(sorted(roots) == [sp.Integer(1), sp.Integer(2)],
      "exactly two joint stationary points on s > 0: s = 1 and s = 2")
newpt = {s: sp.Integer(2), z: sp.Integer(1)}
check(sp.simplify(sp.diff(Vn, s).subs(newpt)) == 0
      and sp.simplify(sp.diff(Vn, z).subs(newpt)) == 0,
      "the NEW point (2, 1) is jointly stationary for V + N")
check(sp.simplify(Vn.subs(newpt)) == sp.Rational(-5, 3),
      "new point value is -5/3, against -9/4 at the joint point")
Hnew = sp.Matrix([[sp.simplify(sp.diff(Vn, s, 2).subs(newpt)),
                   sp.simplify(sp.diff(sp.diff(Vn, s), z).subs(newpt))],
                  [sp.simplify(sp.diff(sp.diff(Vn, z), s).subs(newpt)),
                   sp.simplify(sp.diff(Vn, z, 2).subs(newpt))]])
check(Hnew == sp.Matrix([[-2, 2], [2, 2]]) and Hnew.det() == -8,
      "new point is a saddle: Hessian [[-2,2],[2,2]], determinant -8")
# regression: the fourth sharpening's linear term still destroys stationarity
Nlin = -3 * (s - 1)
envlin = sp.expand(sp.diff(V + Nlin, s).subs(z, -B / 2))
check(sp.simplify(envlin - (f - 3)) == 0, "linear term: envelope equation f = 3")
check(sp.simplify(f.subs(s, 2)) == 2 and 2 < 3,
      "linear term: envelope maximum 2 < 3, no joint point (11.6.126(i) stands)")
# the cubic term's gradient is NOT domain-uniformly small: at s = 2 it is -2
check(sp.simplify(sp.diff(N, s).subs(s, 2)) == -2,
      "cubic gradient shift at s = 2 is -2: a domain-uniform bound sees it, a pointwise one does not")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(AK=AK, AW=AW, c=c, ratio=AK / AW, split2=split2,
                tau2=1 / split2, asym2=(AK - AW) ** 2 / split2)


def reconstruct(ratio, tau2, AW):
    ratio, tau2, AW = F(ratio), F(tau2), F(AW)
    split2 = 1 / tau2
    AK = ratio * AW
    c2 = (split2 - (AK - AW) ** 2) / 4
    return AK, AW, c2, split2


a, b = bath(6, 2, 1), bath(3, 1, 2)
for bt, want in [(a, (F(6), F(2), F(1))), (b, (F(3), F(1), F(2)))]:
    AK, AW, c2, split2 = reconstruct(bt["ratio"], bt["tau2"], bt["AW"])
    check((AK, AW, c2) == (want[0], want[1], want[2] ** 2),
          "three co-background supplies reconstruct the constant bath (11.6.126(ii) stands)")
# free-string tag: the mixed supply can carry one common string and pass
AKm, AWm, c2m, _ = reconstruct(a["ratio"], a["tau2"], b["AW"])
mixed = bath(AKm, AWm, 2)
free_tags = ["bg-1", "bg-1", "bg-1"]  # ratio, timescale from a; scale from b
check(len(set(free_tags)) == 1, "mixed supply passes free-string tag equality")
check(mixed["asym2"] == F(1, 5) and a["asym2"] == F(4, 5),
      "yet it reconstructs the wrong bath: asymmetry 1/5 against 4/5")
# injective recomputable identifier: canonical encoding of the source triple
def bg_id(bt):
    return (bt["AK"], bt["AW"], bt["c"])

check(bg_id(a) != bg_id(b), "distinct backgrounds have distinct identifiers")
ids_mixed = [bg_id(a), bg_id(a), bg_id(b)]
check(len(set(ids_mixed)) == 2, "mixed supply is DETECTED by identifier inequality")
ids_genuine = [bg_id(a), bg_id(a), bg_id(a)]
check(len(set(ids_genuine)) == 1, "genuine co-background supply passes identifier equality")
check(all(bg_id(bath(*t)) == t for t in [(F(6), F(2), F(1)), (F(3), F(1), F(2))]),
      "the identifier is recomputed from the source bath, not asserted")

# ---------------------------------------------------------------- (iii)
def Hfrac(n):
    return sum(F(1, k) for k in range(1, n + 1))


log2 = mp.log(2)
for M in [1, 2, 3, 4, 6, 8, 12]:
    A2M = Hfrac(2 * M) - Hfrac(M)  # natural-order partial sum (exact identity, 11.6.126)
    err = log2 - mp.mpf(A2M.numerator) / A2M.denominator
    check(err > 0, f"natural partial sum at 2M={2*M} is below log 2 (error positive)")
    check(err < mp.mpf(1) / (2 * M + 1),
          f"natural tail bound: 0 < log2 - A_2M < 1/(2M+1) at M={M}")
    RM = Hfrac(4 * M) - Hfrac(2 * M) / 2 - Hfrac(M) / 2  # rearranged partial sum
    errR = mp.mpf(3) / 2 * log2 - mp.mpf(RM.numerator) / RM.denominator
    check(errR > 0, f"rearranged partial sum at M={M} is below (3/2) log 2")
check(abs(mp.mpf(3) / 2 * log2 - log2 - log2 / 2) < mp.mpf(10) ** -40,
      "the two prescriptions' limits still differ by (log 2)/2 (11.6.126(iii) stands)")
# at every finite height checked, neither prescription's partial sum IS its limit:
for M in [1, 4, 8]:
    A2M = Hfrac(2 * M) - Hfrac(M)
    check(mp.mpf(A2M.numerator) / A2M.denominator != log2,
          "no finite-height natural partial sum equals log 2: prescription alone certifies no value")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev49-v1",
    "status": "supply-remainders-fifth-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-domain-uniform-gradient-bound",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "pointwise_gradient_bound_sufficient": False,
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "bath_background_tag_must_be": "injective-identifier-recomputed-from-source-bath",
    "free_string_background_tag_sufficient": False,
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry": "summation-prescription-and-tail-bound",
    "summation_prescription_alone_certifies_finite_value": False,
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "laurent_v2_supplies_remainder": False,
    "g1_supply_kind_supplies_remainder": False,
    "d0_seventh_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["laurent_v2_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["g1_supply_kind_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_seventh_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["entrywise_margin_control_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["matrix_level_hessian_bound_alone_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["pointwise_gradient_bound_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound-and-gradient-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_joint_supply_determines_asymmetry"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_third_datum_required"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_three_supplies_sufficient_in_constant_class"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_supplies_must_be_co_background"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["free_string_background_tag_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_background_tag_must_be"] = "common-background-tag"; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_finite_height_delivery_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "summation-prescription"; forged.append(f)
f = copy.deepcopy(HONEST); f["summation_prescription_alone_certifies_finite_value"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_delivery_components"] = ["location", "residue"]; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 23, "23 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev49")
