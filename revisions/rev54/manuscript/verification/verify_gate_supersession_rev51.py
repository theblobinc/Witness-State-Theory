"""Rev 51 gate supersession tally (step (3) of the 14:28 catalogue).

Formalizes the recorded disposition: verify_claim_census_rev51.py and
verify_mutation_testing_rev51.py (v1) fail only on their hard 118-node
pins; their histories are NOT edited; their v2 counterparts supersede
them in the Rev 51 gate tally. This suite asserts: both v2 suites are
present, both v1 files are present unedited in form (their 118 pins
still in place), the front-matter abstract still carries the v1 census
counts (118/41) whose regeneration to 119/42 is the S51.5 ASSEMBLY
step (not a pre-gate step -- census v2 asserts exactly this staging),
and the effective gate tally = total verify_*.py files minus the 2
superseded v1 suites, each counted exactly once.

Code layer: plain 0 under the declared code-layer exemption.
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
VER = ROOT / "verification"
CHECKS = 0

def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)

def main():
    total = sorted(p.name for p in VER.glob("verify_*.py"))
    superseded = ["verify_claim_census_rev51.py", "verify_mutation_testing_rev51.py"]
    successors = ["verify_claim_census_rev51_v2.py", "verify_mutation_testing_rev51_v2.py"]
    for s in superseded + successors:
        check(s in total, "missing tally file: " + s)
    check("118" in (VER / "verify_claim_census_rev51.py").read_text(), "v1 census 118 pin edited")
    fm = (ROOT / "frontmatter51.tex").read_text()
    check("one hundred eighteen named claims" in fm, "frontmatter regenerated early")
    check("one hundred nineteen" not in fm, "frontmatter carries v2 count pre-assembly")
    effective = [t for t in total if t not in superseded]
    check(len(effective) == len(total) - 2, "effective tally arithmetic")
    check(len(set(effective)) == len(effective), "duplicate in effective tally")
    def accepts(rec):
        keys = {"format", "superseded", "successors", "effective_tally", "frontmatter_at_assembly"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev51-v1"
                and rec["superseded"] == superseded and rec["successors"] == successors
                and rec["effective_tally"] == len(effective)
                and rec["frontmatter_at_assembly"] is True)
    honest = {"format": "wst-gate-supersession-rev51-v1", "superseded": superseded,
              "successors": successors, "effective_tally": len(effective),
              "frontmatter_at_assembly": True}
    check(accepts(honest), "honest record rejected")
    forged = [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, frontmatter_at_assembly=False),
              dict(honest, format="wst-gate-supersession-rev51-v2"),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]
    for f in forged:
        check(not accepts(f), "forged accepted: " + str(f))
    print("GATE_SUPERSESSION_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
