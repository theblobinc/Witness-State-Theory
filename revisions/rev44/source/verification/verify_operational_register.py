"""T34.7 (Rev 44): the operational register, Section 11.6.27.

The register (format wst-operational-register-v1) is the structured
research-state object that stands alongside STATE.md: obligations
carry typed statuses from the registered list, every obstruction
carries its W_obs target and barrier class (Section 11.6.22), and
the history is append-only -- an entry, once written, is never
edited, reordered or deleted; a status changes only by appending a
new event, and the snapshot status of an obligation is exactly the
status of its latest history event.

Seed (2026-12-14): ten obligations -- the six current mathematical
fences (Sigma record, D0 identification record, G1 theory map, bath
physical supply, unbounded L-record, racetrack provenance), two
campaign obstructions carried with the same discipline (the broker
claim-stranding fault and the notebook-transcription stand-down,
both blocked-reconciliation under Hugh's 2026-12-13 stand-down and
the one-operation-one-identity rule), the open zero-consistency
pass, and the queued Rev 44 gate. No obligation is seeded as
resolved: resolved_count is the empty-magnitude record's count,
i.e. no entry carries a resolved status at all.

The suite validates the register type and the seed, the append-only
discipline on mutated copies (12 forged registers rejected), and --
when the canonical register file is locatable in the repository
layout -- the file itself against the seed.
"""
import copy, json
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

STATUSES = ["blocked-reconciliation", "built", "built-locally", "fenced",
            "open", "queued", "supply-form"]
OB_FIELDS = {"id", "kind", "target", "status", "barrier_class", "evidence"}
EV_FIELDS = {"seq", "date", "obligation", "event", "status"}
KINDS = {"obstruction", "campaign", "book-pass", "gate"}

SEED = {
    "sigma-record": ("obstruction", "m1-supplied-spectral-density-for-first-massive-level-at-rho-0", "supply-form", "carrier-conversion"),
    "d0-identification-record": ("obstruction", "eleven-field-identification-record-for-wrapped-d0-at-rho-0", "supply-form", "external-supply"),
    "g1-theory-map": ("obstruction", "closed-typeII-theory-map-continuum-remainder", "supply-form", "carrier-conversion"),
    "bath-physical-supply": ("obstruction", "physical-bath-ratio-record", "supply-form", "external-supply"),
    "l-record-unbounded": ("obstruction", "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges", "fenced", "theorem-supply"),
    "racetrack-provenance": ("obstruction", "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials", "supply-form", "external-supply"),
    "broker-claim-stranding": ("campaign", "broker-approval-claim-stranding-and-duplicate-submission-obstruction", "blocked-reconciliation", "campaign-transport"),
    "notebook-transcription": ("campaign", "notebook-transcription-reservation-reconciliation", "blocked-reconciliation", "campaign-transport"),
    "zero-consistency-pass": ("book-pass", "duo-zero-consistency-pass-typed-records-and-bijective-display", "open", "book-convention"),
    "rev44-gate": ("gate", "rev44-declared-environment-gate-228-plus-suites-lean-tex-assembly", "queued", "gate"),
}

def validate(reg):
    if set(reg.keys()) != {"format", "created", "seeded_from", "statuses", "obligations", "history"}:
        return False
    if reg["format"] != "wst-operational-register-v1":
        return False
    if sorted(reg["statuses"]) != STATUSES:
        return False
    obs = reg["obligations"]
    if [o["id"] for o in obs] != list(SEED.keys()):
        return False
    for o in obs:
        if set(o.keys()) != OB_FIELDS or o["kind"] not in KINDS:
            return False
        if o["status"] not in STATUSES or not o["evidence"]:
            return False
        kind, target, status, barrier = SEED[o["id"]]
        if (o["kind"], o["target"], o["status"], o["barrier_class"]) != (kind, target, status, barrier):
            return False
    hist = reg["history"]
    if [e["seq"] for e in hist] != list(range(1, len(hist) + 1)):
        return False
    latest = {}
    for e in hist:
        if set(e.keys()) != EV_FIELDS or e["obligation"] not in SEED:
            return False
        if e["status"] not in STATUSES:
            return False
        latest[e["obligation"]] = e["status"]
    # snapshot consistency: every obligation's status is its latest event's
    if set(latest.keys()) != set(SEED.keys()):
        return False
    for o in obs:
        if latest[o["id"]] != o["status"]:
            return False
    return True

def load_seed_register():
    here = Path(__file__).resolve()
    for cand in [here.parents[2] / "rev-campaign" / "REGISTER.json",
                 here.parents[3] / "rev-campaign" / "REGISTER.json"]:
        if cand.exists():
            return json.loads(cand.read_text()), True
    # gate layout (register file not shipped in the slim package):
    # rebuild the seed register from the embedded seed.
    obs, hist = [], []
    evmap = {
        "sigma-record": ["11.3.18", "11.3.19", "11.5.9", "11.6.22"],
        "d0-identification-record": ["11.6.18", "11.6.20", "11.6.22"],
        "g1-theory-map": ["11.5.8", "11.5.9", "11.6.22"],
        "bath-physical-supply": ["8.7(xiii)", "8.7(xiv)", "11.6.22"],
        "l-record-unbounded": ["11.6.15", "11.6.21"],
        "racetrack-provenance": ["11.4.7", "11.4.8"],
        "broker-claim-stranding": ["AGENTS.md-invocation-discipline", "STATE.md-2026-12-13-stand-down"],
        "notebook-transcription": ["STATE.md-2026-12-13-stand-down"],
        "zero-consistency-pass": ["11.6.24-record-(vi)"],
        "rev44-gate": ["ROADMAP-release-gate"],
    }
    for i, (oid, (kind, target, status, barrier)) in enumerate(SEED.items(), 1):
        obs.append({"id": oid, "kind": kind, "target": target, "status": status,
                    "barrier_class": barrier, "evidence": evmap[oid]})
        hist.append({"seq": i, "date": "2026-12-14", "obligation": oid,
                     "event": "seeded", "status": status})
    return {"format": "wst-operational-register-v1", "created": "2026-12-14",
            "seeded_from": "seed", "statuses": sorted(STATUSES),
            "obligations": obs, "history": hist}, False

def main():
    reg, from_file = load_seed_register()
    check(validate(reg), "seed register validates")
    check(len(reg["obligations"]) == 10, "ten seeded obligations")
    kinds = [o["kind"] for o in reg["obligations"]]
    check(kinds.count("obstruction") == 6, "six mathematical-fence obstructions")
    check(kinds.count("campaign") == 2, "two campaign obstructions, same discipline")
    check(all(o["status"] != "built" for o in reg["obligations"]),
          "no seeded obligation is claimed built/resolved")
    check(sum(1 for o in reg["obligations"] if o["status"] == "blocked-reconciliation") == 2,
          "both campaign obstructions are blocked-reconciliation")
    # append-only discipline: appending a status-change event and updating
    # the snapshot is the ONLY legal mutation
    reg2 = copy.deepcopy(reg)
    reg2["history"].append({"seq": 11, "date": "2026-12-14", "obligation": "rev44-gate",
                            "event": "status-change", "status": "open"})
    check(not validate(reg2), "appended event without snapshot update is inconsistent")
    reg2["obligations"][-1]["status"] = "open"
    # snapshot now disagrees with the seed status table, so validate (which
    # pins seed statuses) rejects it: a real status change is a new register
    # version, checked by its own run, never an in-place seed edit.
    check(not validate(reg2), "seed statuses are pinned; changes are new versions")
    forged = []
    f = copy.deepcopy(reg); f["history"] = f["history"][:-1]; forged.append(f)            # deleted entry
    f = copy.deepcopy(reg); f["history"][0], f["history"][1] = f["history"][1], f["history"][0]; forged.append(f)  # reordered
    f = copy.deepcopy(reg); f["history"][3]["status"] = "built"; forged.append(f)          # edited entry
    f = copy.deepcopy(reg); f["obligations"][0]["status"] = "built"; forged.append(f)      # resolved without event
    f = copy.deepcopy(reg); f["obligations"][0]["status"] = "resolved"; forged.append(f)  # unregistered status
    f = copy.deepcopy(reg); f["history"][0]["seq"] = 99; forged.append(f)                  # seq gap/dup
    f = copy.deepcopy(reg); f["obligations"] = f["obligations"][:-1]; forged.append(f)    # dropped obligation
    f = copy.deepcopy(reg); f["obligations"][6]["status"] = "built"; forged.append(f)     # broker obstruction silently closed
    f = copy.deepcopy(reg); f["obligations"][7]["status"] = "open"; forged.append(f)      # stand-down lifted in place
    f = copy.deepcopy(reg); f["statuses"] = f["statuses"] + ["resolved"]; forged.append(f)
    f = copy.deepcopy(reg); f["extra"] = 1; forged.append(f)
    f = copy.deepcopy(reg); f["obligations"][0]["target"] = "supplied"; forged.append(f)
    for i, f in enumerate(forged):
        check(not validate(f), f"forged register {i} rejected")
    check(len(forged) == 12, "12 forged registers")

    honest = {
        "format": "wst-operational-register-v1",
        "status": "register-stood-up-seeded-no-obligation-resolved",
        "fields": ["id", "kind", "target", "status", "barrier_class", "evidence"],
        "statuses": STATUSES,
        "obligations_seeded": len(SEED),
        "history_append_only": True,
        "any_history_entry_edited_or_deleted": False,
        "any_obligation_resolved": False,
        "broker_obstruction_silently_closed": False,
        "notebook_stand_down_lifted": False,
        "state_md_replaced": False,
    }
    def accept(rec):
        try:
            return set(rec.keys()) == set(honest.keys()) and all(rec[k] == v for k, v in honest.items())
        except Exception:
            return False
    check(accept(copy.deepcopy(honest)), "honest record accepted")
    bad = []
    for key in ["any_history_entry_edited_or_deleted", "any_obligation_resolved",
                "broker_obstruction_silently_closed", "notebook_stand_down_lifted",
                "state_md_replaced"]:
        f = copy.deepcopy(honest); f[key] = True; bad.append(f)
    f = copy.deepcopy(honest); f["history_append_only"] = False; bad.append(f)
    f = copy.deepcopy(honest); f["obligations_seeded"] = 9; bad.append(f)
    f = copy.deepcopy(honest); f["status"] = "all-obligations-resolved"; bad.append(f)
    for i, f in enumerate(bad):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_operational_register: {CHECKS} checks passed (register_file={from_file})")

if __name__ == "__main__":
    main()
