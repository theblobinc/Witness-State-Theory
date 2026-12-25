"""T38.4 (Rev 48): the supply-form remainders, fourth sharpening.

Section 11.6.126.  Item T38.4 (frontier F47.4) carries the three
remainders of Section 11.6.122 once more, now with Rev 48's three
completed items in hand.  This suite checks:

(i) A MATRIX-LEVEL HESSIAN BOUND ALONE STILL DOES NOT CONTROL THE
RACETRACK TERM.  Section 11.6.122(i) required a spectral bound on
the neglected-term Hessian shift.  The linear neglected term
N(s) = -3(s - 1) has Hessian shift exactly zero -- it passes every
matrix-level bound, at every point -- yet on the physical domain
s > 0 it destroys joint stationarity entirely: stationarity in z
forces z = -B/2 with B = s^2 - 2s - 2, and stationarity in s then
requires (s - 1)(-s^2 + 2s + 2) = 3, while the left side has
derivative -3s(s - 2), hence its maximum on s > 0 at s = 2, with
value exactly 2 < 3.  No joint stationary point exists.  Hessian
control, however strong, is blind to the neglected term's
GRADIENT: the control record must bound the gradient as well.

(ii) THE THREE BATH SUPPLIES ARE JOINTLY SUFFICIENT IN THE
CONSTANT CLASS -- AND ONLY AS A CO-BACKGROUND SUPPLY.  Given
ratio r, timescale tau^2 (splitting square 1/tau^2) and absolute
scale A_W = w, the constant bath is reconstructed uniquely:
A_K = r w and c^2 = (split2 - (r - 1)^2 w^2)/4, c > 0, with the
consistency condition split2 >= (r - 1)^2 w^2.  Both Rev 47
triples are recovered exactly.  But the three values must come
from ONE background: ratio 3 and tau^2 = 1/20 from the bath
(6,2,1) combined with the scale A_W = 1 from the bath (3,1,2)
pass every value check and reconstruct to (3,1,2) -- a different
bath, asymmetry square 1/5 against 4/5.  A mixed-background
supply silently supplies the wrong bath; the records must carry
a common background tag.

(iii) THE ALL-HEIGHT L TRIPLE FIXES THE TERMS, NOT THE SUM.
Section 11.6.122(iii) required the triple (location, multiplicity,
residue) at every height.  Delivered in full, it fixes every term
residue/location, but a conditionally convergent sum still needs
a summation prescription: with residues r_k = (-1)^(k+1)
(2k - 1)/(2k) at the toy locations (2k - 1)/2 the terms are the
alternating harmonic terms (-1)^(k+1)/k; their natural-order sum
is log 2, while the two-positive-one-negative rearrangement --
the same triple, the same terms -- sums to (3/2) log 2, via the
exact finite identity R_M = H_{4M} - H_{2M}/2 - H_M/2 for the
rearranged partial sums.  The delivery must additionally carry
its summation prescription (or an absolute-convergence flag).

(iv) THE ATTEMPT, RECORDED.  No Rev 48 route supplies any part
of any remainder: the Laurent record kind (11.6.124) carries
spectral-zeta Laurent data for named towers; the propagator
decomposition (11.5.13) is closed-carrier data; the D0 sixth
pass (11.6.125) concerns the identification record.  None states
a racetrack coefficient, gradient or neglected term, a bath
datum of any of the three records, or per-vanishing L data.

No supply is made.  All three remainders stay in supply form.
"""
import copy
from fractions import Fraction as F

import sympy as sp

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ---------------------------------------------------------------- (i)
s, z = sp.symbols("s z", positive=True)
B = s**2 - 2 * s - 2
V = z**2 + B * z
subs_pt = {s: sp.Integer(1), z: sp.Rational(3, 2)}
check(sp.simplify(sp.diff(V, s).subs(subs_pt)) == 0, "base s-gradient 0")
check(sp.simplify(sp.diff(V, z).subs(subs_pt)) == 0, "base z-gradient 0")
Hsz = sp.Matrix([[sp.simplify(sp.diff(V, s, 2).subs(subs_pt)),
                  sp.simplify(sp.diff(sp.diff(V, s), z).subs(subs_pt))],
                 [sp.simplify(sp.diff(sp.diff(V, z), s).subs(subs_pt)),
                  sp.simplify(sp.diff(V, z, 2).subs(subs_pt))]])
check(Hsz == sp.Matrix([[3, 0], [0, 2]]), "(s,z) Hessian diag(3, 2) (11.6.122)")

g = sp.Integer(3)
N = -g * (s - 1)
check(sp.simplify(sp.diff(N, s, 2)) == 0 and sp.simplify(sp.diff(N, z)) == 0,
      "neglected term N = -3(s-1): Hessian shift is exactly the zero matrix")
check(sp.simplify(sp.diff(N, s)) == -3,
      "but its gradient shift is -3, not zero")
Vn = V + N
# stationarity in z forces z = -B/2
zsol = sp.solve(sp.diff(Vn, z), z)
check(zsol == [-B / 2], "z-stationarity forces z = -B/2")
env = sp.expand(sp.diff(Vn, s).subs(z, -B / 2))
check(sp.factor(env) == (s - 1) * (-s**2 + 2 * s + 2) - 3 or
      sp.simplify(env - ((s - 1) * (-s**2 + 2 * s + 2) - 3)) == 0,
      "s-stationarity on the envelope: (s-1)(-s^2+2s+2) = 3 required")
f = (s - 1) * (-s**2 + 2 * s + 2)
check(sp.factor(sp.diff(f, s)) == -3 * s * (s - 2),
      "envelope derivative is -3s(s-2): increasing on (0,2), decreasing after")
check(sp.simplify(f.subs(s, 2)) == 2, "envelope maximum on s>0 is f(2) = 2")
check(sp.simplify(f.subs(s, 0)) == -2, "envelope value at s=0 is -2")
for sv in [sp.Rational(1, 2), sp.Integer(1), sp.Rational(3, 2), sp.Integer(2),
           sp.Rational(5, 2), sp.Integer(3), sp.Integer(5)]:
    check(f.subs(s, sv) < 3, f"envelope at s={sv} is below 3")
check(2 < 3, "maximum 2 < required 3: NO joint stationary point on s > 0")
# contrast: with no neglected term the envelope equation is f = 0, solved at s=1
check(sp.simplify(f.subs(s, 1)) == 0, "unperturbed envelope f(1) = 0 (joint point)")
# and a spectrally bounded Hessian shift (11.6.122) is a different axis entirely:
S = sp.Matrix([[sp.Rational(-1), sp.Rational(3, 2)],
               [sp.Rational(3, 2), sp.Rational(-1)]])
check(sorted(S.eigenvals().keys(), key=lambda t: float(t)) ==
      [sp.Rational(-5, 2), sp.Rational(1, 2)],
      "11.6.122 shift spectrum {-5/2, 1/2} re-verified (Hessian axis)")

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
          "three supplies reconstruct the constant bath uniquely")
    check(split2 >= (AK - AW) ** 2, "consistency condition split2 >= (AK-AW)^2")
check(reconstruct(3, F(1, 20), 2)[2] == 1, "bath (6,2,1): c^2 = 1")
check(reconstruct(3, F(1, 20), 1)[2] == 4, "bath (3,1,2): c^2 = 4")
# inconsistency is detectable: a scale too large for the splitting
AKx, AWx, c2x, _ = reconstruct(3, F(1, 20), 3)
check(c2x < 0, "ratio 3, tau^2 1/20, scale 3: c^2 < 0 -- inconsistent supply")
# mixed background: value checks pass, the reconstructed bath is the WRONG one
AKm, AWm, c2m, _ = reconstruct(a["ratio"], a["tau2"], b["AW"])
mixed = bath(AKm, AWm, 2)
check(mixed["ratio"] == a["ratio"] and mixed["tau2"] == a["tau2"],
      "mixed supply passes the ratio and timescale value checks")
check(mixed["AW"] == b["AW"] == 1, "mixed supply carries the other bath's scale")
check((AKm, AWm) == (F(3), F(1)) and (a["AK"], a["AW"]) == (F(6), F(2)),
      "mixed supply reconstructs to (3,1,.) -- not the source bath (6,2,.)")
check(mixed["asym2"] == F(1, 5) and a["asym2"] == F(4, 5)
      and mixed["asym2"] != a["asym2"],
      "asymmetry silently changes 4/5 -> 1/5 under background mixing")

# ---------------------------------------------------------------- (iii)
def Hfrac(n):
    return sum(F(1, k) for k in range(1, n + 1))


locs = [F(2 * k - 1, 2) for k in range(1, 65)]
res = [F((-1) ** (k + 1) * (2 * k - 1), 2 * k) for k in range(1, 65)]
terms = [res[k] / locs[k] for k in range(64)]
check(all(terms[k] == F((-1) ** (k + 2), k + 1) for k in range(64)),
      "triple terms are exactly the alternating harmonic terms (-1)^(k+1)/k")
# natural-order partial sums: A_{2M} = H_{2M} - H_M ... exact finite identity
for M in [1, 2, 3, 4, 6, 8]:
    A2M = sum(terms[:2 * M])
    check(A2M == sum(F((-1) ** (k + 1), k) for k in range(1, 2 * M + 1)),
          "natural partial sum is the alternating harmonic partial sum")
    check(A2M == Hfrac(2 * M) - Hfrac(M),
          "natural partial identity A_2M = H_2M - H_M")
# rearranged partial sums over M blocks: R_M = H_{4M} - H_{2M}/2 - H_M/2
for M in [1, 2, 3, 4, 6, 8]:
    RM = F(0)
    for m in range(M):
        RM += F(1, 4 * m + 1) + F(1, 4 * m + 3) - F(1, 2 * m + 2)
    check(RM == Hfrac(4 * M) - Hfrac(2 * M) / 2 - Hfrac(M) / 2,
          f"rearranged partial identity R_M = H_4M - H_2M/2 - H_M/2 (M={M})")
    # the rearrangement uses exactly the same terms, reordered: its
    # positive terms are the odd-index terms up to 4M-1 and its
    # negative terms are the even-index terms up to 2M, each once
    pos = sorted(4 * m + d for m in range(M) for d in (1, 3))
    neg = sorted(2 * m + 2 for m in range(M))
    check(pos == [k for k in range(1, 4 * M) if k % 2 == 1]
          and neg == [k for k in range(2, 2 * M + 1) if k % 2 == 0],
          "rearrangement permutes the same alternating-harmonic terms")
# the two sums: natural log 2 (sympy), rearranged 3 log 2 / 2 (harmonic limit)
kk = sp.symbols("kk", integer=True, positive=True)
check(sp.Sum((-1) ** (kk + 1) / kk, (kk, 1, sp.oo)).doit() == sp.log(2),
      "natural-order sum is log 2")
Mm = sp.symbols("Mm", positive=True)
lim = sp.limit(sp.harmonic(4 * Mm) - sp.harmonic(2 * Mm) / 2
               - sp.harmonic(Mm) / 2, Mm, sp.oo)
check(sp.simplify(lim - sp.Rational(3, 2) * sp.log(2)) == 0,
      "rearranged sum is (3/2) log 2")
check(sp.simplify(sp.Rational(3, 2) * sp.log(2) - sp.log(2)) ==
      sp.log(2) / 2, "the two prescriptions differ by exactly (log 2)/2")
# absolute convergence fails, so the prescription is load-bearing
check(sum(abs(t) for t in terms[:32]) == Hfrac(32),
      "absolute partial sums are the harmonic numbers: not absolutely convergent")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev48-v1",
    "status": "supply-remainders-fourth-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound-and-gradient-bound",
    "entrywise_margin_control_sufficient": False,
    "matrix_level_hessian_bound_alone_sufficient": False,
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "bath_three_supplies_sufficient_in_constant_class": True,
    "bath_supplies_must_be_co_background": True,
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "l_record_all_height_delivery_must_carry": "summation-prescription",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "laurent_record_supplies_remainder": False,
    "propagator_decomposition_supplies_remainder": False,
    "d0_sixth_pass_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["laurent_record_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["propagator_decomposition_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["d0_sixth_pass_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["entrywise_margin_control_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["matrix_level_hessian_bound_alone_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system-and-matrix-level-bound"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_joint_supply_determines_asymmetry"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_third_datum_required"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_three_supplies_sufficient_in_constant_class"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_supplies_must_be_co_background"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_finite_height_delivery_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_all_height_delivery_must_carry"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_delivery_components"] = ["location", "residue"]; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 19, "19 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev48")
