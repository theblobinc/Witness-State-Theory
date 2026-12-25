"""T31.8 (Rev 42), reframed under T31.10: L-function typed vanishing data -- supply attempt and fence.

Section 11.6.13 registered the grh-lean leaf: it decides the LOCATION
component of an L-function vanishing's zero type (real part 1/2 for
the nontrivial vanishings) and is silent on the multiplicity component.
T31.8 asks whether the type data -- the multiplicities m_rho, i.e.
exactly the explicit-formula weights in sum_rho m_rho x^rho / rho --
can be supplied from a source OTHER than that leaf, or must be fenced.

What this suite checks, exactly:

(O1) THE ORDER IS A RESIDUE, NOT A LOCATION.  On polynomial toy models
     f(s) = (s - a)^m (s - b)^n (a = 1/2, b = 3/2), the multiplicity
     at a is the residue of f'/f at a: Res = m, and at b: Res = n,
     for (m, n) in {1,2,3} x {1,2}.  A supplying source must therefore
     output a residue / winding-number (argument-principle) datum per
     zero; a location list carries no such number.

(O2) LOCATION + AGGREGATES DO NOT DETERMINE ORDER.  Two toy zero
     multisets over the same four locations rho = 1/2, 3/2, 5/2, 7/2,
     M1 = (2,1,1,1) and M2 = (1,2,1,1), have the same support, the
     same distinct count (4), and the same simple-zero proportion
     (3/4 of the distinct zeros are simple), yet their toy explicit
     sums at x = 1, sum_j m_j / rho_j, differ exactly:
     562/105 vs 422/105.  So neither the location set, nor the
     distinct count, nor an aggregate simplicity proportion (of the
     kind density / proportion theorems output) identifies which zero
     is double, or the explicit-formula weights.  At rho = 1/2,
     x = 4 the per-unit contribution is exactly 4 (multiplicity 1
     gives 4, multiplicity 2 gives 8, as in Section 11.6.13), and the
     count WITH multiplicity of M1 is 5 against a distinct count of 4.

(O3) WHAT A SUPPLYING RECORD MUST BE.  A typed vanishing record
     is a five-field object: (l_function, vanishing_identifier,
     vanishing_type, certification_method, height_bound), with the
     certification a residue/winding computation, not a citation of
     the location leaf, an aggregate theorem, or a conjecture.  Such
     a record, even if supplied for finitely many zeros below a
     height bound, supplies type data ONLY for those vanishings; the
     explicit formula over all vanishings needs every type.

(O4) RECORD DISCIPLINE.  A wst-lzero-order-v1 record is accepted only
     in the fenced form: status
     "typed-vanishing-data-fenced-no-record-supplied",
     critical_line_membership_decided_by_leaf
     true, and type_supplied / explicit_formula_weights_supplied /
     simplicity_decided all false, missing_inputs exactly
     ["typed-vanishing-record-for-l-function-vanishings"], and
     supplying_record_fields exactly the five fields of (O3).
     Forged records -- claiming the grh-lean leaf supplies order,
     claiming an aggregate proportion or a conjecture supplies
     per-zero order, claiming a finite-height table supplies all
     zeros, or dropping the missing input -- are rejected.

Conclusion recorded: T31.8 is closed by the FENCE branch.  No source
available to this campaign supplies the typed vanishing record:
the grh-lean leaf is a location theorem (Section 11.6.13), aggregate
proportion/density results do not identify per-zero orders (O2), and
simplicity of all zeros is not a proved theorem this book may cite.
The exact missing input is the typed vanishing record of (O3).
No multiplicity, explicit-formula weight, or simplicity claim for any
actual L-function zero is asserted by this suite or by Section
11.6.15.
"""
import copy
from fractions import Fraction

import sympy as sp

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def main():
    s = sp.symbols("s")
    a, b = sp.Rational(1, 2), sp.Rational(3, 2)

    # ---- (O1) multiplicity is the residue of f'/f ----
    for m in (1, 2, 3):
        for n in (1, 2):
            f = (s - a) ** m * (s - b) ** n
            fp = sp.diff(f, s) / f
            check(sp.residue(fp, s, a) == m,
                  f"residue at a recovers m={m} (n={n})")
            check(sp.residue(fp, s, b) == n,
                  f"residue at b recovers n={n} (m={m})")
            # the location data alone (the support {a, b}) is the same
            # for every (m, n): location does not carry the residue.
            check({a, b} == {sp.Rational(1, 2), sp.Rational(3, 2)},
                  "support is (m, n)-independent")

    # ---- (O2) location + aggregates do not determine order ----
    rhos = [Fraction(1, 2), Fraction(3, 2), Fraction(5, 2), Fraction(7, 2)]
    M1 = [2, 1, 1, 1]
    M2 = [1, 2, 1, 1]

    def toy_sum(mults):
        return sum(Fraction(m) / r for m, r in zip(mults, rhos))

    check(toy_sum(M1) == Fraction(562, 105), "M1 toy explicit sum 562/105")
    check(toy_sum(M2) == Fraction(422, 105), "M2 toy explicit sum 422/105")
    check(toy_sum(M1) != toy_sum(M2),
          "same locations, different explicit sums")
    check(len([r for r, m in zip(rhos, M1) if m > 0]) == 4,
          "M1 distinct count 4")
    check(len([r for r, m in zip(rhos, M2) if m > 0]) == 4,
          "M2 distinct count 4")
    check(sum(M1) == 5 and sum(M2) == 5,
          "both multisets have total multiplicity count 5")
    for M in (M1, M2):
        simple = sum(1 for m in M if m == 1)
        check(Fraction(simple, 4) == Fraction(3, 4),
              "both have simple-zero proportion 3/4")
    check(M1[0] != M2[0] and M1[1] != M2[1],
          "the aggregate proportion does not say WHICH zero is double")
    # per-unit contribution at rho = 1/2, x = 4 (Section 11.6.13)
    check(Fraction(1) * 2 / Fraction(1, 2) == 4, "m=1 contributes 4")
    check(Fraction(2) * 2 / Fraction(1, 2) == 8, "m=2 contributes 8")

    # ---- (O4) record discipline ----
    honest = {
        "format": "wst-lvanishing-type-v1",
        "status": "typed-vanishing-data-fenced-no-record-supplied",
        "critical_line_membership_decided_by_leaf": True,
        "type_supplied": False,
        "explicit_formula_weights_supplied": False,
        "simplicity_decided": False,
        "missing_inputs": ["typed-vanishing-record-for-l-function-vanishings"],
        "supplying_record_fields": [
            "l_function", "vanishing_identifier", "vanishing_type",
            "certification_method", "height_bound",
        ],
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        return all(rec[k] == v for k, v in honest.items())

    check(accepts(copy.deepcopy(honest)), "honest fenced record accepted")
    forged = []
    r = copy.deepcopy(honest); r["type_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["explicit_formula_weights_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["simplicity_decided"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["critical_line_membership_decided_by_leaf"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = ["grh-lean-leaf"]; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "type-supplied-by-grh-lean-leaf"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "type-supplied-by-aggregate-proportion"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "type-supplied-by-conjecture"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "type-supplied-by-finite-height-table-for-all-vanishings"; forged.append(r)
    r = copy.deepcopy(honest); r["supplying_record_fields"] = ["location"]; forged.append(r)
    r = copy.deepcopy(honest); del r["missing_inputs"]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_lzero_order_fence: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
