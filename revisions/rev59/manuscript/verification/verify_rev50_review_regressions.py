"""Rev 50 external-review regressions: the sixteen probes of
the independent Rev 50 technical review (18 December 2026),
adapted from the reviewer's WST_Rev50_probes.py into house
suite form, plus the decode-back extension for the review's
Section 3 defect class.

The review's probes fall in three groups, kept here:

(I) MATHEMATICAL EXAMPLES.  The counterexamples that decide
    the review's two logical findings, stated as positive
    checks: at Proposition 11.1b's anchor a failed
    intermediate step coexists with a forced root type
    (f = x against g = -x + x^2 and g = -x + x^3: the
    intermediate types differ, the root type is (1, 1) for
    both); Definition 11.1's order attribution identifies
    the products (2x)(3x^2) and (6x)(x^2) while their full
    factor types differ; the Laurent pair of Propositions
    11.6en/11.6eo (pure tower 2, 4, 8 against the modified
    head 8/3, 3, 6, common tail from 16) shares the residue,
    the finite part and zeta(1) = 1 while exactly one of
    the two lies in the registered family, and one further
    exact field (the second reciprocal moment) separates
    this pair only; the Section 11.6.132 spectral bracket
    by rational enclosure at twelve exact terms; the
    three-node counts of Propositions 11.3i/11.3q (distinct
    column sums (1, 3, 4) give fibre 6, the generic
    factorial value; repeated sums (1, 3, 3) give fibre
    12, the multiplicity correction); and the two saved
    witnesses still verify.

(II) DISPLAY CONSISTENCY, Sections 11.6.132-135 read from
    the Chapter 11 Markdown source itself.  The renderer
    of Definition 11.12 round-trips the review's value
    list, and render/parse agree on the review's corrected
    table (10, 50, 60, 100, 101, 250, 1000, 2370 render as
    A, 4A, 5A, 9A, A1, 24A, 99A, 236A).  Section 11.6.134's
    two displayed numerals decode to the values its
    mathematics requires (the gradient word gives -162;
    the tail-constant word gives C/25 = 4).  The
    decode-back extension then audits every own-notation
    numeral the four sections display: the reciprocal
    denominators A, 1A, 4A, 9A, 19A decode to 10, 20, 50,
    100, 200 in increasing order (the review found this
    inequality printed reversed); the tail-bound word 99A
    decodes to 1000; the precision word of Section
    11.6.132 (the digits at which its suite checks)
    decodes to 50, matching that suite's dps; its
    termwise-comparison word (the first heights) decodes
    to 60, matching the extended Laurent suite's
    range(1, 61); the computed degrees 8, 9, A decode with
    A = 10; and none of the mis-formed words the review
    tabulated (1AA, 1A1, 25A, 1AAA, 237A, 6A) stands
    anywhere in the four sections.

(III) CHECKER REQUIREMENTS.  The repaired behaviours the
    review's probes demand: the defined zero quotient and
    the removable case survive while the undefined
    quotient (zero over zero) raises; the general-graph
    checker rejects one observable name bound to disjoint
    intervals (the Y-to-F renaming); the extended Laurent
    checker rejects a sibling record's substituted
    regular value and any non-finite residue or regular
    value; and the D0 application checker requires the
    branch flags to be the Boolean False, not None.

Honest status: this suite is a regression record for the
review's findings.  It supplies no record, determines no
spectrum and closes no frontier; the mathematical
examples are the review's, re-verified here against the
repaired checkers and the corrected display.
"""
import json
import re
from fractions import Fraction as F
from pathlib import Path
import chapter11_splice

from verify_zero_types import P, padd, pmul, zero_type, rational_zero_type
from verify_no_collapse import add_type_if_determined
from verify_capstone import check_amplitude
from verify_composed_witness import check_graph
from verify_bundle_completeness import parse, render
from verify_sigma_function_collapse import fibre_sizes
from verify_sigma_collapse_general import W2
import verify_general_graph as graph
import verify_laurent_record_extended as lr
import verify_laurent_d0_application_rev50 as app

HERE = Path(__file__).resolve().parent
WORK = HERE.parent

CHECKS = 0


def check(cond):
    global CHECKS
    CHECKS += 1
    assert cond


def z(p):
    return zero_type(p, F(0))


def section(number):
    md = chapter11_splice.read_chapter11_md(WORK)
    return md.split("## %s " % number, 1)[1].split("\n## ", 1)[0]


def main():
    # ---------- (I) mathematical examples ----------
    # Prop 11.1b: two possible intermediate types, one forced root.
    x = P(0, 1)
    observed = []
    for g in [P(0, -1, 1), P(0, -1, 0, 1)]:
        check(z(g) == (1, -1))
        check(add_type_if_determined(z(x), z(g)) is None)
        y = padd(x, g)
        observed.append(z(y))
        check(z(padd(x, y)) == (1, 1))
    check(observed == [(2, 1), (3, 1)])

    # Def 11.1: order attribution loses the leading coefficients.
    pairs = [(P(0, 2), P(0, 0, 3)), (P(0, 6), P(0, 0, 1))]

    def record(a, b):
        return z(pmul(a, b)), (("A", z(a)[0]), ("B", z(b)[0]))

    check(record(*pairs[0]) == record(*pairs[1]))
    check([z(f) for f in pairs[0]] != [z(f) for f in pairs[1]])

    # Prop 11.6eo: same Laurent pair, opposite family membership.
    p, b = [F(2), F(4), F(8)], [F(8, 3), F(3), F(6)]
    check(len(p) == len(b))
    for head in (p, b):
        check(sum(1 / t for t in head) + F(1, 8) == 1)
    check(b[0].denominator != 1)
    check(sum(1 / t ** 2 for t in p) != sum(1 / t ** 2 for t in b))

    # Sec 11.6.132: spectral bracket by rational enclosure.
    nmax = 12
    tail = F(1, 2 * 3 ** nmax)

    def partial(extra):
        return sum(F(1, 3 ** n + extra(n)) for n in range(1, nmax + 1))

    m = partial(lambda n: n * n + 2 ** n)
    check(partial(lambda n: n ** 6) - m - tail > F(1, 1000))
    check(m - partial(lambda n: n ** 7) - tail > F(1, 1000))

    # Props 11.3i/11.3q: generic fibre 6, repeated-sums fibre 12.
    poles = [F(1, 2), F(3, 4), F(2)]
    bares = [F(0), F(1), F(2)]
    distinct = W2([(0, 1), (1, 3), (1, 4)])
    repeated = W2([(1, 1), (2, 3), (0, 3)])
    check(fibre_sizes(distinct, poles, bares) == (36, 6, [6] * 6))
    check(fibre_sizes(repeated, poles, bares) == (36, 3, [12] * 3))

    # The saved witnesses still verify.
    for fname, checker in [("amplitude_witness.json", check_amplitude),
                           ("composed_rate_witness.json", check_graph)]:
        check(checker(json.loads((HERE / fname).read_text())))

    # ---------- (II) display consistency ----------
    sec134 = section("11.6.134").replace(r"\mathrm{A}", "A")
    for n in [10, 20, 50, 60, 100, 101, 200, 250, 1000, 2370]:
        check(parse(render(n)) == n)
    for n, word in [(10, "A"), (50, "4A"), (60, "5A"), (100, "9A"),
                    (101, "A1"), (250, "24A"), (1000, "99A"),
                    (2370, "236A")]:
        check(render(n) == word)
        check(parse(word) == n)
    word = re.search(r"reaches \$-162\$ at \$s = ([1-9A]+)\$",
                     sec134)[1]
    check(-2 * (parse(word) - 1) ** 2 == -162)
    word = re.search(r"and \$4\$ for \$C = ([1-9A]+)\$", sec134)[1]
    check(F(parse(word), 25) == F(4))

    # Decode-back extension over Sections 11.6.132-135.
    block = ""
    for number in ["11.6.132", "11.6.133", "11.6.134", "11.6.135"]:
        block += section(number) + "\n"
    flat = block.replace(r"\mathrm{A}", "A")
    # The reciprocal denominators decode in increasing order.
    span = re.search(r"s = 1/A, 1/1A, 1/4A, 1/9A, 1/19A", flat)
    check(span is not None)
    denoms = [parse(w) for w in ["A", "1A", "4A", "9A", "19A"]]
    check(denoms == [10, 20, 50, 100, 200])
    check(all(denoms[i] < denoms[i + 1] for i in range(4)))
    check(all(F(1, denoms[i]) > F(1, denoms[i + 1]) for i in range(4)))
    # The tail-bound word decodes to 1000 wherever it stands.
    tails = re.findall(r"1/99A(?![0-9A])", flat)
    check(len(tails) == 3)
    check(parse("99A") == 1000)
    # The precision word of Sec 11.6.132 decodes to its suite's dps.
    word = re.search(r"at ([1-9A]+) digits", flat)[1]
    check(parse(word) == 50)
    check("dps = 50" in (HERE / "verify_laurent_d0_"
                         "application_rev50.py").read_text())
    # The termwise-comparison word decodes to the first 60 heights.
    word = re.search(r"first ([1-9A]+) heights", flat)[1]
    check(parse(word) == 60)
    check("range(1, 61)" in (HERE / "verify_laurent_record_"
                             "extended.py").read_text())
    # The computed degrees run 8, 9, A with A = 10.
    check(re.search(r"degrees \$8\$, \$9\$ and \$A\$", flat)
          is not None)
    check(parse("A") == 10)
    # None of the review's mis-formed words stands in the block.
    tokens = re.findall(r"[1-9A]+", flat)
    for bad in ["1AA", "1A1", "25A", "1AAA", "237A", "6A"]:
        check(bad not in tokens)
    check("5A digits" not in flat)
    check("6A heights" not in flat)

    # ---------- (III) checker requirements ----------
    check(rational_zero_type(P(0), P(0, 1), F(0)) == z(P(0)))
    check(rational_zero_type(P(0, 1), P(0, 1), F(0)) == (0, 1))
    raised = False
    try:
        rational_zero_type(P(0), P(0), F(0))
    except ValueError:
        raised = True
    check(raised)

    r = graph.make_rate_like_graph()
    check(graph.check_general_graph(r))
    r["nodes"][-1]["observable"] = "F"
    r["claim"]["observable"] = "F"
    check(graph._wire_interval(r["claim"]["interval"])[1] < F(17, 16))
    check(not graph.check_general_graph(r))

    r, s = lr.honest_record(2, 140), lr.honest_record(2, 141)
    check(lr.check_extended_record(r))
    check(lr.check_extended_record(s))
    check(r["zeta_at_one"] != s["zeta_at_one"])
    r["zeta_at_one"] = s["zeta_at_one"]
    check(not lr.check_extended_record(r))

    r = lr.honest_record(2, 2)
    r["zeta_at_one"] = "nan"
    check(not lr.check_extended_record(r))
    r = lr.honest_record(2, 2)
    r["residue_value"] = "nan"
    check(not lr.check_extended_record(r))

    r = app.honest_record()
    r["first_branch_taken"] = None
    check(not app.check_application_record(r))

    print(f"CHECKS={CHECKS}")
    print("REV50_REVIEW_REGRESSIONS_OK")


if __name__ == "__main__":
    main()
