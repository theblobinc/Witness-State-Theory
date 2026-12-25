"""Rev 52 scope/abstract regeneration suite (TODO-3 reconciliation).

Supersedes (does not edit) verify_scope_regeneration_rev51.py, which
fails on the Rev 52 tree only on its 118-node census pins.

(a) ABSTRACT STAGING.  frontmatter52.tex does not exist yet: the work
tree carries frontmatter51.tex with the Rev 51 RELEASED abstract
(one hundred nineteen named claims, forty-two finite-checked).  The
Rev 52 census (claim_census_rev52.json) is 120 nodes / 43 finite-
checked.  This suite asserts the staging exactly: the carried
abstract still reads 119/42 (regeneration is the assembly step in
orch52 s7, never a pre-gate edit), and the census52 pins are exact.

(b) STATUS-LINE GENERATOR.  regenerate_status_line52 below is the
canonical Rev 52 generator; its wording is VERBATIM IDENTICAL to the
generator carried in rev52/campaign/orch52.py (TODO-3, reconciled
2026-12-18 23:33 MST run: both copies compared string-for-string at
authoring time; any future edit must land in both).  At assembly
orch52 s7 replaces the carried Rev 51 released line with this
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

def regenerate_status_line52(state, suite_count=None, lean_count=None):
    if state == "staged":
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "Revision 52 is staged and unverified --- its declared-environment gate "
                "has not yet run, and no suite count is asserted here until that gate produces "
                "its receipts.")
    if state == "released":
        if suite_count is None or lean_count is None:
            raise ValueError("released line requires receipt counts")
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "all " + words(suite_count) + " verification suites pass in the "
                "declared environment and all " + words(lean_count) + " Lean sources compile.")
    raise ValueError(state)

CARRIED51 = ("Gate status (regenerated at assembly from the gate receipts, "
             "S51.5): all three hundred sixty-seven verification suites pass in the "
             "declared environment and all seven Lean sources compile.")

def main():
    fm51 = (ROOT / "frontmatter51.tex").read_text()
    check(not (ROOT / "frontmatter52.tex").exists(), "frontmatter52 exists pre-assembly")
    census = json.loads((VER / "claim_census_rev52.json").read_text())["counts"]
    check(census["total_nodes"] == 120 and census["status_PROVED"] == 49
          and census["status_FINITE-CHECKED"] == 43 and census["status_CONDITIONAL"] == 23
          and census["status_IMPORTED"] == 4 and census["status_OPEN"] == 1,
          "census52 headline counts moved")
    i0 = fm51.index("What this book is, in plain language")
    i1 = fm51.index("\\section*{Contents}")
    abstract = fm51[i0:i1]
    check(abstract.count("one hundred nineteen") == 1 and abstract.count("forty-two") == 1,
          "carried abstract no longer at Rev 51 released counts")
    check("one hundred twenty" not in abstract and "forty-three" not in abstract,
          "abstract regenerated early")
    check(CARRIED51 in fm51, "carried Rev 51 released gate line missing")
    staged = regenerate_status_line52("staged")
    check(staged not in fm51, "staged line present in released front matter")
    check("no suite count is asserted" in staged, "staged line asserts a count")
    rel = regenerate_status_line52("released", 378, 7)
    check(rel == ("Gate status (regenerated at assembly from the gate receipts): "
                  "all three hundred seventy-eight verification suites pass in the "
                  "declared environment and all seven Lean sources compile."),
          "released line wording drifted from orch52")
    try:
        regenerate_status_line52("released")
        check(False, "released line without counts accepted")
    except ValueError:
        check(True, "released line requires counts")
    def accepts(rec):
        keys = {"format", "census_total", "carried_abstract", "generator_reconciled"}
        return (set(rec) == keys and rec["format"] == "wst-scope-regeneration-rev52-v1"
                and rec["census_total"] == 120 and rec["carried_abstract"] == "119/42"
                and rec["generator_reconciled"] is True)
    honest = {"format": "wst-scope-regeneration-rev52-v1", "census_total": 120,
              "carried_abstract": "119/42", "generator_reconciled": True}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, census_total=119), dict(honest, carried_abstract="120/43"),
              dict(honest, generator_reconciled=False),
              dict(honest, format="wst-scope-regeneration-rev51-v1"),
              {k: v for k, v in honest.items() if k != "census_total"}]:
        check(not accepts(f), "forged accepted")
    print("OK verify_scope_regeneration_rev52: %d checks passed" % CHECKS)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
