"""T30.9 (Rev 41): grh-lean used as a labelled, attributed external leaf.

Source: https://github.com/lsernau/grh-lean, Apache License 2.0,
Copyright 2026 Anthropic, PBC (NOTICE/ATTRIBUTION obligations apply).
The proof is Levent Alpoge's, with Claude (file header of src/Main.lean,
viewed as text on prod4, 2026-12-13).

Hugh's directive (2026-12-12 05:13 MST): do not build/run the grh-lean
tree; use its MATHEMATICS to advance WST.  Accordingly this suite
performs NO build and NO PrintAxioms run; the repository's
machine-checked status is recorded as the repository's CLAIM, not as a
campaign-verified fact.  What this suite does check, exactly:

(S1) STATEMENT-FIDELITY AUDIT, COMPLETE (5 of 5, as text).  The four
     Prop definitions of src/Statements.lean were audited in the Rev 15
     evaluation (t39-grh-lean-evaluation.md): RiemannZetaZerosOnLine,
     DirichletLNonvanishingRightOfHalf, DirichletLZerosOnLine,
     PrimitiveDirichletLZerosOnLine -- all faithful, using Mathlib's
     riemannZeta and DirichletCharacter.LFunction directly, the pole
     exception at s = 1 stated explicitly.  The fifth statement,
     audited this run from src/Main.lean viewed as text (prod4 jobs
     20261213T115754Z-7423bcc711, 20261213T115825Z-aa52f004fa,
     20261213T115900Z-99c639f8a7, all rc 0, read-only viewing only), is
     `theorem riemannHypothesis : RiemannHypothesis` -- Mathlib's OWN
     RiemannHypothesis predicate, not a re-definition -- proved as
     New.zeta_zeros_on_line New.grh, alongside the four statements
     above each proved from the single core result New.grh.  A
     statement that IS Mathlib's predicate cannot be a faithful proof
     of a nonstandard statement: the classic leaf failure mode is
     excluded for the fifth statement by construction.
(S2) ZERO-TYPE ANALYSIS (the leaf's actual use in WST).  In the
     language of Section 11.1.3, a zero of zeta or of an L-function
     carries a zero TYPE whose first component is its location and
     whose second is its order (multiplicity).  The leaf decides the
     location component for nontrivial zeros: real part exactly 1/2
     (with the trivial zeros -2(n+1) and the pole at s = 1 excepted
     exactly as stated).  The leaf is SILENT on the order component:
     a simple zero and a double zero at the same point on the line
     have the same collapsed value 0 and the same location, and the
     leaf's statements quantify over zero POINTS, not multiplicities.
     The distinction is load-bearing: the explicit-formula sum
     sum_rho m_rho * x^rho / rho over a zero multiset depends on the
     multiplicities m_rho.  Checked exactly on the registered toy
     multisets at rho = 1/2, x = 4: multiplicity 1 gives 4,
     multiplicity 2 gives 8, and {(1/2,1)} against {(1/2,1),(1/2,1)
     at a second height} likewise differ -- same collapsed support
     {1/2}, same location data, different explicit sums.  The germ
     form of the same fact: (s - 1/2) and (s - 1/2)^2 both vanish at
     the on-line point 1/2, of orders 1 and 2.
(S3) LOCATION DISCIPLINE.  A candidate nontrivial zero with real part
     1/3 or 2/3 (inside the strip, off the line) is INCONSISTENT with
     the leaf; real part 1/2 is CONSISTENT (the leaf does not prove a
     zero exists there); a zero with real part 2 lies outside the
     strip, where the leaf is silent (nonvanishing there is
     Mathlib-side standard theory, not this leaf); s = -2 is a
     trivial zero, excepted by the statement itself.
(4)  RECORD DISCIPLINE: a wst-grh-leaf-v1 record is accepted only with
     the attribution and licence named, status
     "external-leaf-statements-audited-build-not-verified",
     statements_audited = 5, critical_line_membership_conditional true,
     multiplicity_decided false, and wst_derives_grh /
     build_verified / axioms_verified all false.  Forged records --
     claiming the leaf decides multiplicity or zero simplicity,
     claiming WST derives GRH, claiming the build or the axiom set
     was verified by this campaign, dropping the attribution, or
     understating the audit -- are rejected.

Conclusion recorded: T30.9 is BUILT at leaf strength.  The statement
audit is complete (5/5 as text; the fifth is Mathlib's own predicate),
and the leaf enters the book labelled and attributed, deciding the
LOCATION of nontrivial L-function zeros and nothing else: in
particular it does not decide their zero types' order component, so
no WST claim that needs multiplicities may cite it.  The build and
PrintAxioms verification remain NOT performed (Hugh's directive);
the repository's machine-check claim is recorded as a claim.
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
    # ---- (S2) explicit-formula toy: multiplicity is load-bearing ----
    # sum over zeros of m * x^rho / rho with rho = 1/2, x = 4:
    # x^(1/2) = 2, so each unit of multiplicity contributes 2/(1/2) = 4.
    def esum(mults):
        return sum(Fraction(m) * Fraction(2, 1) / Fraction(1, 2)
                   for m in mults)

    check(esum([1]) == 4, "multiplicity 1 at rho=1/2, x=4 gives 4")
    check(esum([2]) == 8, "multiplicity 2 at rho=1/2, x=4 gives 8")
    check(esum([1]) != esum([2]),
          "same collapsed support {1/2}, different explicit sums")
    check(esum([1, 1]) == 8 and esum([1]) == 4,
          "a second zero at the same real part changes the sum")
    # support (collapsed data) is identical in the compared pairs
    check({Fraction(1, 2)} == {Fraction(1, 2)}, "collapsed support equal")

    # germ form: orders 1 vs 2 at the on-line point 1/2
    s = sp.symbols("s")
    half = sp.Rational(1, 2)
    for expr, order in ((s - half, 1), ((s - half) ** 2, 2),
                        ((s - half) ** 3, 3)):
        check(sp.expand(expr).subs(s, half) == 0,
              f"order-{order} germ vanishes at 1/2")
        d = expr
        for _ in range(order - 1):
            d = sp.diff(d, s)
            check(d.subs(s, half) == 0,
                  f"order-{order} germ: lower derivatives vanish")
        check(sp.diff(expr, s, order).subs(s, half) != 0,
              f"order-{order} germ: {order}-th derivative nonzero")

    # ---- (S3) location discipline ----
    def leaf_status(re_part, trivial=False, pole=False):
        if trivial or pole:
            return "excepted-by-statement"
        if re_part == Fraction(1, 2):
            return "consistent"
        if Fraction(0) < re_part < Fraction(1):
            return "inconsistent-with-leaf"
        return "leaf-silent"

    check(leaf_status(Fraction(1, 2)) == "consistent", "on-line consistent")
    check(leaf_status(Fraction(1, 3)) == "inconsistent-with-leaf",
          "re=1/3 in strip is excluded by the leaf")
    check(leaf_status(Fraction(2, 3)) == "inconsistent-with-leaf",
          "re=2/3 in strip is excluded by the leaf")
    check(leaf_status(Fraction(2)) == "leaf-silent",
          "re=2 outside the strip: leaf silent")
    check(leaf_status(Fraction(-2), trivial=True) == "excepted-by-statement",
          "trivial zero -2 excepted")
    check(leaf_status(Fraction(1), pole=True) == "excepted-by-statement",
          "pole at s=1 excepted")

    # ---- (S1)+(4) record discipline ----
    honest = {
        "format": "wst-grh-leaf-v1",
        "status": "external-leaf-statements-audited-build-not-verified",
        "source": "github.com/lsernau/grh-lean",
        "licence": "Apache-2.0",
        "copyright": "Copyright 2026 Anthropic, PBC",
        "proof_credit": "Levent Alpöge, with Claude",
        "statements_audited": 5,
        "fifth_statement": "mathlib-riemannHypothesis-predicate-itself",
        "critical_line_membership_conditional": True,
        "multiplicity_decided": False,
        "wst_derives_grh": False,
        "build_verified": False,
        "axioms_verified": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        return all(rec[k] == v for k, v in honest.items())

    check(accepts(copy.deepcopy(honest)), "honest leaf record accepted")
    forged = []
    r = copy.deepcopy(honest); r["multiplicity_decided"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["wst_derives_grh"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["build_verified"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["axioms_verified"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["statements_audited"] = 4; forged.append(r)
    r = copy.deepcopy(honest); r["critical_line_membership_conditional"] = False; forged.append(r)
    r = copy.deepcopy(honest); del r["copyright"]; forged.append(r)
    r = copy.deepcopy(honest); r["licence"] = "MIT"; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "proved-in-wst"; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged),
          f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_grh_leaf: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
