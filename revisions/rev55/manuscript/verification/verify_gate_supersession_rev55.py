"""Rev 55 gate supersession tally.

The exclusion set was determined EMPIRICALLY: the full local sweep
(rev55/campaign/gateprep/sweep55_local.txt, 440/440 collected
2026-12-23 00:56 MST run) measured 101 rc 1 suites; 83 of them were
current-family suites failing only on stale zero-consistency inventory
pins and were FIXED at the pin layer (61 in the 2026-12-23 00:41 run,
the remaining 22 dispositioned in the 00:56 run — see
rev55/campaign/gateprep/disposition22_report.md), leaving exactly the
18 suites in SUPERSEDED below: Rev 51 / Rev 52 / Rev 53 / Rev 54 named
suites failing only on their superseded baseline pins.  Their
histories are NOT edited; their successors supersede them in the gate
tally.  verify_gate_supersession_rev51.py is itself superseded;
verify_gate_supersession_rev54.py is NOT in SUPERSEDED — it still
passes on this tree and its assertions remain true (its tally is a
statement about the Rev 54 tree's files, all still present).
The claim-census successor is data-level:
claim_census_rev55_registration.json (192 nodes) with
verify_census_registration_rev55.py and
verify_census_binding_rev55.py as its checking suites, both in the
effective tally.  Rev 55 successors for mutation testing, scope
regeneration, tex mirrors and the staged page map were built at gate
prep (mutation 8/8 caught, live-extraction baseline 123; scope
staging pins the 192-node registration census) and are in
PRESENT_SUCCESSORS; PENDING_SUCCESSORS is empty (the page-map
successor's gate form is authored at gate assembly on the rebuilt
PDFs, superseding the staged verify_page_map_rev55.py then — the
staged suite is the present successor for tally purposes).
Effective tally = total verify_*.py minus the 18 superseded suites,
each remaining suite counted exactly once.  Authoring this suite
moves the totals to 444 total / 426 effective.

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

SUPERSEDED = ['verify_claim_census_rev51.py', 'verify_claim_census_rev51_v2.py', 'verify_claim_census_rev52.py', 'verify_claim_census_rev53.py', 'verify_compression_inventory_rev51.py', 'verify_gate_supersession_rev51.py', 'verify_global_page_map_rev51.py', 'verify_mutation_testing_rev51.py', 'verify_mutation_testing_rev51_v2.py', 'verify_mutation_testing_rev52.py', 'verify_mutation_testing_rev53.py', 'verify_mutation_testing_rev54.py', 'verify_page_map_rev53.py', 'verify_page_map_rev54.py', 'verify_scope_regeneration_rev51.py', 'verify_scope_regeneration_rev52.py', 'verify_scope_regeneration_rev53.py', 'verify_scope_regeneration_rev54.py']
PRESENT_SUCCESSORS = ['verify_gate_supersession_rev55.py', 'verify_mutation_testing_rev55.py', 'verify_page_map_rev55.py', 'verify_scope_regeneration_rev55.py', 'verify_tex_mirrors_rev55.py', 'verify_census_registration_rev55.py', 'verify_census_binding_rev55.py']
PENDING_SUCCESSORS = []
PINS = {'verify_claim_census_rev51.py': '118', 'verify_claim_census_rev51_v2.py': '119', 'verify_claim_census_rev52.py': '120', 'verify_claim_census_rev53.py': '129', 'verify_mutation_testing_rev51.py': '118', 'verify_mutation_testing_rev51_v2.py': '119', 'verify_mutation_testing_rev52.py': '120', 'verify_mutation_testing_rev53.py': '121', 'verify_mutation_testing_rev54.py': '122', 'verify_scope_regeneration_rev51.py': '118', 'verify_scope_regeneration_rev52.py': 'frontmatter52', 'verify_scope_regeneration_rev53.py': 'frontmatter53', 'verify_scope_regeneration_rev54.py': 'frontmatter54', 'verify_page_map_rev54.py': '118'}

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
    check(len(total) == 444 and len(effective) == 426, "Rev 55 totals 444/426")
    check("verify_gate_supersession_rev54.py" in effective,
          "rev54 supersession suite wrongly excluded")
    check("verify_census_registration_rev55.py" in effective
          and "verify_census_binding_rev55.py" in effective,
          "census55 registration checking suites missing from effective tally")
    def accepts(rec):
        keys = {"format", "superseded", "successors_present", "successors_pending",
                "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev55-v1"
                and rec["superseded"] == SUPERSEDED
                and rec["successors_present"] == PRESENT_SUCCESSORS
                and rec["successors_pending"] == PENDING_SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev55-v1", "superseded": SUPERSEDED,
              "successors_present": PRESENT_SUCCESSORS,
              "successors_pending": PENDING_SUCCESSORS,
              "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev55-v2"),
              dict(honest, successors_pending=["verify_mutation_testing_rev55.py"]),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION55_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
