"""Rev 53 gate supersession tally.

The exclusion set was determined EMPIRICALLY (2026-12-19 11:58 MST
run): every Rev 51 / Rev 52 named suite was run on the Rev 53 tree.
The eight Rev 51 suites excluded at the Rev 52 gate still fail only
on their superseded Rev 51 baseline pins.  Three Rev 52 suites now
fail only on superseded Rev 52 pins: verify_claim_census_rev52.py
(live total 120, superseded by the 129-node Rev 53 census),
verify_mutation_testing_rev52.py (baseline census total 120), and
verify_scope_regeneration_rev52.py (its pre-assembly staging pin
"frontmatter52 exists pre-assembly" — frontmatter52.tex now exists,
created at Rev 52 assembly and carried).  Their histories are NOT
edited; their successors supersede them in the gate tally.
verify_gate_supersession_rev52.py is NOT excluded: it still passes
and its assertions (the Rev 52 supersession set and its pins) remain
true on this tree.  Rev 53 successors for mutation testing and scope regeneration were
built in the 2026-12-19 12:03 MST gate-assembly run (mutation 8/8
caught, live-extraction baseline 121; scope staging 120/43 carried,
census53 129/51) and are now in PRESENT_SUCCESSORS;
PENDING_SUCCESSORS is empty.  Effective tally =
total verify_*.py minus the 11 superseded suites, each remaining
suite counted exactly once.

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

SUPERSEDED = ["verify_claim_census_rev51.py", "verify_claim_census_rev51_v2.py",
              "verify_claim_census_rev52.py", "verify_compression_inventory_rev51.py",
              "verify_gate_supersession_rev51.py", "verify_global_page_map_rev51.py",
              "verify_mutation_testing_rev51.py", "verify_mutation_testing_rev51_v2.py",
              "verify_mutation_testing_rev52.py", "verify_scope_regeneration_rev51.py",
              "verify_scope_regeneration_rev52.py"]
PRESENT_SUCCESSORS = ["verify_claim_census_rev53.py",
                      "verify_gate_supersession_rev53.py",
                      "verify_mutation_testing_rev53.py",
                      "verify_scope_regeneration_rev53.py"]
PENDING_SUCCESSORS = []
PINS = {"verify_claim_census_rev51.py": "118", "verify_claim_census_rev51_v2.py": "119",
        "verify_claim_census_rev52.py": "120",
        "verify_mutation_testing_rev51.py": "118", "verify_mutation_testing_rev51_v2.py": "119",
        "verify_mutation_testing_rev52.py": "120",
        "verify_scope_regeneration_rev51.py": "118",
        "verify_scope_regeneration_rev52.py": "frontmatter52"}

def main():
    total = sorted(p.name for p in VER.glob("verify_*.py"))
    for s in SUPERSEDED + PRESENT_SUCCESSORS:
        check(s in total, "missing tally file: " + s)
    for s in PENDING_SUCCESSORS:
        check(s not in total, "pending successor unexpectedly present: " + s)
    for name, pin in PINS.items():
        check(pin in (VER / name).read_text(), "superseded pin edited: " + name)
    effective = [t for t in total if t not in SUPERSEDED]
    check(len(effective) == len(total) - len(SUPERSEDED), "effective tally arithmetic")
    check(len(set(effective)) == len(effective), "duplicate in effective tally")
    check("verify_gate_supersession_rev52.py" in effective,
          "rev52 supersession suite wrongly excluded")
    def accepts(rec):
        keys = {"format", "superseded", "successors_present", "successors_pending",
                "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev53-v1"
                and rec["superseded"] == SUPERSEDED
                and rec["successors_present"] == PRESENT_SUCCESSORS
                and rec["successors_pending"] == PENDING_SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev53-v1", "superseded": SUPERSEDED,
              "successors_present": PRESENT_SUCCESSORS,
              "successors_pending": PENDING_SUCCESSORS,
              "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev53-v2"),
              dict(honest, successors_pending=["verify_mutation_testing_rev53.py"]),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION53_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
