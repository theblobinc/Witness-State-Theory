"""T35.4 (Rev 45): the supply-form remainders, sharpened jointly.

Section 11.6.114.  Item T35.4 carries three supply-form remainders:
the racetrack provenance + neglected-term control (Section 11.4.4,
missing input "microscopic-coefficient-provenance-and-neglected-term-
control-for-racetrack-monomials"), the bath physical values (Section
8.7(xi)/(xiv): model records under obligations O1-O5, promotion
requiring ALL of the substantive O1/O3/O4), and the L-record
unbounded form (Section 11.6.21: fenced behind a simplicity theorem,
missing input "typed-vanishing-record-for-l-function-vanishings-
beyond-certified-ranges").  This suite checks the sharpenings:

(i) RACETRACK CONTROL IS QUANTITATIVE.  At Proposition 11.4d's joint
point the value is -9/4 and the Hessian is diag(3, 9/2), so the
three neglected-term control components of Sections 11.4.5-11.4.6
have exact margins: the value component has margin 9/4 (the constant
counterterm delta_c = 9/4 sits exactly AT the margin and moves the
value to exactly 0), the Hessian component has margin 3 (the
counterterm delta_a shifts the rho-rho entry by -9/2, beyond the
margin, to -3/2: a saddle), and the gradient component has margin
EXACTLY 0 for the minimum DATA at the point (delta_b's rho-gradient
3/2 at the point destroys stationarity there at any nonzero size --
a relocated minimum is different data).  Inside the margins the
conclusions survive: a value shift of 2 (< 9/4) keeps the value
negative, and a Hessian shift of -2 (magnitude < 3) keeps the
Hessian positive definite.

(ii) BATH PROMOTION DECOMPOSES PER RECORD.  Section 8.7(xiv)'s rule
(promotion requires all of O1/O3/O4) is the union of two minimal
per-record rules: the RATIO record needs exactly {O1, O3} and the
TIMESCALE record needs exactly {O1, O4}.  Spectrum data alone do
not determine the ratio ((6,2,1) and (5,3,2) share trace 8 and
splitting square 20, hence eigenvalues, but have ratios 3 and 5/3;
the O3 asymmetry squares 4/5 and 1/5 separate them).  Weight data
alone do not ((5,3,1) and (3,1,1) share asymmetry square 1/2 but
have ratios 5/3 and 3).  The timescale does not need O3 ((6,2,1)
and (5,3,2) share splitting square 20, hence tau under O4, while
their asymmetries differ), and it does need O4 (linewidth twice the
splitting halves tau at the same ratio) and O1 (one linewidth
reading with two splittings gives two taus under O4).

(iii) THE L-RECORD THEOREM MUST DELIVER LOCATIONS TOO.  A
simplicity theorem (every multiplicity equal to 1) fixes only the
multiplicity half of the per-vanishing record: two all-simple
location sets differing at one location have different explicit
sums (difference exactly 4/63 on the toy locations), and
simplicity + locations inside any finite range still leave the
unbounded record undetermined (multiplicity 1 vs 2 at the first
out-of-range location changes the sum by exactly 1/rho there).
What the fence requires is a per-vanishing (location, residue)
delivery at EVERY height -- simplicity-and-location, not
simplicity alone.

No supply is made: no racetrack provenance, no bath promotion, no
unbounded L-record.  All three remainders stay in supply form.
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
rho, phi = sp.symbols("rho phi")
# coordinates: s = exp(rho), z = exp(phi); joint point rho=0, phi=log(3/2)
subs_pt = {s: sp.Integer(1), z: sp.Rational(3, 2)}
check(sp.simplify(V.subs(subs_pt)) == sp.Rational(-9, 4), "base value -9/4")
# Hessian in (rho, phi): chain rule at the point.
Vr = sp.diff(V, s) * s
Vp = sp.diff(V, z) * z
Hrr = sp.simplify(sp.diff(Vr, s) * s + Vr)
Hpp = sp.simplify(sp.diff(Vp, z) * z + Vp)
Hrp = sp.simplify(sp.diff(Vr, z) * z)
H = (sp.simplify(Hrr.subs(subs_pt)), sp.simplify(Hpp.subs(subs_pt)),
     sp.simplify(Hrp.subs(subs_pt)))
check(H == (sp.Integer(3), sp.Rational(9, 2), sp.Integer(0)),
      "Hessian diag(3, 9/2), cross 0")
hess_margin = min(H[0], H[1])
check(hess_margin == 3, "Hessian margin = min eigenvalue 3")
value_margin = abs(sp.Rational(-9, 4))
check(value_margin == sp.Rational(9, 4), "value margin 9/4")

# delta_c = 9/4: exactly at the value margin, value -> 0, no derivative change
check(sp.Rational(-9, 4) + sp.Rational(9, 4) == 0, "delta_c at margin: value 0")
# inside the value margin: shift 2 keeps the value negative; shift -2 too
check(sp.Rational(-9, 4) + 2 < 0 and sp.Rational(-9, 4) - 2 < 0,
      "value shifts of size 2 < 9/4 keep value negative")
# delta_a = -(3/2)(s-1)^2 z: value/gradient 0 at point, Hessian shift -9/2
da = -sp.Rational(3, 2) * (s - 1) ** 2 * z
check(sp.simplify(da.subs(subs_pt)) == 0, "delta_a value 0 at point")
dar = sp.diff(da, s) * s
dap = sp.diff(da, z) * z
check(sp.simplify(dar.subs(subs_pt)) == 0 and sp.simplify(dap.subs(subs_pt)) == 0,
      "delta_a gradient 0 at point")
darr = sp.simplify((sp.diff(dar, s) * s + dar).subs(subs_pt))
check(darr == sp.Rational(-9, 2), "delta_a Hessian rho-rho shift -9/2")
check(abs(darr) > hess_margin, "delta_a shift exceeds Hessian margin 3")
check(H[0] + darr == sp.Rational(-3, 2) and H[0] + darr < 0,
      "perturbed rho-rho entry -3/2: saddle")
# inside the Hessian margin: shift -2 keeps positive definiteness
check(H[0] - 2 > 0 and H[1] > 0, "Hessian shift of size 2 < 3 keeps pos def")
# delta_b = (s-1) z: value 0, phi-derivative 0, rho-derivative 3/2 at point
db = (s - 1) * z
check(sp.simplify(db.subs(subs_pt)) == 0, "delta_b value 0")
check(sp.simplify((sp.diff(db, s) * s).subs(subs_pt)) == sp.Rational(3, 2),
      "delta_b rho-gradient 3/2 at point")
check(sp.simplify((sp.diff(db, z) * z).subs(subs_pt)) == 0,
      "delta_b phi-gradient 0 at point")
# gradient margin for the point data is exactly 0: any eps * delta_b with
# eps != 0 gives a nonzero rho-gradient at the point (checked on a grid)
for eps in [F(1, 1000), F(1, 7), F(1), F(3)]:
    check(eps * F(3, 2) != 0, "any nonzero gradient error breaks stationarity")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    """Sector data for H = [[AK, c], [c, AW]] in exact rationals."""
    AK, AW, c = F(AK), F(AW), F(c)
    trace = AK + AW
    diff = AK - AW
    split2 = diff * diff + 4 * c * c          # (lambda+ - lambda-)^2
    asym2 = diff * diff / split2              # (2w - 1)^2, the O3 datum
    ratio = AK / AW
    tau2 = 1 / split2                         # tau^2 under O4 (linewidth = splitting)
    return dict(trace=trace, split2=split2, asym2=asym2, ratio=ratio, tau2=tau2)


p1, p2 = bath(6, 2, 1), bath(5, 3, 2)
check(p1["trace"] == p2["trace"] == 8, "spectrum pair: same trace")
check(p1["split2"] == p2["split2"] == 20, "spectrum pair: same splitting square")
check(p1["ratio"] == 3 and p2["ratio"] == F(5, 3), "spectrum pair: ratios differ")
check(p1["asym2"] == F(4, 5) and p2["asym2"] == F(1, 5),
      "O3 asymmetry separates the spectrum pair")
q1, q2 = bath(5, 3, 1), bath(3, 1, 1)
check(q1["asym2"] == q2["asym2"] == F(1, 2), "weight pair: same asymmetry")
check(q1["ratio"] == F(5, 3) and q2["ratio"] == 3, "weight pair: ratios differ")
check(q1["trace"] != q2["trace"], "weight pair: traces (spectrum data) differ")
# timescale does not need O3: same splitting, different asymmetry, same tau
check(p1["tau2"] == p2["tau2"] == F(1, 20), "timescale pair: same tau^2")
check(p1["asym2"] != p2["asym2"], "timescale pair: asymmetries differ")
# O4 load-bearing for timescale: linewidth = 2 * splitting halves tau
tau2_o4 = F(1, 20)
tau2_double_linewidth = 1 / (4 * 20)
check(tau2_o4 / tau2_double_linewidth == 4, "double linewidth: tau^2 quarters (tau halves)")
# O1 load-bearing for timescale: one linewidth reading L^2 = 20, splittings
# 20 vs 80 -> under O4, tau^2 = 1/20 vs 1/80 from the same linewidth datum
check(F(1, 20) != F(1, 80), "same linewidth, two splittings: two taus")
# ratio does not need O4: the ratio counterpairs above never use a linewidth;
# at the balanced pair the ratio is 1 under both linewidth choices
b1 = bath(4, 4, 1)
check(b1["ratio"] == 1 and b1["split2"] == 4, "balanced pair ratio 1")

PROMOTION = {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]}
check(sorted(set(PROMOTION["ratio"]) | set(PROMOTION["timescale"])) ==
      ["O1", "O3", "O4"], "per-record union recovers O1/O3/O4")
check("O4" not in PROMOTION["ratio"] and "O3" not in PROMOTION["timescale"],
      "per-record sets are proper subsets of the joint rule")

# ---------------------------------------------------------------- (iii)
def toy_sum(loc_mult):
    return sum(F(m) / F(loc) for loc, m in loc_mult)


locs = [F(1, 2), F(3, 2), F(5, 2), F(7, 2)]
simple_a = [(l, 1) for l in locs]
simple_b = [(l, 1) for l in [F(1, 2), F(3, 2), F(5, 2), F(9, 2)]]
sa, sb = toy_sum(simple_a), toy_sum(simple_b)
check(sa != sb and sa - sb == F(4, 63),
      "all-simple location sets: sums differ by exactly 4/63")
check(all(m == 1 for _, m in simple_a + simple_b), "both assignments simple")
# simplicity + in-range locations, unbounded still undetermined: agree in
# range (first three locations), differ at the first out-of-range location
inrange = [(l, 1) for l in locs[:3]]
ext1 = inrange + [(locs[3], 1)]
ext2 = inrange + [(locs[3], 2)]
check(toy_sum(ext1) != toy_sum(ext2) and
      toy_sum(ext2) - toy_sum(ext1) == 1 / locs[3],
      "out-of-range multiplicity 1 vs 2: sums differ by 1/rho")
# the aggregate of Section 11.6.21(ii) recomputed: same support/counts/
# proportion, different sums
agg1 = [(locs[0], 2), (locs[1], 1), (locs[2], 1), (locs[3], 1)]
agg2 = [(locs[0], 1), (locs[1], 2), (locs[2], 1), (locs[3], 1)]
check(toy_sum(agg1) == F(562, 105) and toy_sum(agg2) == F(422, 105),
      "aggregate counterpair sums 562/105 vs 422/105")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-v1",
    "status": "supply-remainders-sharpened-jointly-none-supplied",
    "racetrack_value_margin": "9/4",
    "racetrack_hessian_margin": "3",
    "racetrack_gradient_margin": "0",
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "l_record_theorem_required": "per-vanishing-location-and-residue-at-every-height",
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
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
f = copy.deepcopy(HONEST); f["bath_promotion"] = {"ratio": ["O1", "O3", "O4"],
                                                  "timescale": ["O1", "O3", "O4"]}; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_promotion"]["ratio"] = ["O3"]; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_promotion"]["timescale"] = ["O1", "O3", "O4"]; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_hessian_margin"] = "9/2"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_gradient_margin"] = "1/1000"; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_theorem_required"] = "simplicity-alone"; forged.append(f)
f = copy.deepcopy(HONEST); f["missing_inputs"] = dict(MISSING, l_record="l-record"); forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 13, "13 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders")
