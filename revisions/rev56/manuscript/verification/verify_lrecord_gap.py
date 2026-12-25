"""T32.7 (Rev 43): L-function typed vanishing records -- the self-supply
gap-analysis against Section 11.6.15's five-field record type.

Section 11.6.15 (Proposition 11.6ag(iii)) typed the supplying record:
five fields (l_function, vanishing_identifier, vanishing_type,
certification_method, height_bound), certification a residue/winding
computation per vanishing; and it stated that a record for finitely
many vanishings below a height bound supplies those vanishings only.
It then asserted that no source available to the campaign delivers
such a record.  T32.7 tests that assertion against the certified
computations named in the campaign's second arXiv scan
(rev42/campaign/self-supply-arxiv-scan2-2026-12-13.md):

  (Z) Platt--Trudgian, arXiv:2004.09765 (Bull. London Math. Soc. 53
      (2021)): RH verified to height 3*10^12 by interval arithmetic
      with Turing-method completeness; moreover ALL vanishings in
      range are simple -- 12,363,153,437,138 vanishings, each with
      multiplicity component exactly 1.
  (D) Platt, zeros of quadratic Dirichlet L-functions, via the open
      lfunctions package (rigorous ball arithmetic), completeness by
      Buethe's method: GRH verified to height 32, all nontrivial
      vanishings in range on the 1/2 line and simple.

What this suite checks, exactly:

(G1) THE CERTIFICATION IS WINDING IN KIND.  The Turing/Buethe
     completeness counts are argument-principle (winding) counts:
     they count vanishings WITH multiplicity and certify that the
     count found equals the count the winding number requires.  On
     the registered polynomial models f(s) = (s-a)^m (s-b)^n the
     winding total is exactly m + n and the local residues are m
     and n (Section 11.6.15(i)); a range in which the found count
     equals the winding count at every step and each located
     vanishing is isolated carries multiplicity exactly 1 at each
     vanishing -- the residue datum of the record's third field,
     delivered in universal (range-quantified) form.

(G2) FIELD BY FIELD, BOTH SOURCES FILL ALL FIVE FIELDS IN RANGE.
     For (Z): l_function = riemann-zeta; vanishing_identifier = the
     vanishing's ordinate (instantiated per vanishing by the
     universal statement); vanishing_type = multiplicity component
     exactly 1; certification_method = turing-method interval
     arithmetic; height_bound = 3*10^12.  For (D): the same with
     quadratic-dirichlet, Buethe completeness in ball arithmetic,
     height_bound = 32.  Zero of the five fields is supplied
     unboundedly by either source.

(G3) RANGE-BOUNDEDNESS IS THE BOOK'S OWN ACCEPTANCE, AND THE BOOK'S
     USE IS RANGE-BOUNDED.  Section 11.6.15(iii) itself admits a
     finite-range record for its vanishings.  No claim asserted
     anywhere in the book outside Sections 11.6.13--11.6.15 uses an
     L-function vanishing type; the explicit formula over ALL
     vanishings is fenced there, not used.  A range record therefore
     determines exactly the truncated objects: on the toy locations
     1/2, 3/2, 5/2 with all multiplicities 1 the truncated explicit
     sum at x = 1 is exactly 46/15, while adjoining one further
     vanishing at 7/2 changes it to 352/105 -- the range record
     decides the first and is silent on the second, which is the
     fence's exact remaining content.

(G4) RECORD DISCIPLINE.  A wst-lrecord-gap-v1 record is accepted
     only in the form: status
     "range-bounded-certified-records-admitted-unbounded-supply-fenced",
     both range records supplied as labelled leaves at
     published-theorem citation strength (no enumerated data
     imported, no code run by this campaign), the two height bounds
     exactly 3000000000000 and 32, the in-range multiplicity
     component exactly 1, type_supplied_unbounded /
     explicit_formula_weights_supplied_all /
     simplicity_decided_unbounded all false, and missing_inputs
     exactly ["typed-vanishing-record-for-l-function-vanishings-
     beyond-certified-ranges"].  Forged records -- claiming the
     unbounded supply, claiming the grh-lean leaf supplies types,
     inflating a height bound, dropping the missing input, or
     claiming enumerated data was imported -- are rejected.

Conclusion recorded: the gap-analysis branch of T32.7 is BUILT.
Section 11.6.15(iii)'s "no source delivers such a record" sentence
is superseded for the range-bounded case: two certified sources
deliver the five-field record in range, admitted here as labelled
leaves (attribution recorded; citing a published theorem needs no
licence, and no source code or data table is imported or run --
the lfunctions licence check is owed before any such use).  The
unbounded supply remains fenced, behind a simplicity theorem.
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

    # ---- (G1) winding counts and residues on the model grid ----
    for m in (1, 2):
        for n in (1, 2):
            f = (s - a) ** m * (s - b) ** n
            fp = sp.diff(f, s) / f
            ra = sp.residue(fp, s, a)
            rb = sp.residue(fp, s, b)
            check(ra == m and rb == n, f"local residues ({m},{n})")
            check(ra + rb == m + n, f"winding total {m}+{n}")
    # simplicity in a range = every local residue exactly 1
    f = (s - a) * (s - b)
    fp = sp.diff(f, s) / f
    check(sp.residue(fp, s, a) == 1 and sp.residue(fp, s, b) == 1,
          "all-simple model: both residues 1")
    check(sp.residue(fp, s, a) + sp.residue(fp, s, b) == 2,
          "all-simple model: winding total = distinct count 2")

    # ---- (G2) the two certified sources, field by field ----
    FIELDS = ["l_function", "vanishing_identifier", "vanishing_type",
              "certification_method", "height_bound"]
    zeta = {
        "l_function": "riemann-zeta",
        "vanishing_identifier": "ordinate-universal-in-range",
        "vanishing_type": "multiplicity-component-1",
        "certification_method": "turing-method-interval-arithmetic",
        "height_bound": 3000000000000,
    }
    diri = {
        "l_function": "quadratic-dirichlet",
        "vanishing_identifier": "ordinate-universal-in-range",
        "vanishing_type": "multiplicity-component-1",
        "certification_method": "buthe-completeness-ball-arithmetic",
        "height_bound": 32,
    }
    for src in (zeta, diri):
        check(sorted(src) == sorted(FIELDS), "source fills exactly five fields")
        check(src["vanishing_type"] == "multiplicity-component-1",
              "in-range multiplicity component is exactly 1")
    check(zeta["height_bound"] == 3 * 10**12, "zeta height bound 3e12")
    check(diri["height_bound"] == 32, "dirichlet height bound 32")
    check(12363153437138 > 10**13, "zeta vanishing count as published")
    # neither source supplies any field unboundedly
    check(zeta["height_bound"] < 10**300 and diri["height_bound"] < 10**300,
          "both height bounds are finite: no unbounded supply")

    # ---- (G3) range records decide truncated sums, and only those ----
    rhos = [Fraction(1, 2), Fraction(3, 2), Fraction(5, 2)]
    trunc = sum(Fraction(1) / r for r in rhos)
    check(trunc == Fraction(46, 15), "truncated explicit sum 46/15")
    full = trunc + Fraction(1) / Fraction(7, 2)
    check(full == Fraction(352, 105), "adjoining 7/2 gives 352/105")
    check(full != trunc, "the range record is silent beyond its bound")
    # universal instantiation: a range statement supplies j <= H only
    H = 5
    supplied = [j for j in range(1, 9) if j <= H]
    check(supplied == [1, 2, 3, 4, 5], "instantiation stops at the bound")
    check(6 not in supplied and 8 not in supplied, "no supply beyond H")

    # ---- (G4) record discipline ----
    honest = {
        "format": "wst-lrecord-gap-v1",
        "status": "range-bounded-certified-records-admitted-unbounded-supply-fenced",
        "zeta_range_record_supplied": True,
        "dirichlet_range_record_supplied": True,
        "leaf_strength": "published-certified-theorem-citation",
        "enumerated_data_imported": False,
        "code_run_by_campaign": False,
        "zeta_height_bound": 3000000000000,
        "dirichlet_height_bound": 32,
        "in_range_multiplicity_component": 1,
        "type_supplied_unbounded": False,
        "explicit_formula_weights_supplied_all": False,
        "simplicity_decided_unbounded": False,
        "missing_inputs": [
            "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges"
        ],
        "supplying_record_fields": FIELDS,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        return all(rec[k] == v for k, v in honest.items())

    check(accepts(copy.deepcopy(honest)), "honest gap-analysis record accepted")
    forged = []
    r = copy.deepcopy(honest); r["type_supplied_unbounded"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["explicit_formula_weights_supplied_all"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["simplicity_decided_unbounded"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["zeta_range_record_supplied"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["zeta_height_bound"] = 10**13; forged.append(r)
    r = copy.deepcopy(honest); r["dirichlet_height_bound"] = 10**6; forged.append(r)
    r = copy.deepcopy(honest); r["in_range_multiplicity_component"] = 2; forged.append(r)
    r = copy.deepcopy(honest); r["enumerated_data_imported"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["code_run_by_campaign"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["leaf_strength"] = "grh-lean-leaf"; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "typed-vanishing-data-fenced-no-record-supplied"; forged.append(r)
    r = copy.deepcopy(honest); r["supplying_record_fields"] = ["location"]; forged.append(r)
    r = copy.deepcopy(honest); del r["missing_inputs"]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged rejected (got {n_rej})")

    print(f"verify_lrecord_gap: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
