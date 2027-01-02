#!/usr/bin/env python3
"""Rev 54, Section 11.6.158 (item T44.7, frontier F53.7): the census
claim-to-check BINDING FIELD is registered, and semantic coverage
becomes measurable.

Section 11.6.149 fenced semantic second-model coverage as
unmeasurable in the Rev 53 graph format: the graph's edges are
claim-to-claim dependencies and its only coverage field is the
bare-id string field; no field binds a claim node to the checkers
that check it.  This suite registers the missing field and states
the only population rule under which its values are evidence.

REGISTRATION.  The new graph file claim_census_rev54.json (format
wst-claim-census-rev54-v1) carries every Rev 53 node unchanged except
for one added field per node:

    check_bindings: a list of {"model": "suite"|"lean",
                               "checker": <file name>}

POPULATION RULE (checker-declared).  A binding entry exists only
where the checker file itself carries an explicit declaration line

    # WST-BINDING: <node key>          (Python suites)
    -- WST-BINDING: <node key>         (Lean sources)

placed by the checker's author as the statement "this checker
checks this claim".  Mentions do NOT populate the field: a node key
occurring in a checker's header, docstring or body -- as a
cross-reference, a dependency, a source citation or a regression
target -- is a mention, exactly the string-level evidence Section
11.6.149 fenced.  Census suites are excluded as checkers (they list
node keys verbatim; a declaration there would be self-certifying).

POPULATION AS REGISTERED.  Six declarations exist in the corpora,
each in a checker whose code recomputes the named proposition:
verify_s_consequence.py declares Proposition 8.2 (it recomputes
Prop. 8.2 in the u coordinate); verify_rate_data.py declares
Proposition 11.3a (the data theorem it checks); verify_no_go_
extension.py declares Propositions 11.4a, 11.4b and 11.4c (the three
propositions of Section 11.4.3, each checked by name in its code);
ZeroTypeKernel.lean declares Proposition 11.1b (its expr_sound is
Prop. 11.1b in kernel form).  Semantic coverage is therefore now
MEASURABLE and measures, on the 129-node graph: bound nodes 6,
unbound 123; semantic suite-only 5, Lean-only 1, two-model 0.  The
64 node keys named in checker headers are NOT bindings: e.g.
Proposition 11.6a is named in the headers of more than ten checkers
(as the dependency their records hang from) and carries no binding.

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


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def is_checker(p):
    return "census" not in p.name and p.name != Path(__file__).name


def scan():
    """Return (bindings, header_mentions) over the checker corpora."""
    bindings = set()
    mentions = {}
    suite_files = [p for p in sorted((WORK / "verification").glob("verify_*.py"))
                   if is_checker(p)]
    lean_files = sorted((WORK / "formal").glob("*.lean"))
    for model, group in (("suite", suite_files), ("lean", lean_files)):
        for p in group:
            txt = p.read_text(encoding="utf-8", errors="ignore")
            for line in txt.splitlines():
                m = DECL.match(line.strip())
                if m:
                    bindings.add((m.group(1), model, p.name))
            head = "\n".join(txt.splitlines()[:45])
            mentions[p.name] = head
    return bindings, mentions


EXPECTED = {
    ("Proposition 8.2", "suite", "verify_s_consequence.py"),
    ("Proposition 11.3a", "suite", "verify_rate_data.py"),
    ("Proposition 11.4a", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4b", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4c", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.1b", "lean", "ZeroTypeKernel.lean"),
}


def build_rev54(census, bindings):
    g = copy.deepcopy(census)
    g["format"] = "wst-claim-census-rev54-v1"
    g["binding_rule"] = (
        "check_bindings is populated only by a checker-declared "
        "WST-BINDING line in the checker file itself; mentions never "
        "populate it; census suites are excluded as checkers")
    by_key = {}
    for key, model, checker in bindings:
        by_key.setdefault(key, []).append({"model": model, "checker": checker})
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
    g["semantic_coverage"] = {
        "bound_nodes": len(bound),
        "unbound_nodes": len(g["nodes"]) - len(bound),
        "semantic_two_model": cats["two"],
        "semantic_suite_only": cats["suite"],
        "semantic_lean_only": cats["lean"],
    }
    return g


def check_record(rec, g):
    sc = g["semantic_coverage"]
    want_bindings = sorted(
        f"{n['key']}|{b['model']}|{b['checker']}"
        for n in g["nodes"] for b in n["check_bindings"])
    if set(rec.keys()) != {"format", "field_registered", "total_nodes",
                           "bound_nodes", "unbound_nodes",
                           "semantic_two_model", "semantic_suite_only",
                           "semantic_lean_only", "bindings",
                           "mentions_count_as_bindings",
                           "census_checkers_excluded",
                           "population_rule"}:
        return False
    if rec["format"] != "wst-census-binding-rev54-v1":
        return False
    if rec["field_registered"] is not True:
        return False
    if rec["total_nodes"] != len(g["nodes"]):
        return False
    if rec["bound_nodes"] != sc["bound_nodes"]:
        return False
    if rec["unbound_nodes"] != sc["unbound_nodes"]:
        return False
    if rec["bound_nodes"] + rec["unbound_nodes"] != rec["total_nodes"]:
        return False
    if rec["semantic_two_model"] != sc["semantic_two_model"]:
        return False
    if rec["semantic_suite_only"] != sc["semantic_suite_only"]:
        return False
    if rec["semantic_lean_only"] != sc["semantic_lean_only"]:
        return False
    if rec["bindings"] != want_bindings:
        return False
    if rec["mentions_count_as_bindings"] is not False:
        return False
    if rec["census_checkers_excluded"] is not True:
        return False
    if rec["population_rule"] != "checker-declared":
        return False
    return True


def main():
    census = json.loads(
        (HERE / "claim_census_rev53.json").read_text(encoding="utf-8"))
    check(census["format"] == "wst-claim-census-rev53-v1", "Rev 53 graph read")
    check(len(census["nodes"]) == 129, "Rev 53 graph carries 129 nodes")
    check(all("check_bindings" not in n for n in census["nodes"]),
          "the Rev 53 format has no binding field (registration is new)")

    bindings, mentions = scan()
    check(bindings == EXPECTED,
          f"the declared bindings are exactly the six registered: {bindings}")
    keys_bound = {k for k, _, _ in bindings}
    check(len(keys_bound) == 6, "six distinct nodes bound")

    # Mentions manufacture nothing: many keys are named in checker
    # headers, and the most-mentioned node carries no binding.
    keys = {n["key"] for n in census["nodes"]}
    mentioned = {k for head in mentions.values() for k in keys if k in head}
    check(len(mentioned) >= 50,
          f"header mentions name {len(mentioned)} node keys (not bindings)")
    heads_116a = [f for f, h in mentions.items() if "Proposition 11.6a" in h]
    check(len(heads_116a) >= 10,
          "Proposition 11.6a is header-mentioned by many checkers")
    check("Proposition 11.6a" not in keys_bound,
          "Proposition 11.6a carries NO binding despite the mentions")

    # A declaration inside a census-named file is excluded by rule:
    # the scanner's checker predicate rejects it before scanning.
    fake = Path("verify_census_fake.py")
    check(not is_checker(fake), "census suites are excluded as checkers")

    g = build_rev54(census, bindings)
    out = HERE / "claim_census_rev54.json"
    out.write_text(json.dumps(g, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["format"] == "wst-claim-census-rev54-v1", "Rev 54 graph written")
    check(len(back["nodes"]) == 129, "Rev 54 graph carries 129 nodes")
    check(all("check_bindings" in n for n in back["nodes"]),
          "every node carries the registered field")
    strip = [{k: v for k, v in n.items() if k != "check_bindings"}
             for n in back["nodes"]]
    orig = census["nodes"]
    check(all({k: v for k, v in o.items()} ==
              {k: v for k, v in s.items() if k in o}
              for o, s in zip(orig, strip)),
          "nodes are otherwise the Rev 53 nodes, field-for-field")
    sc = back["semantic_coverage"]
    check(sc == {"bound_nodes": 6, "unbound_nodes": 123,
                 "semantic_two_model": 0, "semantic_suite_only": 5,
                 "semantic_lean_only": 1},
          f"semantic coverage measured exactly: {sc}")

    honest = {
        "format": "wst-census-binding-rev54-v1",
        "field_registered": True,
        "total_nodes": 129,
        "bound_nodes": 6,
        "unbound_nodes": 123,
        "semantic_two_model": 0,
        "semantic_suite_only": 5,
        "semantic_lean_only": 1,
        "bindings": sorted(f"{k}|{m}|{c}" for k, m, c in EXPECTED),
        "mentions_count_as_bindings": False,
        "census_checkers_excluded": True,
        "population_rule": "checker-declared",
    }
    check(check_record(honest, back), "honest record accepted")

    forged = []
    r = copy.deepcopy(honest); r["bound_nodes"] = 129; r["unbound_nodes"] = 0; forged.append(r)
    r = copy.deepcopy(honest); r["mentions_count_as_bindings"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["semantic_two_model"] = 8; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"].append(
        "Proposition 11.6a|suite|verify_nonpert_anchor.py"); r["bound_nodes"] = 7; r["unbound_nodes"] = 122; forged.append(r)
    r = copy.deepcopy(honest); r["population_rule"] = "mention"; forged.append(r)
    r = copy.deepcopy(honest); r["census_checkers_excluded"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["field_registered"] = False; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"] = [
        b.replace("verify_s_consequence.py", "verify_rate_data.py")
        for b in r["bindings"]]; forged.append(r)
    r = copy.deepcopy(honest); r["semantic_lean_only"] = 0; forged.append(r)
    r = copy.deepcopy(honest); r["total_nodes"] = 120; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["population_rule"]; forged.append(r)
    r = copy.deepcopy(honest); r["format"] = "wst-census-binding-rev53-v1"; forged.append(r)
    r = copy.deepcopy(honest); r["bindings"] = r["bindings"][:-1]; forged.append(r)
    for i, r in enumerate(forged):
        check(not check_record(r, back), f"forged record {i} rejected")

    print(f"OK {CHECKS} checks: claim-to-check binding field registered "
          f"in claim_census_rev54.json (129 nodes); semantic coverage "
          f"measurable and measured (bound 6: suite-only 5, Lean-only 1, "
          f"two-model 0); mentions populate nothing")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
