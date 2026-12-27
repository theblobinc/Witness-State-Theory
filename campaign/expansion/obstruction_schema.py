#!/usr/bin/env python3
"""
obstruction_schema.py -- Obstruction Signature Schema (Tier 1, cross-lab #1)

Formalizes Hugh's standing bijective-type-matching method (Dec 24, 2026):
every obstruction carries a typed signature; a type-preserving bijection
transports results across labs, a mismatch is a fast named disproof, and a
partial match names the supplementary witness owed.

Schema fields (all required unless noted):
  id              canonical SYMBOL_TABLE id, e.g. OBS-COLLATZ-NEAR-CROSSING
  lab             originating lab: collatz | projection | prize | wcas |
                  rev-campaign | cross-lab
  carrier_type    the typed carrier the obstruction lives on
                  (e.g. "word over {1,2} with slack functional")
  collapse_mode   how ordinary treatment collapses/discards the witness:
                  zero-collapse | many-to-one-undeclared | limit-swap |
                  quotient-unrecorded | stale-carrier | other:<name>
  signature       {family: str, objects: [str, ...]} -- the pre-flight
                  match key, same shape as KILL_REGISTRY entries
  min_witness_fields  int >= 0: minimum field count of a sufficient witness
  falsity_boundary    str: the exact boundary where the claim turns false
                      (the d+1 edge object / parameter range), or
                      "unbounded" / "unknown-pending-probe"
  verdict         OPEN | KILLED | REFUTED | WITHDRAWN | PROMOTED | DROPPED
  provenance      str: run receipt / STATE reference the record came from
  transports_to   optional [lab, ...]: labs a verified bijection carries
                  this signature to (empty = no transport claimed)

WCAS mining hook: `mine(records, registry_entries)` cross-matches schema
records against the KILL_REGISTRY and against each other, reporting
  - exact signature matches (candidate transports / pre-flight kills),
  - partial matches (same family, different objects) naming the
    supplementary witness owed = the symmetric-difference object set.

Usage:
    python3 obstruction_schema.py validate <records.json>
    python3 obstruction_schema.py mine <records.json> [--registry PATH]
    python3 obstruction_schema.py seed-from-registry [--registry PATH]
    python3 obstruction_schema.py --self-test

MIT, (c) Us / TBI Contracting Inc.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEFAULT_REGISTRY = HERE.parent / "kill-registry" / "KILL_REGISTRY.json"

LABS = {"collatz", "projection", "prize", "wcas", "rev-campaign", "cross-lab"}
COLLAPSE_MODES = {"zero-collapse", "many-to-one-undeclared", "limit-swap",
                  "quotient-unrecorded", "stale-carrier"}
VERDICTS = {"OPEN", "KILLED", "REFUTED", "WITHDRAWN", "PROMOTED", "DROPPED"}
REQUIRED = ["id", "lab", "carrier_type", "collapse_mode", "signature",
            "min_witness_fields", "falsity_boundary", "verdict", "provenance"]


def validate_record(rec):
    errs = []
    for f in REQUIRED:
        if f not in rec:
            errs.append(f"missing field: {f}")
    if errs:
        return errs
    if rec["lab"] not in LABS:
        errs.append(f"lab not in {sorted(LABS)}: {rec['lab']}")
    cm = rec["collapse_mode"]
    if cm not in COLLAPSE_MODES and not cm.startswith("other:"):
        errs.append(f"collapse_mode not recognized: {cm}")
    if rec["verdict"] not in VERDICTS:
        errs.append(f"verdict not in {sorted(VERDICTS)}: {rec['verdict']}")
    if not isinstance(rec["min_witness_fields"], int) or rec["min_witness_fields"] < 0:
        errs.append("min_witness_fields must be an int >= 0")
    sig = rec["signature"]
    if not isinstance(sig, dict) or "family" not in sig:
        errs.append("signature must carry at least {family} (objects optional)")
    elif "objects" in sig and not isinstance(sig["objects"], list):
        errs.append("signature.objects must be a list when present")
    return errs


def validate_file(path):
    data = json.loads(Path(path).read_text(encoding="utf-8"))
    recs = data["records"] if isinstance(data, dict) else data
    bad = 0
    for rec in recs:
        errs = validate_record(rec)
        if errs:
            bad += 1
            print(f"INVALID {rec.get('id', '?')}: {'; '.join(errs)}")
    print(f"validated {len(recs)} records, {bad} invalid")
    return 3 if bad else 0


def seed_from_registry(registry_path=DEFAULT_REGISTRY):
    """Derive OPEN-schema seed records from verified KILL_REGISTRY entries.
    Carrier/collapse fields the registry does not carry are marked
    'unknown-pending-probe' rather than invented."""
    reg = json.loads(Path(registry_path).read_text(encoding="utf-8"))
    out = []
    for e in reg["entries"]:
        out.append({
            "id": "OBS-" + e["id"],
            "lab": e["lab"],
            "carrier_type": "unknown-pending-probe",
            "collapse_mode": "other:registry-seed",
            "signature": e["signature"],
            "min_witness_fields": 0,
            "falsity_boundary": "unknown-pending-probe",
            "verdict": e["verdict"],
            "provenance": e["source"],
            "transports_to": [],
            "_scope": e["scope"],
        })
    return out


def mine(records, registry_entries):
    """Cross-match records vs registry and vs each other."""
    findings = []
    reg_by_family = {}
    for e in registry_entries:
        reg_by_family.setdefault(e["signature"]["family"], []).append(e)
    for rec in records:
        fam = rec["signature"]["family"]
        objs = set(rec["signature"].get("objects", []))
        for e in reg_by_family.get(fam, []):
            eobjs = set(e["signature"].get("objects", []))
            if objs == eobjs:
                findings.append({"kind": "exact-match", "record": rec["id"],
                                 "registry_id": e["id"], "verdict": e["verdict"],
                                 "note": "pre-flight: registry verdict applies "
                                         "unless scope leaves a conditioned form open"})
            elif objs & eobjs:
                findings.append({"kind": "partial-match", "record": rec["id"],
                                 "registry_id": e["id"],
                                 "supplementary_witness_owed":
                                     sorted(objs ^ eobjs),
                                 "note": "partial type match: transport requires "
                                         "a witness for the differing objects"})
    for i, a in enumerate(records):
        for b in records[i + 1:]:
            if a["signature"]["family"] == b["signature"]["family"] and a["lab"] != b["lab"]:
                findings.append({"kind": "cross-lab-family", "records": [a["id"], b["id"]],
                                 "labs": [a["lab"], b["lab"]],
                                 "note": "same signature family in two labs: "
                                         "candidate bijective transport, unverified"})
    return findings


def self_test():
    ok = True
    good = {"id": "OBS-TEST", "lab": "collatz", "carrier_type": "word",
            "collapse_mode": "zero-collapse",
            "signature": {"family": "near-crossing separator", "objects": ["x"]},
            "min_witness_fields": 2, "falsity_boundary": "k>=20",
            "verdict": "KILLED", "provenance": "self-test"}
    if validate_record(good):
        print("FAIL: valid record rejected"); ok = False
    bad = dict(good); del bad["falsity_boundary"]
    if not validate_record(bad):
        print("FAIL: incomplete record accepted"); ok = False
    seeds = seed_from_registry()
    if len(seeds) < 11 or any(validate_record(s) for s in seeds):
        print(f"FAIL: registry seed invalid ({len(seeds)} records)"); ok = False
    reg = json.loads(DEFAULT_REGISTRY.read_text(encoding="utf-8"))
    findings = mine(seeds, reg["entries"])
    exact = [f for f in findings if f["kind"] == "exact-match"]
    if len(exact) != len(seeds):
        print(f"FAIL: expected {len(seeds)} exact matches, got {len(exact)}"); ok = False
    print(f"self-test: {len(seeds)} registry seeds valid; {len(exact)} exact "
          f"mining matches; " + ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


def main(argv):
    if "--self-test" in argv:
        return self_test()
    if len(argv) >= 3 and argv[1] == "validate":
        return validate_file(argv[2])
    if len(argv) >= 3 and argv[1] == "mine":
        data = json.loads(Path(argv[2]).read_text(encoding="utf-8"))
        recs = data["records"] if isinstance(data, dict) else data
        reg = json.loads(DEFAULT_REGISTRY.read_text(encoding="utf-8"))
        print(json.dumps(mine(recs, reg["entries"]), indent=1))
        return 0
    if len(argv) >= 2 and argv[1] == "seed-from-registry":
        print(json.dumps({"records": seed_from_registry()}, indent=1))
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
