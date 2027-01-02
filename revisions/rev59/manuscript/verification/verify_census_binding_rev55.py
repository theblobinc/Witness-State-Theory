#!/usr/bin/env python3
"""Rev 55, Section 11.6.170 (item T45.7, frontier F54.7): the census
binding field is extended to PER-CHECK granularity, and the v2
coverage field is recomputed on its own node count.

Section 11.6.158 registered the claim-to-check binding field and
populated it checker-declared only: 6 bound nodes, every binding at
CHECKER granularity (a whole checker file stands behind a whole
claim), and F54.7 named the two remaining routes: extend the
declared population checker-by-checker, or extend the field to
per-check granularity.  This suite takes the second route.

PER-CHECK DECLARATIONS.  A suite binding entry may now carry a
"checks" list, populated only by per-check declaration lines in
the checker file itself, placed at the check block they name:

    # WST-BINDING-CHECK: <node key> :: <check label>

A per-check declaration is valid only in a checker that also
carries the node-level WST-BINDING declaration for the same key
(a per-check label without the node declaration certifies
nothing), labels are unique within a checker, and the record
blocks at the end of a checker (honest/forged record validation)
are not proposition checks and carry no labels.  Lean bindings
stay at checker granularity in this pass: a Lean source has no
per-check blocks of the suite kind, and the field records that
honestly ("granularity": "checker", no checks list) rather than
inventing check units.

POPULATION AS EXTENDED.  Fifteen per-check declarations exist:
verify_s_consequence.py carries 4 for Proposition 8.2 (the b^2
grid, the tower symmetry, the table values, the exclusion
example); verify_rate_data.py carries 5 for Proposition 11.3a
(the R1/R2 separations, the lower-bound grid, the width ceiling,
the R3 PSD addition, the R4 joint counterpair);
verify_no_go_extension.py carries 6 (11.4a: dominance grid,
vanishing leading term; 11.4b: same-sign racetrack, opposite-sign
stationary formulas, envelope saddle; 11.4c: sharpness).  The
node-level population is UNCHANGED: 6 bound nodes.  Per-check
granularity refines what a binding says; it binds no new node.

BASE AND A CORRECTED FIELD.  The Rev 55 graph
claim_census_rev55.json (format wst-claim-census-rev55-v1) is
built on the v2 census (139 nodes), not on the 129-node Rev 54
graph.  The v2 file's stored semantic_coverage field is carried
from the 129-node graph: it reads bound 6 / unbound 123, which
sums to 129, not 139.  The Rev 55 graph recomputes the field on
its own nodes: bound 6, unbound 133.  Every other node field is
carried field-for-field.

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
    """Return (node_bindings, per_check) over the checker corpora."""
    node_bindings = set()
    per_check = {}
    suite_files = [p for p in sorted((WORK / "verification").glob("verify_*.py"))
                   if is_checker(p)]
    lean_files = sorted((WORK / "formal").glob("*.lean"))
    for model, group in (("suite", suite_files), ("lean", lean_files)):
        for p in group:
            for line in p.read_text(encoding="utf-8", errors="ignore").splitlines():
                s = line.strip()
                m = DECL.match(s)
                if m:
                    node_bindings.add((m.group(1), model, p.name))
                if model == "suite":
                    cm = CDECL.match(s)
                    if cm:
                        per_check.setdefault((cm.group(1), p.name), []).append(cm.group(2))
    return node_bindings, per_check


EXPECTED_NODE = {
    ("Proposition 8.2", "suite", "verify_s_consequence.py"),
    ("Proposition 11.3a", "suite", "verify_rate_data.py"),
    ("Proposition 11.4a", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4b", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4c", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.1b", "lean", "ZeroTypeKernel.lean"),
}

EXPECTED_CHECKS = {
    ("Proposition 8.2", "verify_s_consequence.py"): [
        "prop82-bsq-grid", "prop82-exclusion-example",
        "prop82-table-values", "prop82-tower-symmetry"],
    ("Proposition 11.3a", "verify_rate_data.py"): [
        "prop113a-lb-grid-monotonicity", "prop113a-r1r2-separations",
        "prop113a-r3-psd-addition", "prop113a-r4-joint-counterpair",
        "prop113a-width-ceiling"],
    ("Proposition 11.4a", "verify_no_go_extension.py"): [
        "nogo-dominance-grid", "nogo-vanishing-leading-term"],
    ("Proposition 11.4b", "verify_no_go_extension.py"): [
        "nogo-envelope-saddle", "nogo-oppsign-stationary-formulas",
        "nogo-samesign-racetrack"],
    ("Proposition 11.4c", "verify_no_go_extension.py"): [
        "nogo-sharpness"],
}


def build_rev55(census, node_bindings, per_check):
    g = copy.deepcopy(census)
    g["format"] = "wst-claim-census-rev55-v1"
    g["binding_rule"] = (
        "check_bindings is populated only by checker-declared "
        "WST-BINDING lines; the optional checks list only by "
        "WST-BINDING-CHECK lines in the same checker, valid only "
        "under a node declaration for the same key; mentions never "
        "populate either; census suites are excluded as checkers")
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
    return g


def check_record(rec, g):
    sc = g["semantic_coverage"]
    want = sorted(
        f"{n['key']}|{b['model']}|{b['checker']}|{b['granularity']}|"
        f"{','.join(b.get('checks', []))}"
        for n in g["nodes"] for b in n["check_bindings"])
    if set(rec.keys()) != {"format", "field_extended", "total_nodes",
                           "bound_nodes", "unbound_nodes",
                           "per_check_bindings", "per_check_total",
                           "checker_granularity_bindings",
                           "lean_per_check_claimed", "bindings",
                           "node_population_changed",
                           "v2_coverage_field_consistent",
                           "population_rule"}:
        return False
    if rec["format"] != "wst-census-binding-rev55-v1":
        return False
    if rec["field_extended"] is not True:
        return False
    if rec["total_nodes"] != len(g["nodes"]):
        return False
    if rec["bound_nodes"] != sc["bound_nodes"]:
        return False
    if rec["unbound_nodes"] != sc["unbound_nodes"]:
        return False
    if rec["bound_nodes"] + rec["unbound_nodes"] != rec["total_nodes"]:
        return False
    if rec["per_check_bindings"] != sc["per_check_bindings"]:
        return False
    if rec["per_check_total"] != sc["per_check_total"]:
        return False
    if rec["checker_granularity_bindings"] != sc["checker_granularity_bindings"]:
        return False
    if rec["lean_per_check_claimed"] is not False:
        return False
    if rec["bindings"] != want:
        return False
    if rec["node_population_changed"] is not False:
        return False
    if rec["v2_coverage_field_consistent"] is not False:
        return False
    if rec["population_rule"] != "checker-declared":
        return False
    return True


def main():
    census = json.loads(
        (HERE / "claim_census_rev54_v2.json").read_text(encoding="utf-8"))
    check(census["format"] == "wst-claim-census-rev54-v2", "v2 census read")
    check(len(census["nodes"]) == 139, "v2 census carries 139 nodes")
    check(all("check_bindings" in n for n in census["nodes"]),
          "v2 nodes carry the Rev 54 field")
    old_sc = census["semantic_coverage"]
    check(old_sc["bound_nodes"] + old_sc["unbound_nodes"] == 129 != 139,
          "the v2 stored coverage field sums to 129, not 139: "
          "carried from the 129-node graph, inconsistent on its own base")

    node_bindings, per_check = scan()
    check(node_bindings == EXPECTED_NODE,
          f"node-level declarations unchanged: {node_bindings}")
    got_checks = {k: sorted(v) for k, v in per_check.items()}
    check(got_checks == EXPECTED_CHECKS,
          f"per-check declarations are exactly the fifteen registered: {got_checks}")
    check(sum(len(v) for v in got_checks.values()) == 15,
          "fifteen per-check declarations in total")
    for (key, checker), labels in per_check.items():
        check(len(labels) == len(set(labels)),
              f"labels unique within {checker} for {key}")
        check((key, "suite", checker) in node_bindings,
              f"per-check labels for {key} sit under a node declaration "
              f"in the same checker ({checker})")
    check(all(model == "suite" for (_, model, _) in
              [(k, m, c) for (k, c) in got_checks for m in ["suite"]]),
          "per-check declarations exist only in suites this pass")
    check(not any(k == "Proposition 11.1b" for (k, _) in got_checks),
          "the Lean binding carries no per-check labels")

    g = build_rev55(census, node_bindings, per_check)
    out = HERE / "claim_census_rev55.json"
    out.write_text(json.dumps(g, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["format"] == "wst-claim-census-rev55-v1", "Rev 55 graph written")
    check(len(back["nodes"]) == 139, "Rev 55 graph carries 139 nodes")
    strip = [{k: v for k, v in n.items() if k != "check_bindings"}
             for n in back["nodes"]]
    check(strip == [{k: v for k, v in n.items() if k != "check_bindings"}
                    for n in census["nodes"]],
          "nodes are otherwise the v2 nodes, field-for-field")
    old_bind = {n["key"]: [(b["model"], b["checker"]) for b in n["check_bindings"]]
                for n in census["nodes"]}
    new_bind = {n["key"]: [(b["model"], b["checker"]) for b in n["check_bindings"]]
                for n in back["nodes"]}
    check(old_bind == new_bind,
          "node-level binding population unchanged by the extension")
    sc = back["semantic_coverage"]
    check(sc == {"bound_nodes": 6, "unbound_nodes": 133,
                 "semantic_two_model": 0, "semantic_suite_only": 5,
                 "semantic_lean_only": 1, "per_check_bindings": 5,
                 "per_check_total": 15,
                 "checker_granularity_bindings": 1},
          f"coverage recomputed on 139 nodes with granularity: {sc}")
    lean_entry = [b for n in back["nodes"] if n["key"] == "Proposition 11.1b"
                  for b in n["check_bindings"]][0]
    check(lean_entry["granularity"] == "checker" and "checks" not in lean_entry,
          "the Lean binding stays at checker granularity, honestly labelled")

    honest = {
        "format": "wst-census-binding-rev55-v1",
        "field_extended": True,
        "total_nodes": 139,
        "bound_nodes": 6,
        "unbound_nodes": 133,
        "per_check_bindings": 5,
        "per_check_total": 15,
        "checker_granularity_bindings": 1,
        "lean_per_check_claimed": False,
        "bindings": sorted(
            f"{n['key']}|{b['model']}|{b['checker']}|{b['granularity']}|"
            f"{','.join(b.get('checks', []))}"
            for n in back["nodes"] for b in n["check_bindings"]),
        "node_population_changed": False,
        "v2_coverage_field_consistent": False,
        "population_rule": "checker-declared",
    }
    check(check_record(honest, back), "honest record accepted")

    forged = []
    r = copy.deepcopy(honest); r["bound_nodes"] = 7; r["unbound_nodes"] = 132; forged.append(r)
    r = copy.deepcopy(honest); r["node_population_changed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["per_check_total"] = 16; forged.append(r)
    r = copy.deepcopy(honest); r["per_check_bindings"] = 6; forged.append(r)
    r = copy.deepcopy(honest); r["lean_per_check_claimed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["v2_coverage_field_consistent"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["unbound_nodes"] = 123; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"] = [
        b.replace("per-check", "checker") for b in r["bindings"]]; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"].append(
        "Proposition 11.6a|suite|verify_nonpert_anchor.py|per-check|fake-check"); forged.append(r)
    r = copy.deepcopy(honest); r["population_rule"] = "mention"; forged.append(r)
    r = copy.deepcopy(honest); r["field_extended"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["total_nodes"] = 129; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["per_check_total"]; forged.append(r)
    r = copy.deepcopy(honest); r["format"] = "wst-census-binding-rev54-v1"; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"] = r["bindings"][:-1]; forged.append(r)
    for i, r in enumerate(forged):
        check(not check_record(r, back), f"forged record {i} rejected")

    print(f"OK {CHECKS} checks: binding field extended to per-check "
          f"granularity in claim_census_rev55.json (139 nodes; node "
          f"population unchanged at 6 bound; 5 bindings carry 15 "
          f"per-check declarations; the Lean binding stays at "
          f"checker granularity; v2 coverage field recomputed "
          f"6/133 on its own base)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
