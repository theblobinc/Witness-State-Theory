"""Rev 56 gate supersession tally.

The Rev 55 exclusion set (18 suites) carries forward unchanged.  Seven
further Rev 55-named suites fail on the Rev 56 tree ONLY on superseded
baseline pins, measured empirically this run (2026-12-24 07:56 MST,
local VM, each suite run individually): census_binding_rev55 (node
declarations moved by the Rev 56 binding extension),
census_registration_rev55 (73 distinct ids vs its 71+2 pin),
gate_supersession_rev55 (its 444/426 totals), mutation_testing_rev55
(live-extraction baseline 123 vs the Rev 56 extraction 124),
page_map_rev55 (carried-map pins superseded by the Rev 55 map),
scope_regeneration_rev55 (frontmatter55 staging pin), and
zero_consistency_ch11_rev55_batch (its batch was CONVERTED by
T46.5 / Sec. 11.6.181 under the role rule).  Their histories are NOT
edited; their Rev 56 successors supersede them in the gate tally:
verify_census_binding_rev56.py, verify_census_supersession_rev56.py
(registration leg), verify_mutation_testing_rev56.py (baseline 124,
8/8 caught), verify_scope_regeneration_rev56.py,
verify_page_map_rev56.py (staged; its gate form is authored at gate
assembly on the rebuilt PDFs), and
verify_zero_consistency_ch11_rev56_batch_conversion.py.
verify_gate_supersession_rev54.py and verify_tex_mirrors_rev55.py
are NOT superseded -- they still pass on this tree and their
assertions remain true.  Effective tally = total verify_*.py minus
the 26 superseded suites, each remaining suite counted exactly once.
Authoring this suite moves the totals to 460 total / 435 effective; gatefix-56 v4 supersedes verify_census_binding_rev54.py (population grew 6 -> 11 under T46.7), moving the totals to 460 total / 434 effective.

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

SUPERSEDED = ['verify_census_binding_rev54.py', 'verify_census_binding_rev55.py', 'verify_census_registration_rev55.py', 'verify_claim_census_rev51.py', 'verify_claim_census_rev51_v2.py', 'verify_claim_census_rev52.py', 'verify_claim_census_rev53.py', 'verify_compression_inventory_rev51.py', 'verify_gate_supersession_rev51.py', 'verify_gate_supersession_rev55.py', 'verify_global_page_map_rev51.py', 'verify_mutation_testing_rev51.py', 'verify_mutation_testing_rev51_v2.py', 'verify_mutation_testing_rev52.py', 'verify_mutation_testing_rev53.py', 'verify_mutation_testing_rev54.py', 'verify_mutation_testing_rev55.py', 'verify_page_map_rev53.py', 'verify_page_map_rev54.py', 'verify_page_map_rev55.py', 'verify_scope_regeneration_rev51.py', 'verify_scope_regeneration_rev52.py', 'verify_scope_regeneration_rev53.py', 'verify_scope_regeneration_rev54.py', 'verify_scope_regeneration_rev55.py', 'verify_zero_consistency_ch11_rev55_batch.py']
PRESENT_SUCCESSORS = ['verify_gate_supersession_rev56.py', 'verify_mutation_testing_rev56.py', 'verify_page_map_rev56.py', 'verify_scope_regeneration_rev56.py', 'verify_census_supersession_rev56.py', 'verify_census_binding_rev56.py', 'verify_zero_consistency_ch11_rev56_batch_conversion.py']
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
    check(len(total) == 460 and len(effective) == 434, "Rev 56 totals 460/434")
    check("verify_gate_supersession_rev54.py" in effective,
          "rev54 supersession suite wrongly excluded")
    check("verify_census_supersession_rev56.py" in effective
          and "verify_census_binding_rev56.py" in effective,
          "census56 supersession checking suites missing from effective tally")
    def accepts(rec):
        keys = {"format", "superseded", "successors_present", "successors_pending",
                "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev56-v1"
                and rec["superseded"] == SUPERSEDED
                and rec["successors_present"] == PRESENT_SUCCESSORS
                and rec["successors_pending"] == PENDING_SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev56-v1", "superseded": SUPERSEDED,
              "successors_present": PRESENT_SUCCESSORS,
              "successors_pending": PENDING_SUCCESSORS,
              "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev55-v2"),
              dict(honest, successors_pending=["verify_mutation_testing_rev56.py"]),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION56_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
