"""S51.5 (Rev 51): plain-language abstract + scope regeneration at release.

(a) ABSTRACT.  frontmatter51.tex carries a plain-language abstract,
"What this book is, in plain language", placed BEFORE the Contents
and the revision-history Scope.  It states, in words a reader
outside the campaign can parse, what is standard string theory
transported, what is new, what is proved, what is finite-checked,
what is conditional, what is imported, and what remains open.
Its census counts are not hand-typed impressions: this suite
reads verification/claim_census_rev51.json (the S51.2 census) and
asserts that the abstract's spelled-out counts equal the census
counts exactly.  The abstract carries no zero digit (witness-layer
prose; its counts are spelled out, as the front matter has always
spelled its suite counts).

(b) SCOPE REGENERATION.  The defect this repairs: Rev 50 shipped
scope text written before its own gate had passed, so the book's
self-description lagged the release.  The standing rule from this
revision: the gate-status sentence in the front matter is
REGENERATED at assembly from the gate receipts, never copied
forward.  This suite defines the canonical status-line generator
(regenerate_status_line): given the gate state and the receipt
counts it emits exactly one sentence; the front matter must carry
the line the generator emits for the CURRENT state.  For Rev 51
at drafting time that state is staged/unverified (no gate receipts
exist yet), so frontmatter51.tex asserts no suite count and no
pass claim -- the Rev 50 line ("all three hundred fifty-one
verification suites pass") must NOT appear in it.  At Rev 51
assembly the generator is rerun with the gate's receipts and the
line is replaced mechanically; a front matter whose line does
not match the generator's output for its claimed state fails
this suite, and with it the gate.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
VER = ROOT / "verification"
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


ONES = ["zero", "one", "two", "three", "four", "five", "six", "seven",
        "eight", "nine", "ten", "eleven", "twelve", "thirteen", "fourteen",
        "fifteen", "sixteen", "seventeen", "eighteen", "nineteen"]
TENS = ["", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy",
        "eighty", "ninety"]


def words(n):
    if n < 20:
        return ONES[n]
    if n < 100:
        return TENS[n // 10] + ("-" + ONES[n % 10] if n % 10 else "")
    if n < 1000:
        r = n % 100
        return ONES[n // 100] + " hundred" + (" " + words(r) if r else "")
    raise ValueError(n)


def regenerate_status_line(state, suite_count=None, lean_count=None):
    """Canonical gate-status sentence, regenerated from receipts."""
    if state == "staged":
        return ("Gate status (regenerated at assembly from the gate receipts, "
                "S51.5): Revision 51 is staged and unverified --- its declared-environment gate "
                "has not yet run, and no suite count is asserted here until that gate produces "
                "its receipts.")
    if state == "released":
        if suite_count is None or lean_count is None:
            raise ValueError("released line requires receipt counts")
        return ("Gate status (regenerated at assembly from the gate receipts, "
                "S51.5): all " + words(suite_count) + " verification suites pass in the "
                "declared environment and all " + words(lean_count) + " Lean sources compile.")
    raise ValueError(state)


def main():
    fm51 = (ROOT / "frontmatter51.tex").read_text()
    fm50 = (ROOT / "frontmatter50.tex").read_text()
    census = json.loads((VER / "claim_census_rev51.json").read_text())
    counts = census["counts"]

    # (a) placement: abstract before Contents before Scope
    i_abs = fm51.index("What this book is, in plain language")
    i_con = fm51.index("\\section*{Contents}")
    i_sco = fm51.index("Scope of the work")
    check(i_abs < i_con < i_sco, "abstract must precede Contents and Scope")
    abstract = fm51[i_abs:i_con]
    check("0" not in abstract, "abstract carries a zero digit")
    for phrase in ["standard string theory", "transported, not new",
                   "proved", "checked exactly on finite cases",
                   "named hypotheses", "imported from named",
                   "open, with its missing input named",
                   "no new law of", "experimental result"]:
        check(phrase in abstract, "abstract missing phrase: " + phrase)
    # census counts, spelled out, equal the S51.2 census exactly
    pairs = [(counts["total_nodes"], "named claims"),
             (counts["status_PROVED"], "are\nproved"),
             (counts["status_FINITE-CHECKED"], "are checked exactly"),
             (counts["status_CONDITIONAL"], "hold only under"),
             (counts["status_IMPORTED"], "are imported"),
             (counts["status_OPEN"], "is open")]
    for n, _ctx in pairs:
        check(words(n) in abstract.replace("\n", " "),
              "abstract count mismatch for " + str(n))
    check(counts["total_nodes"] == 118 and counts["status_PROVED"] == 49
          and counts["status_FINITE-CHECKED"] == 41
          and counts["status_CONDITIONAL"] == 23
          and counts["status_IMPORTED"] == 4
          and counts["status_OPEN"] == 1, "census headline counts moved")

    # (b) regeneration: current state is staged; the line must match
    # the generator for that state, and the stale Rev 50 line is gone
    suite_count = len(list(VER.glob("verify_*.py")))
    lean_count = len(list((ROOT / "formal").glob("*.lean")))
    check(lean_count == 7, "Lean source count moved")
    check(regenerate_status_line("staged") in fm51,
          "frontmatter51 does not carry the regenerated staged line")
    check("three hundred fifty-one" not in fm51,
          "stale Rev 50 suite count copied into frontmatter51")
    check("suites pass in the declared" not in fm51.split("Scope of the work")[1]
          or "Gate status (regenerated" in fm51.split("Scope of the work")[1],
          "unregenerated pass claim in Rev 51 scope")
    check("three hundred fifty-one" in fm50, "Rev 50 front matter changed")
    rel = regenerate_status_line("released", suite_count, lean_count)
    check(words(suite_count) in rel and words(lean_count) in rel,
          "released template does not carry receipt counts")
    check(rel != regenerate_status_line("staged"), "templates must differ")

    # record discipline
    def accepts(rec):
        keys = {"format", "abstract_before_scope", "census_counts_match",
                "status_state", "status_line_regenerated", "stale_line_present"}
        if set(rec) != keys or rec["format"] != "wst-scope-regen-rev51-v1":
            return False
        state_ok = (rec["status_state"] == "staged"
                    or (rec["status_state"] == "released"
                        and (ROOT / "release").exists()))
        return (rec["abstract_before_scope"] is True
                and rec["census_counts_match"] is True
                and state_ok
                and rec["status_line_regenerated"] is True
                and rec["stale_line_present"] is False)

    honest = {"format": "wst-scope-regen-rev51-v1",
              "abstract_before_scope": True, "census_counts_match": True,
              "status_state": "staged", "status_line_regenerated": True,
              "stale_line_present": False}
    check(accepts(honest), "honest record rejected")
    check(not (ROOT / "release").exists(),
          "release tree exists; staged-state record rule must be revisited")
    forged = [dict(honest, abstract_before_scope=False),
              dict(honest, census_counts_match=False),
              dict(honest, status_state="released"),
              dict(honest, status_line_regenerated=False),
              dict(honest, stale_line_present=True),
              dict(honest, format="wst-scope-regen-rev50-v1"),
              {k: v for k, v in honest.items() if k != "stale_line_present"},
              dict(honest, extra=1),
              dict(honest, status_state="unknown")]
    for f in forged:
        check(not accepts(f), "forged record accepted: " + str(f))
    print("SCOPE_REGEN_OK checks=%d suites=%d lean=%d" % (CHECKS, suite_count, lean_count))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
