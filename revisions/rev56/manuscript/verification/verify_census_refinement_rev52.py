#!/usr/bin/env python3
"""Rev 52, Section 11.6.145 (item T42.7, frontier F51.7): the census
status-rule refinement.

The Rev 51 census v2 (claim_census_rev51_v2.json, 119 nodes) assigns
CONDITIONAL as a FALLBACK: a node whose block carries no open marker,
no imported-leaf marker, no finite-checked marker and no proof
terminator.  23 of 119 nodes land in that bucket, and the bucket mixes
three mechanically distinguishable kinds of node.  This suite splits
it by features read off each node's own block in the chapter sources:

  DEFINITIONAL        kind is Definition (a definition is not proved
                      or disproved; it fixes a convention under its
                      stated scope) -- 5 nodes;
  INLINE-PROOF        kind is not Definition, the block carries an
                      explicit *Proof.* argument, and only the proof
                      terminator is absent -- 15 nodes;
  RESIDUAL-CONDITIONAL  neither: no proof block located in the node's
                      own block at all -- 3 nodes, named exactly.

The split is exhaustive and disjoint over the 23, asserted key by key.

SECOND-MODEL COVERAGE.  The v1/v2 coverage field is computed by
BARE-ID SUBSTRING MENTION (the node's id string occurring anywhere in
the concatenated suite sources, or in the concatenated Lean sources).
Two consequences are proved from the graph file itself:
  (a) the category is kind-blind: the four bare ids shared by two
      distinct (kind, id) nodes (11.1, 11.2, 11.3, 11.4) carry
      IDENTICAL coverage lists on both nodes, so the field measures
      coverage of the bare id, not of the kind-qualified claim;
  (b) the suite-and-Lean (two-model) category IS measured at the
      bare-id level: 22 nodes carry both, 91 suite only, 0 Lean only,
      6 neither.  What remains unmeasured is kind-qualified
      second-model coverage: no field of the v2 graph separates the
      two nodes sharing a bare id, so a record asserting it is
      rejected here.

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


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


NODE_RE = re.compile(
    r"\*\*(Proposition|Theorem|Lemma|Corollary|Definition) "
    r"([0-9]+(?:\.[0-9]+)+[a-z]?)(?: \(([^)]*)\))?\.\*\*")
HEAD_RE = re.compile(r"^## (.+)$", re.M)

DEFINITIONAL = ["Definition 11.1", "Definition 11.2", "Definition 11.3",
                "Definition 11.4", "Definition 11.15"]
INLINE_PROOF = ["Proposition 1.1", "Proposition 1.2", "Proposition 1.3",
                "Proposition 1.4", "Proposition 2.1", "Proposition 2.2",
                "Proposition 2.3", "Proposition 2.4", "Proposition 2.5",
                "Proposition 11.5a", "Proposition 11.5c",
                "Proposition 11.5d", "Proposition 11.6a",
                "Proposition 11.6f", "Proposition 11.6g"]
RESIDUAL = ["Proposition 3.2", "Proposition 11.2a", "Proposition 11.5b"]


def blocks_by_key():
    out = {}
    for ch in range(1, 12):
        text = (WORK / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
            encoding="utf-8")
        ms = list(NODE_RE.finditer(text))
        heads = [(m.start(), m.group(1)) for m in HEAD_RE.finditer(text)]
        for i, m in enumerate(ms):
            end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
            nh = [h for h in heads if m.start() < h[0] < end]
            if nh:
                end = nh[0][0]
            out[f"{m.group(1)} {m.group(2)}"] = text[m.start():end]
    return out


def refine(node, block):
    if node["kind"] == "Definition":
        return "DEFINITIONAL"
    if "*Proof.*" in block:
        return "INLINE-PROOF"
    return "RESIDUAL-CONDITIONAL"


def build_refinement(census, blocks):
    cond = [n for n in census["nodes"] if n["status"] == "CONDITIONAL"]
    split = {}
    for n in cond:
        split[n["key"]] = refine(n, blocks[n["key"]])
    cov = {}
    for n in census["nodes"]:
        c = tuple(n["checker_coverage"])
        cov[c] = cov.get(c, 0) + 1
    by_id = {}
    for n in census["nodes"]:
        by_id.setdefault(n["id"], []).append(n)
    shared = {k: v for k, v in by_id.items() if len(v) > 1}
    return split, cov, shared


def check_record(rec, census, split, cov, shared):
    if set(rec.keys()) != {"format", "conditional_total", "definitional",
                           "inline_proof", "residual_conditional",
                           "residual_keys", "two_model_nodes",
                           "single_model_nodes", "uncovered_nodes",
                           "shared_bare_ids",
                           "kind_qualified_second_model_measured"}:
        return False
    if rec["format"] != "wst-census-refinement-rev52-v1":
        return False
    if rec["conditional_total"] != sum(
            1 for n in census["nodes"] if n["status"] == "CONDITIONAL"):
        return False
    if rec["definitional"] != sum(
            1 for v in split.values() if v == "DEFINITIONAL"):
        return False
    if rec["inline_proof"] != sum(
            1 for v in split.values() if v == "INLINE-PROOF"):
        return False
    if rec["residual_conditional"] != sum(
            1 for v in split.values() if v == "RESIDUAL-CONDITIONAL"):
        return False
    if rec["residual_keys"] != sorted(
            k for k, v in split.items() if v == "RESIDUAL-CONDITIONAL"):
        return False
    if rec["definitional"] + rec["inline_proof"] \
            + rec["residual_conditional"] != rec["conditional_total"]:
        return False
    both = cov.get(("suite", "lean"), 0)
    if rec["two_model_nodes"] != both:
        return False
    if rec["single_model_nodes"] != cov.get(("suite",), 0) \
            + cov.get(("lean",), 0):
        return False
    if rec["uncovered_nodes"] != cov.get(("none",), 0):
        return False
    if rec["shared_bare_ids"] != sorted(shared.keys()):
        return False
    if rec["kind_qualified_second_model_measured"] is not False:
        return False
    return True


def main():
    census = json.loads((HERE / "claim_census_rev51_v2.json").read_text(
        encoding="utf-8"))
    blocks = blocks_by_key()
    split, cov, shared = build_refinement(census, blocks)

    # census v2 baseline, exact
    check(census["counts"]["total_nodes"] == 119, "census total 119")
    check(census["counts"]["status_CONDITIONAL"] == 23,
          "CONDITIONAL fallback bucket is 23 of 119")
    check(len(split) == 23, "refinement covers exactly the 23")

    # the split, key by key
    check(sorted(k for k, v in split.items()
                 if v == "DEFINITIONAL") == sorted(DEFINITIONAL),
          "DEFINITIONAL keys exact (5 Definitions)")
    check(sorted(k for k, v in split.items()
                 if v == "INLINE-PROOF") == sorted(INLINE_PROOF),
          "INLINE-PROOF keys exact (15 proof blocks, no terminator)")
    check(sorted(k for k, v in split.items()
                 if v == "RESIDUAL-CONDITIONAL") == sorted(RESIDUAL),
          "RESIDUAL keys exact (3 named nodes)")
    check(5 + 15 + 3 == 23, "split sums to the bucket")

    # feature witnesses, read off the blocks themselves
    for k in INLINE_PROOF:
        check("*Proof.*" in blocks[k], f"{k} carries a proof block")
        check("□" not in blocks[k] and "\\square" not in blocks[k],
              f"{k} carries no proof terminator")
    for k in RESIDUAL:
        check("*Proof.*" not in blocks[k],
              f"{k} carries no proof block in its own block")
    for k in DEFINITIONAL:
        check(k.startswith("Definition"), f"{k} is a Definition")

    # second-model coverage: measured at bare-id level, kind-blind
    check(cov.get(("suite", "lean"), 0) == 22, "two-model nodes 22")
    check(cov.get(("suite",), 0) == 91, "suite-only nodes 91")
    check(cov.get(("lean",), 0) == 0, "lean-only nodes 0")
    check(cov.get(("none",), 0) == 6, "uncovered nodes 6")
    check(22 + 91 + 0 + 6 == 119, "coverage categories sum to 119")
    check(sorted(shared.keys()) == ["11.1", "11.2", "11.3", "11.4"],
          "exactly four bare ids are shared by two nodes")
    for bare, ns in shared.items():
        check(len(ns) == 2, f"bare id {bare} shared by exactly two nodes")
        check(ns[0]["checker_coverage"] == ns[1]["checker_coverage"],
              f"bare id {bare}: coverage identical on both kind-qualified"
              " nodes -- the field is kind-blind")

    honest = {
        "format": "wst-census-refinement-rev52-v1",
        "conditional_total": 23,
        "definitional": 5,
        "inline_proof": 15,
        "residual_conditional": 3,
        "residual_keys": sorted(RESIDUAL),
        "two_model_nodes": 22,
        "single_model_nodes": 91,
        "uncovered_nodes": 6,
        "shared_bare_ids": ["11.1", "11.2", "11.3", "11.4"],
        "kind_qualified_second_model_measured": False,
    }
    check(check_record(honest, census, split, cov, shared),
          "honest refinement record accepted")

    forged = []
    f = copy.deepcopy(honest); f["definitional"] = 6; forged.append(f)
    f = copy.deepcopy(honest); f["inline_proof"] = 14; forged.append(f)
    f = copy.deepcopy(honest)
    f["residual_keys"] = ["Proposition 3.2", "Proposition 11.2a",
                          "Proposition 11.5a"]; forged.append(f)
    f = copy.deepcopy(honest)
    f["kind_qualified_second_model_measured"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["two_model_nodes"] = 23; forged.append(f)
    f = copy.deepcopy(honest); f["shared_bare_ids"] = ["11.1", "11.2"]
    forged.append(f)
    f = copy.deepcopy(honest); f["conditional_total"] = 119
    forged.append(f)
    f = copy.deepcopy(honest); del f["uncovered_nodes"]; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not check_record(f, census, split, cov, shared),
              f"forged record {i} rejected")

    print(f"OK verify_census_refinement_rev52: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
