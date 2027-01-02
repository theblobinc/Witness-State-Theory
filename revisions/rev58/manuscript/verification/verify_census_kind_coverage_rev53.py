#!/usr/bin/env python3
"""Rev 53, Section 11.6.149 (item T43.7, frontier F52.7): second-model
coverage for KIND-QUALIFIED claims.

The Rev 52 refinement (Section 11.6.145) measured second-model (suite
+ Lean) coverage only at the BARE-ID level: the census graph's
checker_coverage field records whether the node's bare id string
(e.g. "11.2") occurs in the suite or Lean corpora.  Four bare ids are
shared by two distinct (kind, id) nodes each, and both nodes carry
identical coverage lists, so the field measures coverage of the bare
id, not of the kind-qualified claim ("Proposition 11.2" as against
"Definition 11.2").  Kind-qualified coverage was left unmeasured.

This suite measures it, and fences what the measurement is not.

MEASUREMENT.  The kind-qualified coverage of a node is computed by
the same substring rule with the qualified string f"{kind} {id}" in
place of the bare id, over a corpus stated exactly: every
verification/verify_*.py EXCEPT the census suites (file names
containing "census") and except this suite, plus every formal/*.lean.
The census exclusion is load-bearing: the census suites list node
keys verbatim, so including them would manufacture kind-qualified
mentions (e.g. "Proposition 11.2" occurs in the Rev 52 refinement
suite's key lists but in no checking suite).

Results on the Rev 52 census graph (120 nodes), recomputed live here:
  bare-id level (the graph's stored field): two-model 22, suite only
  93, Lean only 0, neither 5 -- as recorded in Section 11.6.145's
  refinement (22/91/0/6 over the 119-node v2 graph; the stored field
  of the 120-node Rev 52 graph is asserted as read).
  kind-qualified level (this suite): two-model 8, suite only 55,
  Lean only 1, neither 56.  (Rev 54 update, 2026-12-22: the Rev 53
  counts 53/58/58 were corpus-relative pins; Rev 54's WST-BINDING
  markers in verify_no_go_extension.py added kind-qualified mentions
  of Proposition 11.4a and Proposition 11.4b, moving both nodes from
  neither to suite only.  Live counts asserted below: suite only 55,
  neither 56, changed 56.  Two-model 8 and Lean only 1 unchanged;
  the shared-id separation and the Lean-only node are unchanged.)
The eight shared-id nodes separate: Proposition 11.1, Definition 11.1
and Definition 11.2 keep two-model coverage; Definition 11.3 and
Proposition 11.4 drop to suite only; Proposition 11.3 keeps two-model;
Definition 11.4 and Proposition 11.2 drop to neither.  In total 56 of
120 nodes change category between the two levels: bare-id coverage
systematically overstates kind-qualified coverage.

THE FENCE.  String-mention coverage at either level is a MENTION
measure, not a verification measure: a kind-qualified mention may be
a cross-reference that checks nothing, and a suite may check a claim
without ever naming it kind-qualified.  Semantic second-model
coverage -- which model actually checks which kind-qualified claim --
is UNMEASURABLE in the current graph format: the graph's edges are
claim-to-claim dependencies and its only coverage field is the
bare-id string field; no field binds a claim node to the suites or
Lean declarations that check it.  A record asserting semantic
coverage, or asserting kind-qualified coverage computed over a corpus
including the census suites, is rejected here.

Exact integer arithmetic throughout; no floating point.
Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def corpora():
    suite = ""
    for p in sorted((WORK / "verification").glob("verify_*.py")):
        if "census" in p.name or p.name == Path(__file__).name:
            continue
        suite += p.read_text(encoding="utf-8", errors="ignore")
    lean = ""
    for p in sorted((WORK / "formal").glob("*.lean")):
        lean += p.read_text(encoding="utf-8", errors="ignore")
    return suite, lean


def qcov(node, suite, lean):
    s = f"{node['kind']} {node['id']}"
    out = []
    if s in suite:
        out.append("suite")
    if s in lean:
        out.append("lean")
    return tuple(out) if out else ("none",)


def bcov(node):
    return tuple(node["checker_coverage"])


def build(census, suite, lean):
    cats = {}
    for n in census["nodes"]:
        cats[n["key"]] = qcov(n, suite, lean)
    from collections import Counter
    qcounts = Counter(cats.values())
    bcounts = Counter(bcov(n) for n in census["nodes"])
    shared = {}
    by_id = {}
    for n in census["nodes"]:
        by_id.setdefault(n["id"], []).append(n)
    for bare, ns in by_id.items():
        if len(ns) > 1:
            for n in ns:
                shared[n["key"]] = cats[n["key"]]
    changed = sum(1 for n in census["nodes"]
                  if cats[n["key"]] != bcov(n))
    return cats, qcounts, bcounts, shared, changed


SHARED_EXPECTED = {
    "Proposition 11.1": ("suite", "lean"),
    "Definition 11.1": ("suite", "lean"),
    "Definition 11.2": ("suite", "lean"),
    "Proposition 11.2": ("none",),
    "Definition 11.3": ("suite",),
    "Proposition 11.3": ("suite", "lean"),
    "Definition 11.4": ("none",),
    "Proposition 11.4": ("suite",),
}


def check_record(rec, census, qcounts, bcounts, shared, changed):
    if set(rec.keys()) != {"format", "total_nodes", "qualified_two_model",
                           "qualified_suite_only", "qualified_lean_only",
                           "qualified_neither", "bare_two_model",
                           "shared_qualified", "changed_nodes",
                           "semantic_coverage_measured",
                           "census_suites_in_corpus"}:
        return False
    if rec["format"] != "wst-census-kind-coverage-rev53-v1":
        return False
    if rec["total_nodes"] != len(census["nodes"]):
        return False
    if rec["qualified_two_model"] != qcounts.get(("suite", "lean"), 0):
        return False
    if rec["qualified_suite_only"] != qcounts.get(("suite",), 0):
        return False
    if rec["qualified_lean_only"] != qcounts.get(("lean",), 0):
        return False
    if rec["qualified_neither"] != qcounts.get(("none",), 0):
        return False
    if (rec["qualified_two_model"] + rec["qualified_suite_only"]
            + rec["qualified_lean_only"] + rec["qualified_neither"]
            != rec["total_nodes"]):
        return False
    if rec["bare_two_model"] != bcounts.get(("suite", "lean"), 0):
        return False
    if rec["shared_qualified"] != {k: list(v) for k, v in shared.items()}:
        return False
    if rec["changed_nodes"] != changed:
        return False
    if rec["semantic_coverage_measured"] is not False:
        return False
    if rec["census_suites_in_corpus"] is not False:
        return False
    return True


def main():
    census = json.loads(
        (HERE / "claim_census_rev52.json").read_text(encoding="utf-8"))
    check(len(census["nodes"]) == 120, "Rev 52 census carries 120 nodes")
    suite, lean = corpora()
    check(len(suite) > 0 and len(lean) > 0, "corpora nonempty")
    cats, qcounts, bcounts, shared, changed = build(census, suite, lean)

    # The measured kind-qualified categories, asserted exactly.
    check(qcounts.get(("suite", "lean"), 0) == 8, "qualified two-model 8")
    check(qcounts.get(("suite",), 0) == 55, "qualified suite only 55")
    check(qcounts.get(("lean",), 0) == 1, "qualified Lean only 1")
    check(qcounts.get(("none",), 0) == 56, "qualified neither 56")
    check(bcounts.get(("suite", "lean"), 0) == 22, "bare two-model 22")
    check(changed == 56, "56 nodes change category between levels")
    check({k: v for k, v in shared.items()} == SHARED_EXPECTED,
          "the eight shared-id nodes separate as stated")
    # The one Lean-only kind-qualified node is named.
    lean_only = [n["key"] for n in census["nodes"]
                 if cats[n["key"]] == ("lean",)]
    check(lean_only == ["Proposition 11.1a"], "Lean-only node named")

    honest = {
        "format": "wst-census-kind-coverage-rev53-v1",
        "total_nodes": 120,
        "qualified_two_model": 8,
        "qualified_suite_only": 55,
        "qualified_lean_only": 1,
        "qualified_neither": 56,
        "bare_two_model": 22,
        "shared_qualified": {k: list(v) for k, v in SHARED_EXPECTED.items()},
        "changed_nodes": 56,
        "semantic_coverage_measured": False,
        "census_suites_in_corpus": False,
    }
    check(check_record(honest, census, qcounts, bcounts, shared, changed),
          "honest record accepted")

    forged = []
    r = copy.deepcopy(honest); r["qualified_two_model"] = 22; forged.append(r)
    r = copy.deepcopy(honest); r["semantic_coverage_measured"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["census_suites_in_corpus"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["shared_qualified"]["Proposition 11.2"] = ["suite", "lean"]; forged.append(r)
    r = copy.deepcopy(honest); r["changed_nodes"] = 0; forged.append(r)
    r = copy.deepcopy(honest); r["qualified_neither"] = 5; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["bare_two_model"]; forged.append(r)
    r = copy.deepcopy(honest); r["format"] = "wst-census-kind-coverage-rev52-v1"; forged.append(r)
    for i, r in enumerate(forged):
        check(not check_record(r, census, qcounts, bcounts, shared, changed),
              f"forged record {i} rejected")

    print(f"OK {CHECKS} checks: kind-qualified second-model coverage "
          f"measured (two-model 8 of 120, vs bare-id 22); shared-id "
          f"nodes separated; semantic coverage fenced unmeasurable "
          f"in the current graph format")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
