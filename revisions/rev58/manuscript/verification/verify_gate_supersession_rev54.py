"""Rev 54 gate supersession tally.

The exclusion set was determined EMPIRICALLY (2026-12-20 07:26 MST
run): every Rev 51 / Rev 52 / Rev 53 named suite in SUPERSEDED was
run on the Rev 54 tree and failed (rc 1) only on its superseded
baseline pin.  The four new Rev 53 entries: verify_claim_census_rev53.py
(live extraction 122 on the Rev 54 tree vs its 129 merged pin, and
the merged census moved to 139 in claim_census_rev54_v2.json),
verify_mutation_testing_rev53.py (baseline census total 121),
verify_scope_regeneration_rev53.py (its pre-assembly staging pin
"frontmatter53 exists pre-assembly" -- frontmatter53.tex now exists,
created at Rev 53 assembly and carried), and
verify_page_map_rev53.py (carried Rev 53 chapter page pins).
Their histories are NOT edited; their successors supersede them in
the gate tally.  verify_gate_supersession_rev53.py is NOT excluded:
it still passes and its assertions remain true on this tree.  The
claim-census successor is data-level: claim_census_rev54_v2.json
(139 nodes) with verify_census_binding_rev54.py and
verify_census_fibre_rev54.py as its checking suites, both already in
the effective tally.  Rev 54 successors for mutation testing, scope
regeneration, page map and this tally were built in the 2026-12-20
07:41 MST run (mutation 8/8 caught, live-extraction baseline 122;
scope staging 129/51 carried, census54 139/61) and are now in
PRESENT_SUCCESSORS; PENDING_SUCCESSORS is empty.  Effective tally =
total verify_*.py minus the 15 superseded suites, each remaining
suite counted exactly once.  NOTE: authoring the three new successor
suites moved the totals from the 07:26 partition (421 total / 406
effective) to 424 total / 409 effective; authoring
verify_tex_mirrors_rev54.py at gate prep (2026-12-20 07:56 MST run)
moved them again to 425 total / 410 effective, the scope suite's
released-line test now uses 410, and gate54_partition.json was
regenerated in the same run (234/117/59).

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

SUPERSEDED = ['verify_claim_census_rev51.py', 'verify_claim_census_rev51_v2.py', 'verify_compression_inventory_rev51.py', 'verify_gate_supersession_rev51.py', 'verify_global_page_map_rev51.py', 'verify_mutation_testing_rev51.py', 'verify_mutation_testing_rev51_v2.py', 'verify_scope_regeneration_rev51.py', 'verify_claim_census_rev52.py', 'verify_mutation_testing_rev52.py', 'verify_scope_regeneration_rev52.py', 'verify_claim_census_rev53.py', 'verify_mutation_testing_rev53.py', 'verify_scope_regeneration_rev53.py', 'verify_page_map_rev53.py']
PRESENT_SUCCESSORS = ['verify_gate_supersession_rev54.py', 'verify_mutation_testing_rev54.py', 'verify_page_map_rev54.py', 'verify_scope_regeneration_rev54.py']
PENDING_SUCCESSORS = []
PINS = {'verify_claim_census_rev51.py': '118', 'verify_claim_census_rev51_v2.py': '119', 'verify_claim_census_rev52.py': '120', 'verify_claim_census_rev53.py': '129', 'verify_mutation_testing_rev51.py': '118', 'verify_mutation_testing_rev51_v2.py': '119', 'verify_mutation_testing_rev52.py': '120', 'verify_mutation_testing_rev53.py': '121', 'verify_scope_regeneration_rev51.py': '118', 'verify_scope_regeneration_rev52.py': 'frontmatter52', 'verify_scope_regeneration_rev53.py': 'frontmatter53'}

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
    check("verify_gate_supersession_rev53.py" in effective,
          "rev53 supersession suite wrongly excluded")
    check("verify_census_binding_rev54.py" in effective
          and "verify_census_fibre_rev54.py" in effective,
          "census54 v2 checking suites missing from effective tally")
    def accepts(rec):
        keys = {"format", "superseded", "successors_present", "successors_pending",
                "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev54-v1"
                and rec["superseded"] == SUPERSEDED
                and rec["successors_present"] == PRESENT_SUCCESSORS
                and rec["successors_pending"] == PENDING_SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev54-v1", "superseded": SUPERSEDED,
              "successors_present": PRESENT_SUCCESSORS,
              "successors_pending": PENDING_SUCCESSORS,
              "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev54-v2"),
              dict(honest, successors_pending=["verify_mutation_testing_rev54.py"]),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION54_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
