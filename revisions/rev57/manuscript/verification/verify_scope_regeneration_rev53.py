"""Rev 53 scope/abstract regeneration suite.

Supersedes (does not edit) verify_scope_regeneration_rev52.py, which
fails on the Rev 53 tree only on its pre-assembly staging pin
("frontmatter52 exists pre-assembly" -- frontmatter52.tex was created
at Rev 52 assembly and carried with the Rev 52 RELEASED abstract).

(a) ABSTRACT STAGING.  frontmatter53.tex does not exist yet: the work
tree carries frontmatter52.tex with the Rev 52 RELEASED abstract
(one hundred twenty named claims, forty-three finite-checked).  The
Rev 53 merged census (claim_census_rev53.json) is 129 nodes /
51 finite-checked.  This suite asserts the staging exactly: the
carried abstract still reads 120/43 (regeneration is the Rev 53
assembly step, never a pre-gate edit), and the census53 pins are
exact.

(b) STATUS-LINE GENERATOR.  regenerate_status_line53 below is the
canonical Rev 53 generator, defined here first; the Rev 53 assembly
orchestrator must copy it verbatim (the Rev 52 pattern: orch52 s7
carried the reconciled copy of the Rev 52 generator).  At assembly
the orchestrator replaces the carried Rev 52 released line with this
generator's released line for the gate's effective count and 7 Lean
sources; the staged line asserts no count.

Code layer: plain 0 under the declared code-layer exemption.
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

def regenerate_status_line53(state, suite_count=None, lean_count=None):
    if state == "staged":
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "Revision 53 is staged and unverified --- its declared-environment gate "
                "has not yet run, and no suite count is asserted here until that gate produces "
                "its receipts.")
    if state == "released":
        if suite_count is None or lean_count is None:
            raise ValueError("released line requires receipt counts")
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "all " + words(suite_count) + " verification suites pass in the "
                "declared environment and all " + words(lean_count) + " Lean sources compile.")
    raise ValueError(state)

CARRIED52 = ("Gate status (regenerated at assembly from the gate receipts): "
             "all three hundred seventy-eight verification suites pass in the "
             "declared environment and all seven Lean sources compile.")

def main():
    fm52 = (ROOT / "frontmatter52.tex").read_text()
    check(not (ROOT / "frontmatter53.tex").exists(), "frontmatter53 exists pre-assembly")
    census = json.loads((VER / "claim_census_rev53.json").read_text())["counts"]
    check(census["total_nodes"] == 129 and census["status_PROVED"] == 50
          and census["status_FINITE-CHECKED"] == 51 and census["status_CONDITIONAL"] == 23
          and census["status_IMPORTED"] == 4 and census["status_OPEN"] == 1,
          "census53 headline counts moved")
    i0 = fm52.index("What this book is, in plain language")
    i1 = fm52.index("\\section*{Contents}")
    abstract = fm52[i0:i1]
    check(abstract.count("one hundred twenty") == 1 and abstract.count("forty-three") == 1,
          "carried abstract no longer at Rev 52 released counts")
    check("one hundred twenty-nine" not in abstract and "fifty-one" not in abstract,
          "abstract regenerated early")
    check(CARRIED52 in fm52, "carried Rev 52 released gate line missing")
    staged = regenerate_status_line53("staged")
    check(staged not in fm52, "staged line present in released front matter")
    check("no suite count is asserted" in staged, "staged line asserts a count")
    rel = regenerate_status_line53("released", 392, 7)
    check(rel == ("Gate status (regenerated at assembly from the gate receipts): "
                  "all three hundred ninety-two verification suites pass in the "
                  "declared environment and all seven Lean sources compile."),
          "released line wording drifted")
    try:
        regenerate_status_line53("released")
        check(False, "released line without counts accepted")
    except ValueError:
        check(True, "released line requires counts")
    def accepts(rec):
        keys = {"format", "census_total", "carried_abstract", "generator_canonical"}
        return (set(rec) == keys and rec["format"] == "wst-scope-regeneration-rev53-v1"
                and rec["census_total"] == 129 and rec["carried_abstract"] == "120/43"
                and rec["generator_canonical"] is True)
    honest = {"format": "wst-scope-regeneration-rev53-v1", "census_total": 129,
              "carried_abstract": "120/43", "generator_canonical": True}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, census_total=120), dict(honest, carried_abstract="129/51"),
              dict(honest, generator_canonical=False),
              dict(honest, format="wst-scope-regeneration-rev52-v1"),
              {k: v for k, v in honest.items() if k != "census_total"}]:
        check(not accepts(f), "forged accepted")
    print("OK verify_scope_regeneration_rev53: %d checks passed" % CHECKS)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
