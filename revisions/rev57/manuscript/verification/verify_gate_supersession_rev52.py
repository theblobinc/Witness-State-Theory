"""Rev 52 gate supersession tally (TODO-1 formalization).

The exclusion set was determined EMPIRICALLY (2026-12-18 23:33 MST
run): every candidate suite was run on the Rev 52 tree and each
suite below failed ONLY on a superseded Rev 51 baseline pin (the
exact assertion is recorded in STATE.md).  Their histories are NOT
edited; their Rev 52 successors supersede them in the gate tally.
Effective tally = total verify_*.py minus the 8 superseded suites,
each remaining suite counted exactly once.  gate52_partition.json
(campaign + pkg root) carries this set to orch52.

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
              "verify_compression_inventory_rev51.py", "verify_gate_supersession_rev51.py",
              "verify_global_page_map_rev51.py", "verify_mutation_testing_rev51.py",
              "verify_mutation_testing_rev51_v2.py", "verify_scope_regeneration_rev51.py"]
SUCCESSORS = ["verify_claim_census_rev52.py", "verify_compression_rev52.py",
              "verify_gate_supersession_rev52.py", "verify_mutation_testing_rev52.py",
              "verify_page_map_rev52.py", "verify_scope_regeneration_rev52.py"]
PINS = {"verify_claim_census_rev51.py": "118", "verify_claim_census_rev51_v2.py": "119",
        "verify_mutation_testing_rev51.py": "118", "verify_mutation_testing_rev51_v2.py": "119",
        "verify_scope_regeneration_rev51.py": "118", "verify_gate_supersession_rev51.py": "118"}

def main():
    total = sorted(p.name for p in VER.glob("verify_*.py"))
    for s in SUPERSEDED + SUCCESSORS:
        check(s in total, "missing tally file: " + s)
    for name, pin in PINS.items():
        check(pin in (VER / name).read_text(), "superseded pin edited: " + name)
    effective = [t for t in total if t not in SUPERSEDED]
    check(len(effective) == len(total) - len(SUPERSEDED), "effective tally arithmetic")
    check(len(set(effective)) == len(effective), "duplicate in effective tally")
    def accepts(rec):
        keys = {"format", "superseded", "successors", "effective_tally"}
        return (set(rec) == keys and rec["format"] == "wst-gate-supersession-rev52-v1"
                and rec["superseded"] == SUPERSEDED and rec["successors"] == SUCCESSORS
                and rec["effective_tally"] == len(effective))
    honest = {"format": "wst-gate-supersession-rev52-v1", "superseded": SUPERSEDED,
              "successors": SUCCESSORS, "effective_tally": len(effective)}
    check(accepts(honest), "honest record rejected")
    for f in [dict(honest, superseded=[]), dict(honest, effective_tally=len(total)),
              dict(honest, format="wst-gate-supersession-rev52-v2"),
              {k: v for k, v in honest.items() if k != "superseded"}, dict(honest, extra=1)]:
        check(not accepts(f), "forged accepted")
    print("GATE_SUPERSESSION52_OK checks=%d total=%d effective=%d" % (CHECKS, len(total), len(effective)))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
