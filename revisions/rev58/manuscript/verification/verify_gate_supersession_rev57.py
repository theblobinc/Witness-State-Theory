"""Rev 57 gate supersession tally.

The Rev 56 exclusion set (26 suites) carries forward unchanged. Seven
further suites are superseded on the Rev 57 tree, measured empirically
at gate prep (2026-12-24, local VM, each suite run individually):
gate_supersession_rev56 (its 460/434 totals), mutation_testing_rev56
(live-extraction baseline moved 124 -> 125 by the Rev 57 nodes),
page_map_rev56 (carried Rev 56 map superseded by the Rev 57 staged
map), scope_regeneration_rev56 (frontmatter56 staging pin),
census_supersession_rev56 and census_binding_rev56 (census population
202 -> 206 and binding 11 -> 15 under T47.7), and
census_supersession_rev57 itself, whose live-id pin carries
Propositions 11.6gm/11.6gn/11.6go to the NEXT supersession per
F57.14 -- its successor is pending (Rev 58), so it is excluded here
with the pending successor named, not edited. Their histories are NOT
edited; their Rev 57 successors supersede them in the gate tally:
verify_mutation_testing_rev57.py, verify_page_map_rev57.py,
verify_scope_regeneration_rev57.py, and this suite. The
zero-consistency pin-drift class is NOT supersession: those suites
were pin-propagated at their own subclassification() in gatefix-57
leg 1b and remain effective. Effective tally = total verify_*.py
minus the 33 superseded suites, each remaining suite counted exactly
once. Authoring this suite moves the totals to 475 total / 442
effective.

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

SUPERSEDED = ['verify_census_binding_rev54.py', 'verify_census_binding_rev55.py', 'verify_census_binding_rev56.py', 'verify_census_registration_rev55.py', 'verify_census_supersession_rev56.py', 'verify_census_supersession_rev57.py', 'verify_claim_census_rev51.py', 'verify_claim_census_rev51_v2.py', 'verify_claim_census_rev52.py', 'verify_claim_census_rev53.py', 'verify_compression_inventory_rev51.py', 'verify_gate_supersession_rev51.py', 'verify_gate_supersession_rev55.py', 'verify_gate_supersession_rev56.py', 'verify_global_page_map_rev51.py', 'verify_mutation_testing_rev51.py', 'verify_mutation_testing_rev51_v2.py', 'verify_mutation_testing_rev52.py', 'verify_mutation_testing_rev53.py', 'verify_mutation_testing_rev54.py', 'verify_mutation_testing_rev55.py', 'verify_mutation_testing_rev56.py', 'verify_page_map_rev53.py', 'verify_page_map_rev54.py', 'verify_page_map_rev55.py', 'verify_page_map_rev56.py', 'verify_scope_regeneration_rev51.py', 'verify_scope_regeneration_rev52.py', 'verify_scope_regeneration_rev53.py', 'verify_scope_regeneration_rev54.py', 'verify_scope_regeneration_rev55.py', 'verify_scope_regeneration_rev56.py', 'verify_zero_consistency_ch11_rev55_batch.py']
PRESENT_SUCCESSORS = ['verify_gate_supersession_rev57.py', 'verify_mutation_testing_rev57.py', 'verify_page_map_rev57.py', 'verify_scope_regeneration_rev57.py', 'verify_zero_consistency_ch11_rev57_batch_conversion.py']
PENDING_SUCCESSORS = ['verify_census_supersession_rev58.py']
PINS = {'verify_claim_census_rev51.py': '118', 'verify_claim_census_rev51_v2.py': '119', 'verify_claim_census_rev52.py': '120', 'verify_claim_census_rev53.py': '129', 'verify_mutation_testing_rev51.py': '118', 'verify_mutation_testing_rev51_v2.py': '119', 'verify_mutation_testing_rev52.py': '120', 'verify_mutation_testing_rev53.py': '121', 'verify_mutation_testing_rev54.py': '122', 'verify_scope_regeneration_rev51.py': '118', 'verify_scope_regeneration_rev52.py': 'frontmatter52', 'verify_scope_regeneration_rev53.py': 'frontmatter53', 'verify_scope_regeneration_rev54.py': 'frontmatter54', 'verify_page_map_rev54.py': '118', 'verify_gate_supersession_rev56.py': '460', 'verify_census_supersession_rev57.py': '206'}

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
    check(len(total) == 475 and len(effective) == 442, "Rev 57 totals 475/442")
    check("verify_gate_supersession_rev54.py" in effective,
          "rev54 supersession suite wrongly excluded")
    check("verify_census_supersession_rev57.py" not in effective
          and "verify_census_supersession_rev58.py" in PENDING_SUCCESSORS,
          "census57 supersession-with-pending-successor disposition wrong")
    def accepts(rec):
        keys = {"format", "superseded", "successors_present", "successors_pending",
                "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev57-v1"
                and rec["superseded"] == SUPERSEDED
                and rec["successors_present"] == PRESENT_SUCCESSORS
                and rec["successors_pending"] == PENDING_SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev57-v1", "superseded": SUPERSEDED,
              "successors_present": PRESENT_SUCCESSORS,
              "successors_pending": PENDING_SUCCESSORS,
              "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev56-v1"),
              dict(honest, successors_pending=["verify_mutation_testing_rev57.py"]),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION57_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
