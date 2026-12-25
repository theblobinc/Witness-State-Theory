"""T37.4 (Rev 47): the supply-form remainders, third sharpening.

Section 11.6.122.  Item T37.4 (frontier F46.4) carries the three
remainders of Sections 11.6.114 and 11.6.118 once more, now with
Rev 47's three completed items in hand.  This suite checks:

(i) ENTRYWISE MARGIN CONTROL IS INSUFFICIENT, EVEN IN FIXED
COORDINATES.  Section 11.6.118(i) made the racetrack control record
carry its coordinate field.  In (s, z) coordinates at Proposition
11.4d's joint point the Hessian is diag(3, 2), margin 2, but the
neglected-term shift matrix S = [[-1, 3/2], [3/2, -1]] has every
entry of size at most 3/2 < 2 -- it passes any entrywise margin
test -- while H + S = [[2, 3/2], [3/2, 1]] has determinant -1/4:
indefinite, a saddle.  The defect is the cross term, which no
entrywise test sees.  A spectral (matrix-level) bound does see it:
S has eigenvalues 1/2 and -5/2, so |lambda_min(S)| = 5/2 > 2.
Neglected-term control must therefore bound the shift as a matrix,
in named coordinates, not entry by entry.

(ii) THE TWO BATH RECORDS ARE JOINTLY INCOMPLETE.  Sections
11.6.114(ii)/11.6.118(ii) showed the ratio and timescale records
are independent supplies.  They are also jointly incomplete:
(6,2,1) and (3,1,2) share the ratio 3 AND the splitting square 20
(hence the same tau^2 = 1/20), while their asymmetry squares
(A_K - A_W)^2 / split2 are 4/5 and 1/5.  Ratio + timescale together
do not determine the asymmetry observable; a third datum -- an
absolute scale (here A_W = 2 against 1) -- is required.

(iii) NO FINITE-HEIGHT L-RECORD DELIVERY DETERMINES THE SUM.
Section 11.6.118(iii) made the delivery a per-vanishing triple
(location, multiplicity, residue).  For every finite height, two
assignments agreeing on the full triple at every location up to
that height and differing only in the residue at the next location
(1 against 3, multiplicity 1) have explicit sums differing by
exactly 2 / (next location) = 4/(2k+1) on the toy locations
(2k-1)/2.  A finite certificate verifies only a truncation; the
delivery the fence requires is all-height.

(iv) THE ATTEMPT, RECORDED.  No Rev 47 route supplies any part of
any remainder: the sum-exponential obstruction (11.6.120) types
spectral zeta data and names a Laurent datum it does not supply;
the BRST splitting supply (11.5.12) is closed-carrier free-theory
data; the joint-delivery fifth pass (11.6.121) concerns the D0
identification record.  None states a racetrack coefficient or
neglected term, a bath datum of either record (or the scale), or
per-vanishing L data.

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
Hsz = sp.Matrix([[sp.simplify(sp.diff(V, s, 2).subs(subs_pt)),
                  sp.simplify(sp.diff(sp.diff(V, s), z).subs(subs_pt))],
                 [sp.simplify(sp.diff(sp.diff(V, z), s).subs(subs_pt)),
                  sp.simplify(sp.diff(V, z, 2).subs(subs_pt))]])
check(Hsz == sp.Matrix([[3, 0], [0, 2]]), "(s,z) Hessian diag(3, 2)")
margin_sz = 2
check(min(Hsz[0, 0], Hsz[1, 1]) == margin_sz, "(s,z) margin 2 (11.6.118(i))")
Vr = sp.diff(V, s) * s
Vp = sp.diff(V, z) * z
Hrp = (sp.simplify((sp.diff(Vr, s) * s + Vr).subs(subs_pt)),
       sp.simplify((sp.diff(Vp, z) * z + Vp).subs(subs_pt)))
check(Hrp == (sp.Integer(3), sp.Rational(9, 2)),
      "(rho,phi) Hessian diag(3, 9/2) recomputed")
# the entrywise-passing but indefinite shift
S = sp.Matrix([[sp.Rational(-1), sp.Rational(3, 2)],
               [sp.Rational(3, 2), sp.Rational(-1)]])
check(all(abs(S[i, j]) <= sp.Rational(3, 2) for i in range(2) for j in range(2)),
      "every shift entry has size at most 3/2")
check(all(abs(S[i, j]) < margin_sz for i in range(2) for j in range(2)),
      "entrywise margin test PASSES the shift (all entries < 2)")
HS = Hsz + S
check(HS == sp.Matrix([[2, sp.Rational(3, 2)], [sp.Rational(3, 2), 1]]),
      "H + S = [[2, 3/2], [3/2, 1]]")
check(sp.simplify(HS.det()) == sp.Rational(-1, 4),
      "det(H + S) = -1/4 < 0: indefinite, a saddle -- entrywise control fails")
check(not HS.is_positive_definite, "H + S is not positive definite")
# a spectral (matrix-level) bound sees the defect
ev = sorted(S.eigenvals().keys(), key=lambda t: float(t))
check(ev == [sp.Rational(-5, 2), sp.Rational(1, 2)],
      "shift eigenvalues are -5/2 and 1/2")
check(abs(ev[0]) == sp.Rational(5, 2) and abs(ev[0]) > margin_sz,
      "|lambda_min(S)| = 5/2 > 2: the spectral bound REJECTS the shift")
# and a shift inside the spectral bound keeps the conclusion
S2 = sp.Matrix([[-1, 0], [0, -1]])
check(abs(min(S2.eigenvals().keys(), key=lambda t: float(t))) == 1,
      "control shift spectral size 1 < 2")
check((Hsz + S2).is_positive_definite and (Hsz + S2).det() == 2,
      "spectrally controlled shift keeps (s,z) Hessian positive definite")

# ---------------------------------------------------------------- (ii)
def bath(AK, AW, c):
    AK, AW, c = F(AK), F(AW), F(c)
    split2 = (AK - AW) ** 2 + 4 * c * c
    return dict(ratio=AK / AW, split2=split2, tau2=1 / split2,
                asym2=(AK - AW) ** 2 / split2, AW=AW)


a, b = bath(6, 2, 1), bath(3, 1, 2)
check(a["ratio"] == b["ratio"] == 3, "same ratio 3")
check(a["split2"] == b["split2"] == 20, "same splitting square 20")
check(a["tau2"] == b["tau2"] == F(1, 20), "same tau^2 = 1/20")
check(a["asym2"] == F(4, 5) and b["asym2"] == F(1, 5) and a["asym2"] != b["asym2"],
      "asymmetry squares 4/5 vs 1/5: ratio + timescale do not determine asym2")
check(a["AW"] == 2 and b["AW"] == 1 and a["AW"] != b["AW"],
      "the absolute scale A_W (2 vs 1) is the third datum that separates them")
# independence of the two records re-verified (11.6.118(ii))
c1, c2 = bath(3, 1, 1), bath(5, 3, 2)
check(a["ratio"] == c1["ratio"] == 3 and a["tau2"] != c1["tau2"],
      "same ratio, different tau (11.6.118(ii))")
check(a["split2"] == c2["split2"] == 20 and a["ratio"] != c2["ratio"],
      "same tau, different ratio (11.6.118(ii))")
PROMOTION = {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]}
check(sorted(set(PROMOTION["ratio"]) | set(PROMOTION["timescale"])) ==
      ["O1", "O3", "O4"], "per-record union still O1/O3/O4 (11.6.114(ii))")

# ---------------------------------------------------------------- (iii)
def toy_sum(loc_res_mult):
    return sum(F(m) * F(r) / F(loc) for loc, r, m in loc_res_mult)


locs = [F(2 * k - 1, 2) for k in range(1, 7)]  # 1/2 .. 11/2
for k in range(1, 5):
    base = [(l, 1, 1) for l in locs[:k + 1]]
    var = [(l, 1, 1) for l in locs[:k]] + [(locs[k], 3, 1)]
    check([t for t in base[:k]] == [t for t in var[:k]],
          f"assignments agree on the full triple at the first {k} locations")
    check(toy_sum(var) - toy_sum(base) == 2 / locs[k] == F(4, 2 * k + 1),
          f"differing only at location {locs[k]}: sums differ by exactly "
          f"4/{2 * k + 1} -- finite-height delivery k={k} does not "
          "determine the sum")
# the 11.6.118(iii) residue separation at fixed height is subsumed
base4 = [(l, 1, 1) for l in locs[:4]]
res4 = [(l, 1, 1) for l in locs[:3]] + [(locs[3], 2, 1)]
check(toy_sum(res4) - toy_sum(base4) == F(2, 7),
      "residue 1 vs 2 at 7/2: sums differ by 2/7 (11.6.118(iii))")

# ------------------------------------------------------- record discipline
MISSING = {
    "racetrack": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
    "bath_ratio": "physical-bath-ratio-record",
    "bath_timescale": "physical-timescale-record",
    "bath_scale": "physical-bath-absolute-scale-record",
    "l_record": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
}
HONEST = {
    "format": "wst-supply-remainders-rev47-v1",
    "status": "supply-remainders-third-sharpening-none-supplied",
    "racetrack_hessian_margin_rho_phi": "3",
    "racetrack_hessian_margin_s_z": "2",
    "racetrack_control_record_must_carry":
        "coordinate-system-and-matrix-level-bound",
    "entrywise_margin_control_sufficient": False,
    "bath_records_independent": True,
    "bath_promotion": {"ratio": ["O1", "O3"], "timescale": ["O1", "O4"]},
    "bath_joint_supply_determines_asymmetry": False,
    "bath_third_datum_required": "absolute-scale",
    "l_record_delivery_components": ["location", "multiplicity", "residue"],
    "l_record_finite_height_delivery_sufficient": False,
    "missing_inputs": MISSING,
    "racetrack_provenance_supplied": False,
    "neglected_terms_controlled": False,
    "bath_record_promoted": False,
    "l_record_supplied_unbounded": False,
    "simplicity_theorem_proved": False,
    "sumexp_obstruction_supplies_remainder": False,
    "brst_splitting_supplies_remainder": False,
    "joint_delivery_supplies_remainder": False,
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
f = copy.deepcopy(HONEST); f["sumexp_obstruction_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["brst_splitting_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["joint_delivery_supplies_remainder"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["entrywise_margin_control_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["racetrack_control_record_must_carry"] = "coordinate-system"; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_joint_supply_determines_asymmetry"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["bath_third_datum_required"] = "none"; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_finite_height_delivery_sufficient"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["l_record_delivery_components"] = ["location", "residue"]; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "supply-remainders-supplied"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 15, "15 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_supply_remainders_rev47")
