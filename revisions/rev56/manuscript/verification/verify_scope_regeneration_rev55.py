"""Rev 55 scope/abstract regeneration suite.

Supersedes (does not edit) verify_scope_regeneration_rev54.py, which
fails on the Rev 55 tree only on its pre-assembly staging pin
("frontmatter54 exists pre-assembly" -- frontmatter54.tex was created
at Rev 54 assembly and carried with the Rev 54 RELEASED abstract).

(a) ABSTRACT STAGING.  frontmatter55.tex does not exist yet: the work
tree carries frontmatter54.tex with the Rev 54 RELEASED abstract
(one hundred thirty-nine named claims, sixty-one finite-checked --
the claim_census_rev54_v2 counts).  This suite asserts the staging
exactly: the carried abstract still reads 139/61 (regeneration is the
Rev 55 assembly step, never a pre-gate edit), and the Rev 55 census
pins are exact: the superseding registration graph
claim_census_rev55_registration.json is 192 nodes / PROVED 51 /
FINITE-CHECKED 111 / CONDITIONAL 23 / IMPORTED 5 / OPEN 2, while the
carried claim_census_rev55.json extraction file still reads the
139-node base counts.

(b) STATUS-LINE GENERATOR.  regenerate_status_line55 below is the
canonical Rev 55 generator, defined here first; the Rev 55 assembly
orchestrator must copy it verbatim (the Rev 53/54 pattern).  At
assembly the orchestrator replaces the carried Rev 54 released line
with this generator's released line for the gate's effective count
and 7 Lean sources; the staged line asserts no count.  The released
line is exercised here at a generator-test count only (440), which is
not a gate count assertion.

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

def regenerate_status_line55(state, suite_count=None, lean_count=None):
    if state == "staged":
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "Revision 55 is staged and unverified --- its declared-environment gate "
                "has not yet run, and no suite count is asserted here until that gate produces "
                "its receipts.")
    if state == "released":
        if suite_count is None or lean_count is None:
            raise ValueError("released line requires receipt counts")
        return ("Gate status (regenerated at assembly from the gate receipts): "
                "all " + words(suite_count) + " verification suites pass in the "
                "declared environment and all " + words(lean_count) + " Lean sources compile.")
    raise ValueError(state)

CARRIED54 = ("Gate status (regenerated at assembly from the gate receipts): "
             "all four hundred ten verification suites pass in the "
             "declared environment and all seven Lean sources compile.")

def main():
    fm54 = (ROOT / "frontmatter54.tex").read_text()
    check(not (ROOT / "frontmatter55.tex").exists(), "frontmatter55 exists pre-assembly")
    reg = json.loads((VER / "claim_census_rev55_registration.json").read_text())["counts"]
    check(reg["total_nodes"] == 192 and reg["status_PROVED"] == 51
          and reg["status_FINITE-CHECKED"] == 111 and reg["status_CONDITIONAL"] == 23
          and reg["status_IMPORTED"] == 5 and reg["status_OPEN"] == 2,
          "registration census55 headline counts moved")
    base = json.loads((VER / "claim_census_rev55.json").read_text())["counts"]
    check(base["total_nodes"] == 139 and base["status_FINITE-CHECKED"] == 61,
          "carried census55 base extraction counts moved")
    i0 = fm54.index("What this book is, in plain language")
    i1 = fm54.index("\\section*{Contents}")
    abstract = fm54[i0:i1]
    check(abstract.count("one hundred thirty-nine") == 1 and abstract.count("sixty-one") == 1,
          "carried abstract no longer at Rev 54 released counts")
    check("one hundred ninety-two" not in abstract,
          "abstract regenerated early")
    check(CARRIED54 in fm54, "carried Rev 54 released gate line missing")
    staged = regenerate_status_line55("staged")
    check(staged not in fm54, "staged line present in released front matter")
    check("no suite count is asserted" in staged, "staged line asserts a count")
    rel = regenerate_status_line55("released", 440, 7)
    check(rel == ("Gate status (regenerated at assembly from the gate receipts): "
                  "all four hundred forty verification suites pass in the "
                  "declared environment and all seven Lean sources compile."),
          "released line wording drifted")
    try:
        regenerate_status_line55("released")
        check(False, "released line without counts accepted")
    except ValueError:
        check(True, "released line requires counts")
    def accepts(rec):
        keys = {"format", "census_total", "carried_abstract", "generator_canonical"}
        return (set(rec) == keys and rec["format"] == "wst-scope-regeneration-rev55-v1"
                and rec["census_total"] == 192 and rec["carried_abstract"] == "139/61"
                and rec["generator_canonical"] is True)
    honest = {"format": "wst-scope-regeneration-rev55-v1", "census_total": 192,
              "carried_abstract": "139/61", "generator_canonical": True}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, census_total=139), dict(honest, carried_abstract="192/111"),
              dict(honest, generator_canonical=False),
              dict(honest, format="wst-scope-regeneration-rev54-v1"),
              {k: v for k, v in honest.items() if k != "census_total"}]:
        check(not accepts(f), "forged accepted")
    print("OK verify_scope_regeneration_rev55: %d checks passed" % CHECKS)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
