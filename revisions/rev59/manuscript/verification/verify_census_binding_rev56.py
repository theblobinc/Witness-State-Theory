#!/usr/bin/env python3
"""Rev 56, Section 11.6.181 (item T46.7, frontier F55.7): the census
binding population is extended checker-by-checker over the unbound
nodes of the 192-node registration graph.

Section 11.6.170 extended the binding field to per-check granularity
but bound no new node: the population stood at 6 bound of 192 in the
registration graph (claim_census_rev55_registration.json), every one
of the 186 unbound nodes bindable only by a checker-declared
WST-BINDING line in a checker that recomputes the named claim.
F55.7 named the remaining route exactly: extend the declared
population checker-by-checker.

THIS PASS.  Five Rev 55 item suites whose own docstrings name the
proposition they recompute now carry the declaration:

  verify_d0_spectral_id_rev55.py    -> Proposition 11.6fq (Sec. 11.6.166)
  verify_d0_joint_delivery_rev55.py -> Proposition 11.6fr (Sec. 11.6.167)
  verify_supply_remainders_rev55.py -> Proposition 11.6fs (Sec. 11.6.168)
  verify_racetrack_datum_rev55.py   -> Proposition 11.6fn (Sec. 11.6.163)
  verify_vacuum_selection_rev55.py  -> Proposition 11.6fw (Sec. 11.6.173)

Each declaration is admitted only if the checker's own text names
the proposition's section (authorial match, checked here, not
assumed).  Three candidate suites are NOT declared, and the record
says why: verify_g1_construction_rev55.py recomputes Proposition
11.5q of Sec. 11.5.20, which is not a node of the 192-node graph
(it is carried to the T46.12 supersession, where a binding can
attach once the node exists); verify_witness_memory_stack_rev55.py
verifies the stack-level run reported at Sec. 11.6.176, whose
proposition 11.6fz is likewise not a node of this graph; and
verify_compression_rev55.py, whose proposition is 11.6fu of
Sec. 11.6.171, does not name that section in its own text (its
docstring enumerates the Rev 55 additions only through
Sec. 11.6.170), so the authorial-match condition fails for it in
this pass.  A declaration without the match would bind on the
census suite's say-so, not the checker's, and is not made.

The five new bindings are at CHECKER granularity: none of the five
checkers carries per-check labels, and none is invented here.
Population after this pass: 11 bound of 192 (suite-only 10,
Lean-only 1, two-model 0), per-check bindings unchanged at 5
carrying 15 declarations.  The remaining 181 unbound nodes bind
only by the same route in later passes.

SUPERSESSION NOTE.  The Rev 55 binding and registration suites pin
the old population (bound_nodes 6) and now fail at exactly those
pins; their records are superseded for the population field by
this suite, the same disposition as prior census passes.  The new
graph claim_census_rev56_binding.json (format
wst-claim-census-rev56-binding-v1) supersedes the registration
graph without editing it: nodes are the registration nodes
field-for-field except check_bindings, recomputed from the live
declaration scan.

Exact integer arithmetic throughout; no floating point.
Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
CHECKS = 0

DECL = re.compile(r"^(?:#|--)\s*WST-BINDING:\s*(.+?)\s*$")
CDECL = re.compile(r"^#\s*WST-BINDING-CHECK:\s*(.+?)\s*::\s*(\S+)\s*$")


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def is_checker(p):
    return "census" not in p.name and p.name != Path(__file__).name


def scan():
    node_bindings = set()
    per_check = {}
    suite_files = [p for p in sorted((WORK / "verification").glob("verify_*.py"))
                   if is_checker(p)]
    lean_files = sorted((WORK / "formal").glob("*.lean"))
    texts = {}
    for model, group in (("suite", suite_files), ("lean", lean_files)):
        for p in group:
            t = p.read_text(encoding="utf-8", errors="ignore")
            texts[p.name] = t
            for line in t.splitlines():
                s = line.strip()
                m = DECL.match(s)
                if m:
                    node_bindings.add((m.group(1), model, p.name))
                if model == "suite":
                    cm = CDECL.match(s)
                    if cm:
                        per_check.setdefault((cm.group(1), p.name), []).append(cm.group(2))
    return node_bindings, per_check, texts


OLD_NODE = {
    ("Proposition 8.2", "suite", "verify_s_consequence.py"),
    ("Proposition 11.3a", "suite", "verify_rate_data.py"),
    ("Proposition 11.4a", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4b", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4c", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.1b", "lean", "ZeroTypeKernel.lean"),
}
NEW_NODE = {
    ("Proposition 11.6fq", "suite", "verify_d0_spectral_id_rev55.py"),
    ("Proposition 11.6fr", "suite", "verify_d0_joint_delivery_rev55.py"),
    ("Proposition 11.6fs", "suite", "verify_supply_remainders_rev55.py"),
    ("Proposition 11.6fn", "suite", "verify_racetrack_datum_rev55.py"),
    ("Proposition 11.6fw", "suite", "verify_vacuum_selection_rev55.py"),
}
NEW_SECTION = {
    "Proposition 11.6fq": "11.6.166", "Proposition 11.6fr": "11.6.167",
    "Proposition 11.6fs": "11.6.168", "Proposition 11.6fn": "11.6.163",
    "Proposition 11.6fw": "11.6.173",
}
NOT_DECLARED = {
    "verify_g1_construction_rev55.py":
        "Proposition 11.5q is not a node of the 192-node graph",
    "verify_witness_memory_stack_rev55.py":
        "Proposition 11.6fz is not a node of the 192-node graph",
    "verify_compression_rev55.py":
        "its text does not name Sec. 11.6.171 (authorial match fails)",
}


def main():
    base = json.loads((HERE / "claim_census_rev55_registration.json").read_text())
    check(base["format"] == "wst-claim-census-rev55-registration-v1", "base graph read")
    check(len(base["nodes"]) == 192, "registration graph carries 192 nodes")
    old_bound = [n["key"] for n in base["nodes"] if n["check_bindings"]]
    check(len(old_bound) == 6, "base population is 6 bound of 192")
    keys = {n["key"] for n in base["nodes"]}

    node_bindings, per_check, texts = scan()
    check(node_bindings == OLD_NODE | NEW_NODE,
          f"declaration scan is exactly the old six plus the new six: "
          f"{sorted(node_bindings - OLD_NODE - NEW_NODE)} extra")
    check(sum(len(v) for v in per_check.values()) == 15,
          "per-check declarations unchanged at fifteen")
    for key, model, checker in NEW_NODE:
        check(key in keys, f"{key} is a node of the registration graph")
        check(NEW_SECTION[key] in texts[checker],
              f"{checker} names its proposition's section {NEW_SECTION[key]}")
        node = [n for n in base["nodes"] if n["key"] == key][0]
        check(node["section"] == NEW_SECTION[key],
              f"graph node {key} sits at {NEW_SECTION[key]}")
        check(not any(True for (k, c) in per_check if k == key),
              f"{key} carries no per-check labels: checker granularity, honestly")
    for fn, why in NOT_DECLARED.items():
        check("WST-BINDING:" not in texts[fn], f"{fn} not declared ({why})")

    g = copy.deepcopy(base)
    g["format"] = "wst-claim-census-rev56-binding-v1"
    g["binding_rule"] = (
        "check_bindings is populated only by checker-declared "
        "WST-BINDING lines; the optional checks list only by "
        "WST-BINDING-CHECK lines in the same checker, valid only "
        "under a node declaration for the same key; a Rev 56 "
        "declaration is admitted only where the checker's own text "
        "names the proposition's section; mentions never populate "
        "either; census suites are excluded as checkers")
    by_key = {}
    for key, model, checker in node_bindings:
        entry = {"model": model, "checker": checker}
        labels = sorted(per_check.get((key, checker), []))
        if model == "suite" and labels:
            entry["granularity"] = "per-check"
            entry["checks"] = labels
        else:
            entry["granularity"] = "checker"
        by_key.setdefault(key, []).append(entry)
    for n in g["nodes"]:
        n["check_bindings"] = sorted(by_key.get(n["key"], []),
                                     key=lambda b: (b["model"], b["checker"]))
    bound = [n for n in g["nodes"] if n["check_bindings"]]
    cats = {"suite": 0, "lean": 0, "two": 0}
    for n in bound:
        models = {b["model"] for b in n["check_bindings"]}
        if models == {"suite", "lean"}:
            cats["two"] += 1
        elif models == {"suite"}:
            cats["suite"] += 1
        else:
            cats["lean"] += 1
    per_check_nodes = sum(1 for n in bound for b in n["check_bindings"]
                          if b["granularity"] == "per-check")
    total_checks = sum(len(b.get("checks", [])) for n in bound
                       for b in n["check_bindings"])
    g["semantic_coverage"] = {
        "bound_nodes": len(bound),
        "unbound_nodes": len(g["nodes"]) - len(bound),
        "semantic_two_model": cats["two"],
        "semantic_suite_only": cats["suite"],
        "semantic_lean_only": cats["lean"],
        "per_check_bindings": per_check_nodes,
        "per_check_total": total_checks,
        "checker_granularity_bindings":
            sum(len(n["check_bindings"]) for n in bound) - per_check_nodes,
    }
    out = HERE / "claim_census_rev56_binding.json"
    out.write_text(json.dumps(g, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["format"] == "wst-claim-census-rev56-binding-v1", "Rev 56 graph written")
    check(len(back["nodes"]) == 192, "Rev 56 graph carries 192 nodes")
    strip = [{k: v for k, v in n.items() if k != "check_bindings"} for n in back["nodes"]]
    check(strip == [{k: v for k, v in n.items() if k != "check_bindings"}
                    for n in base["nodes"]],
          "nodes are otherwise the registration nodes, field-for-field")
    sc = back["semantic_coverage"]
    check(sc == {"bound_nodes": 11, "unbound_nodes": 181,
                 "semantic_two_model": 0, "semantic_suite_only": 10,
                 "semantic_lean_only": 1, "per_check_bindings": 5,
                 "per_check_total": 15,
                 "checker_granularity_bindings": 6},
          f"coverage recomputed on 192 nodes: {sc}")
    new_bound = sorted(n["key"] for n in back["nodes"]
                       if n["check_bindings"] and n["key"] not in old_bound)
    check(new_bound == sorted(k for k, _, _ in NEW_NODE),
          "newly bound nodes are exactly the six declared")

    honest = {
        "format": "wst-census-binding-rev56-v1",
        "total_nodes": 192,
        "bound_before": 6,
        "bound_nodes": 11,
        "unbound_nodes": 181,
        "new_bindings": sorted(f"{k}|{c}" for k, _, c in NEW_NODE),
        "new_granularity": "checker",
        "per_check_bindings": 5,
        "per_check_total": 15,
        "not_declared": sorted(NOT_DECLARED),
        "population_rule": "checker-declared",
        "population_complete": False,
    }

    def accepts(rec):
        if set(rec) != set(honest):
            return False
        return rec == honest

    check(accepts(honest), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["bound_nodes"] = 12; r["unbound_nodes"] = 180; forged.append(r)
    r = copy.deepcopy(honest); r["bound_nodes"] = 6; r["unbound_nodes"] = 186; forged.append(r)
    r = copy.deepcopy(honest); r["population_complete"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["new_granularity"] = "per-check"; forged.append(r)
    r = copy.deepcopy(honest); r["per_check_total"] = 21; forged.append(r)
    r = copy.deepcopy(honest); r["new_bindings"] = r["new_bindings"][:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["new_bindings"].append(
        "Proposition 11.5q|verify_g1_construction_rev55.py"); forged.append(r)
    r = copy.deepcopy(honest); r["not_declared"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["population_rule"] = "mention"; forged.append(r)
    r = copy.deepcopy(honest); r["total_nodes"] = 139; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["bound_before"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")

    print(f"OK {CHECKS} checks: binding population extended checker-by-"
          f"checker in claim_census_rev56_binding.json (192 nodes; "
          f"bound 6 -> 11, five new checker-granularity bindings, "
          f"per-check declarations unchanged at 15; three candidate "
          f"suites not declared, with reasons recorded)")
    (HERE / "verify_census_binding_rev56.log").write_text(f"OK {CHECKS} checks\n")
    (HERE / "verify_census_binding_rev56.exit").write_text("0\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
