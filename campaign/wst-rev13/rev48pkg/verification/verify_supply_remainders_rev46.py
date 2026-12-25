"""T36.4 (Rev 46): the supply-form remainders, second sharpening.

Section 11.6.118.  Item T36.4 (frontier F45.4) carries the three
remainders of Section 11.6.114 once more, now with Rev 46's two
completed items in hand.  This suite checks:

(i) THE RACETRACK MARGINS ARE COORDINATE DATA.  At Proposition
11.4d's joint point the Hessian is diag(3, 9/2) in (rho, phi9)
coordinates -- margin 3 -- but diag(3, 2) in (s, z) coordinates
(s = exp(rho), z = exp(phi9)) -- margin 2.  A neglected-term control
record that carries the (rho, phi9) threshold 3 but is checked in
(s, z) coordinates falsely passes a zz shift of -5/2 (inside 3,
beyond 2), which makes the (s, z) Hessian indefinite.  A supply
must therefore carry its coordinate field; the margins of Section
11.6.114(i) are not coordinate-free numbers.

(ii) THE TWO BATH RECORDS ARE INDEPENDENT SUPPLIES.  Section
11.6.114(ii) decomposed promotion per record (ratio on {O1, O3},
timescale on {O1, O4}); neither record's VALUES determine the
other's: (6,2,1) and (3,1,1) share ratio 3 but have splitting
squares 20 and 8, hence tau^2 1/20 against 1/8; (6,2,1) and
(5,3,2) share splitting square 20, hence the same tau^2, but have
ratios 3 and 5/3.  Supplying one bath record supplies neither.

(iii) THE L-RECORD DELIVERY IS A TRIPLE.  Section 11.6.114(iii)
required (location, residue) at every height beside simplicity;
the residue is a third independent component: two assignments on
the same locations, all simple, differing only in the residue at
one location (1 against 2 at 7/2) have explicit sums differing by
exactly 2/7.  Simplicity fixes multiplicity, a location theorem
fixes locations, and neither fixes residues.

(iv) THE ATTEMPT, RECORDED.  Neither Rev 46 route supplies any
remainder: the complex product class (Section 11.6.116) types D0
tower spectra and carries no racetrack coefficient, bath datum or
L-function vanishing; the GSO supply (Section 11.5.11) is a
closed-carrier projection stating none of those data either.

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
check(sp.simplify(V.subs(subs_pt)) == sp.Rational(-9, 4), "base value -9/4")
check(sp.simplify(sp.diff(V, s).subs(subs_pt)) == 0, "(s,z) s-gradient 0")
check(sp.simplify(sp.diff(V, z).subs(subs_pt)) == 0, "(s,z) z-gradient 0")
# (s, z) Hessian at the joint point
Hsz = (sp.simplify(sp.diff(V, s, 2).subs(subs_pt)),
       sp.simplify(sp.diff(V, z, 2).subs(subs_pt)),
       sp.simplify(sp.diff(sp.diff(V, s), z).subs(subs_pt)))
check(Hsz == (sp.Integer(3), sp.Integer(2), sp.Integer(0)),
      "(s,z) Hessian diag(3, 2), cross 0")
margin_sz = min(Hsz[0], Hsz[1])
check(margin_sz == 2, "(s,z) Hessian margin is 2, not 3")
# (rho, phi) Hessian recomputed (Section 11.6.114(i)): diag(3, 9/2)
Vr = sp.diff(V, s) * s
Vp = sp.diff(V, z) * z
Hrp = (sp.simplify((sp.diff(Vr, s) * s + Vr).subs(subs_pt)),
       sp.simplify((sp.diff(Vp, z) * z + Vp).subs(subs_pt)),
       sp.simplify((sp.diff(Vr, z) * z).subs(subs_pt)))
check(Hrp == (sp.Integer(3), sp.Rational(9, 2), sp.Integer(0)),
      "(rho,phi) Hessian diag(3, 9/2), cross 0")
check(min(Hrp[0], Hrp[1]) == 3, "(rho,phi) Hessian margin 3")
check(margin_sz != min(Hrp[0], Hrp[1]), "the margin is coordinate data")
# the false pass: a zz shift of -5/2 is inside the (rho,phi) margin 3
# but beyond the (s,z) margin 2, and it makes the (s,z) Hessian indefinite
shift = sp.Rational(-5, 2)
check(abs(shift) < 3 and abs(shift) > margin_sz,
      "shift -5/2: inside margin 3, beyond margin 2")
check(Hsz[1] + shift == sp.Rational(-1, 2) and Hsz[1] + shift < 0,
      "shifted (s,z) zz entry -1/2: indefinite, a saddle")
# inside the true (s,z) margin the conclusion survives
check(Hsz[1] - 1 > 0 and Hsz[0] > 0, "shift of size 1 < 2 keeps (s,z) pos def")
# the value and gradient margins are coordinate-free by contrast:
# value -9/4 in both systems, stationarity in both systems (checked above)
check(sp.simplify(V.subs(subs_pt)) == sp.Rational(-9, 4),
      "value margin 9/4 is a scalar, coordinate-free")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(ratio=AK / AW, split2=split2, tau2=1 / split2,
                asym2=(AK - AW) ** 2 / split2)


a, b, cc = bath(6, 2, 1), bath(3, 1, 1), bath(5, 3, 2)
check(a["ratio"] == b["ratio"] == 3, "same ratio 3")
check(a["split2"] == 20 and b["split2"] == 8, "splitting squares 20 vs 8")
check(a["tau2"] == F(1, 20) and b["tau2"] == F(1, 8) and a["tau2"] != b["tau2"],
      "same ratio, different tau: ratio supply does not supply timescale")
check(a["split2"] == cc["split2"] == 20 and a["tau2"] == cc["tau2"],
      "same splitting, same tau")
check(a["ratio"] == 3 and cc["ratio"] == F(5, 3) and a["ratio"] != cc["ratio"],
      "same tau, different ratio: timescale supply does not supply ratio")
PROMOTION = {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]}
check(sorted(set(PROMOTION["ratio"]) | set(PROMOTION["timescale"])) ==
      ["O1", "O3", "O4"], "per-record union still O1/O3/O4 (11.6.114(ii))")

# ---------------------------------------------------------------- (iii)
def toy_sum(loc_res_mult):
    return sum(F(m) * F(r) / F(loc) for loc, r, m in loc_res_mult)


locs = [F(1, 2), F(3, 2), F(5, 2), F(7, 2)]
base = [(l, 1, 1) for l in locs]
res_var = [(l, 1, 1) for l in locs[:3]] + [(locs[3], 2, 1)]
sa, sb = toy_sum(base), toy_sum(res_var)
check(all(m == 1 for _, _, m in base + res_var), "both assignments simple")
check([l for l, _, _ in base] == [l for l, _, _ in res_var],
      "same locations")
check(sb - sa == F(2, 7), "residue 1 vs 2 at 7/2: sums differ by exactly 2/7")
check(sa != sb, "locations + simplicity do not determine the sum")
# multiplicity variation at fixed residue is the 11.6.114(iii) separation
mult_var = [(l, 1, 1) for l in locs[:3]] + [(locs[3], 1, 2)]
check(toy_sum(mult_var) - sa == F(2, 7),
      "multiplicity 1 vs 2 at 7/2 (residue 1): sums differ by 2/7")
check(toy_sum(mult_var) == sb,
      "residue and multiplicity enter through the same product: both must be delivered")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev46-v1",
    "status": "supply-remainders-second-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry": "coordinate-system",
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "complex_class_supplies_remainder": False,
    "gso_supply_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["complex_class_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["gso_supply_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_hessian_margin_s_z"] = "3"; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "thresholds-only"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_records_independent"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_delivery_components"] = ["location", "residue"]; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_delivery_components"] = ["location", "multiplicity"]; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 13, "13 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev46")
