#!/usr/bin/env python3
"""
symbol_table.py -- SYMBOL_TABLE (Tier 1, architecture #1)

Canonical compact IDs for the programme's carriers, linter rules R1-R12+G,
infinitesimal families, and obstruction signatures (seeded from the
KILL_REGISTRY). An internal index for registry/schema work -- the mechanism
is adopted, not the paste's invented "90% token reduction" figure.

Table: SYMBOL_TABLE.json next to this file. IDs are stable: once issued an
ID is never reused for a different referent; new entries append.

Usage:
    python3 symbol_table.py build        (regenerate from sources)
    python3 symbol_table.py lookup <ID-or-term>
    python3 symbol_table.py --self-test

MIT, (c) Us / TBI Contracting Inc.
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
TABLE = HERE / "SYMBOL_TABLE.json"
REGISTRY = HERE.parent / "kill-registry" / "KILL_REGISTRY.json"
sys.path.insert(0, str(HERE.parent / "type-linter"))
import type_lint  # noqa: E402  (source of R1-R12 names + tag families)


def build():
    entries = {}
    for rid, rname, _fn in type_lint.RULES:
        entries[f"RULE-{rid}"] = {"kind": "linter-rule", "name": rname,
                                 "source": "type-linter/type_lint.py RULES"}
    for fam in sorted(type_lint.TAG_PATTERNS):
        entries[f"FAM-{fam}"] = {"kind": "tag-family", "name": fam,
                                "source": "type-linter/type_lint.py TAG_PATTERNS"}
    carriers = {
        "CAR-WORD-SLACK": "Collatz word over {1,2} with slack functional S'/P'",
        "CAR-HARD-CELL": "Collatz P2 hard cell (isolated residue classes)",
        "CAR-TINY-G": "Collatz tiny-G zone: G = 2Dp - 3Pp, a=1, Pp/Dp in (3/5, 2/3)",
        "CAR-FLEET-RECEIPT": "Prize fleet receipt (stale-carrier fault site, run 903)",
        "CAR-PROJ-STEP": "Projection lab step receipt (stale engine site, step 594)",
        "CAR-NEEDED-ONLY": "WCAS needed-only typed signature (3->2 / 4->3 lanes)",
        "CAR-STATE-HEAD": "Lab STATE_HEAD / delta packet carrier",
    }
    for cid, name in carriers.items():
        entries[cid] = {"kind": "carrier", "name": name, "source": "expansion programme Tier 0/1"}
    reg = json.loads(REGISTRY.read_text(encoding="utf-8"))
    for e in reg["entries"]:
        entries[f"OBS-{e['id']}"] = {
            "kind": "obstruction-signature", "name": e["signature"]["family"],
            "lab": e["lab"], "verdict": e["verdict"],
            "source": "kill-registry/KILL_REGISTRY.json:" + e["id"]}
    return {"table": "SYMBOL_TABLE", "version": "0.1",
            "rule": "IDs stable, append-only; never reuse an ID.",
            "entries": entries}


def self_test():
    t = build()
    n = len(t["entries"])
    need = {"RULE-R1", "RULE-R12", "RULE-G", "FAM-INF_NILPOTENT",
            "OBS-COLLATZ-GRI", "CAR-TINY-G"}
    missing = need - set(t["entries"])
    print(f"symbol table: {n} entries; missing: {sorted(missing) or 'none'}")
    print("SELF-TEST: " + ("PASS" if not missing and n >= 30 else "FAIL"))
    return 0 if not missing and n >= 30 else 1


def main(argv):
    if "--self-test" in argv:
        return self_test()
    if len(argv) >= 2 and argv[1] == "build":
        t = build()
        TABLE.write_text(json.dumps(t, indent=1) + "\n", encoding="utf-8")
        print(f"wrote {TABLE}: {len(t['entries'])} entries")
        return 0
    if len(argv) >= 3 and argv[1] == "lookup":
        t = json.loads(TABLE.read_text(encoding="utf-8")) if TABLE.exists() else build()
        q = argv[2]
        hits = {k: v for k, v in t["entries"].items()
                if q.lower() in k.lower() or q.lower() in v["name"].lower()}
        print(json.dumps(hits, indent=1) if hits else f"no match: {q}")
        return 0 if hits else 2
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
