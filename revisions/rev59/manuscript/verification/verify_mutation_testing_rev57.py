"""Rev 57 successor: mutation testing, live-extraction baseline 125.

Supersedes (does not edit) verify_mutation_testing_rev56.py (124 pin):
it fails on the Rev 57 tree only on its stale census baseline.  This
suite is the Rev 56 suite with the baseline recomputed pin moved to
125 (the live extraction, recomputed on the Rev 57 tree in the
2026-12-24 18:26 MST gate-prep run: 125 nodes, PROVED 54 /
FINITE-CHECKED 43 in the live extraction; the superseding census
total is 206 in claim_census_rev57_supersession.json) and the output
table renamed; every mutation, layer and expectation is unchanged.
Original v2 docstring follows.

S51.1 v2 (Rev 51): mutation testing follow-up -- repairs the two
gaps recorded by verify_mutation_testing_rev51 (v1):

  (1) BLIND SPOT REPAIR: v1's MUT-INTERCEPT (prose-only sign flip in
      Ch 8's Proposition 8.1 block, "ghost and intercept data" ->
      "ghost and intercept data, sign reversed") was caught by NO
      layer.  v2 adds a suite-pin for the exact Prop. 8.1 sentence
      "The conventional BRST current with the same ghost and
      intercept data therefore has neutral integrated square"
      (exactly one occurrence in Ch 8).  The same mutation is now
      caught by the suite-pin layer.

  (2) DEPENDENCY-EDGE MUTATION (not run in v1): MUT-DEP deletes, on
      a copy only, the sole cross-reference to Proposition 6.1
      inside Ch 6's Proposition 6.6 block (located mechanically via
      the census module's NODE_RE / HEAD_RE / REF_RE, not by a hand
      offset).  The census layer must lose exactly that one filtered
      dependency edge and no other.

v2 reruns all seven v1 mutations plus MUT-DEP: 8 mutations, and the
honest expectation after the repair is 8/8 caught, with the one
equivalent mutant (consistent zeta -> xi rename in Ch 11) still
accepted by every layer.

Work ONLY on copies: every mutation is applied to a full copy of
the Chapter 1-11 Markdown sources in a temporary directory.  The
original work tree is never mutated (asserted at the end by
re-reading the baseline hashes recorded at the start).

Deliverable: detection table written to
verification/mutation_testing_rev57.json.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import hashlib
import importlib.util
import json
import shutil
import sys
import tempfile
from pathlib import Path

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


WORK = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location(
    "census", WORK / "verification" / "verify_claim_census_rev51.py")
census_mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(census_mod)

INTERCEPT_PIN = ("The conventional BRST current with the same ghost "
                 "and intercept data therefore has neutral "
                 "integrated square")

STR_PINS = [(11, "289/256"), (11, "783/1280"), (11, "1/28"),
            (1, "123456789A"), (11, "GSO projector $G=(1+S)/2$"),
            (8, INTERCEPT_PIN)]


def sha_tree(root):
    out = {}
    for ch in range(1, 12):
        p = root / f"Witness_State_Theory_Chapter_{ch}.md"
        out[ch] = hashlib.sha256(p.read_bytes()).hexdigest()
    return out


def copy_tree(dst):
    for ch in range(1, 12):
        shutil.copy2(WORK / f"Witness_State_Theory_Chapter_{ch}.md",
                     dst / f"Witness_State_Theory_Chapter_{ch}.md")


def census_summary(root):
    nodes = census_mod.extract(root)
    idset = {n["key"] for n in nodes}
    by_status = {}
    for n in nodes:
        by_status[n["status"]] = by_status.get(n["status"], 0) + 1
    edges = sum(len([r for r in n["depends_on"] if r in idset])
                for n in nodes)
    dep66 = None
    for n in nodes:
        if n["key"] == "Proposition 6.6":
            dep66 = sorted(r for r in n["depends_on"] if r in idset)
    return {"total": len(nodes), "by_status": by_status,
            "edges": edges, "prop66_deps": dep66}


def layer_suite_pin(root, baseline_counts):
    caught = []
    for ch, s in STR_PINS:
        t = (root / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
            encoding="utf-8")
        if t.count(s) < baseline_counts[(ch, s)]:
            caught.append(s)
    return caught


def layer_conversion(root, baseline_counts):
    t = (root / "Witness_State_Theory_Chapter_1.md").read_text(
        encoding="utf-8")
    return t.count("123456789A") < baseline_counts[(1, "123456789A")]


MUTATIONS = [
    {"id": "MUT-COEF", "class": "coefficient", "chapter": 11,
     "old": "289/256", "new": "289/255", "occurrence": 1},
    {"id": "MUT-MULT", "class": "multiplicity", "chapter": 11,
     "old": "783/1280", "new": "783/1281", "occurrence": 1},
    {"id": "MUT-RATE", "class": "coefficient", "chapter": 11,
     "old": "(H/m_{\\rm gas})^2=1/28", "new": "(H/m_{\\rm gas})^2=1/29",
     "occurrence": 1},
    {"id": "MUT-STATUS", "class": "status", "chapter": 11,
     "old": "trusted leaf", "new": "proved leaf", "occurrence": 1},
    {"id": "MUT-CONV", "class": "conversion", "chapter": 1,
     "old": "123456789A", "new": "1234567894", "occurrence": 1},
    {"id": "MUT-PHASE", "class": "phase", "chapter": 11,
     "old": "GSO projector $G=(1+S)/2$",
     "new": "GSO projector $G=(1-S)/2$", "occurrence": 1},
    {"id": "MUT-INTERCEPT", "class": "intercept/prose", "chapter": 8,
     "old": "ghost and intercept data",
     "new": "ghost and intercept data, sign reversed", "occurrence": 1},
]

EQUIVALENT = [
    {"id": "EQ-VAR", "class": "equivalent", "chapter": 11,
     "old": "\\zeta", "new": "\\xi", "occurrence": -1},
]


def apply_mutation(root, mut):
    p = root / f"Witness_State_Theory_Chapter_{mut['chapter']}.md"
    t = p.read_text(encoding="utf-8")
    check(mut["old"] in t, f"{mut['id']}: mutation target present")
    if mut["occurrence"] == -1:
        t = t.replace(mut["old"], mut["new"])
    else:
        t = t.replace(mut["old"], mut["new"], mut["occurrence"])
    p.write_text(t, encoding="utf-8")


def apply_dep_mutation(root):
    """Delete the sole reference to Proposition 6.1 inside the
    Proposition 6.6 block of Ch 6 (block bounds replicated from the
    census extraction: next node head or next section head)."""
    p = root / "Witness_State_Theory_Chapter_6.md"
    text = p.read_text(encoding="utf-8")
    matches = list(census_mod.NODE_RE.finditer(text))
    heads = [(m.start(), m.group(1).strip())
             for m in census_mod.HEAD_RE.finditer(text)]
    done = False
    for i, m in enumerate(matches):
        if not (m.group(1) == "Proposition" and m.group(2) == "6.6"):
            continue
        end = matches[i + 1].start() if i + 1 < len(matches) else len(text)
        nh = [h for h in heads if m.start() < h[0] < end]
        if nh:
            end = nh[0][0]
        block = text[m.start():end]
        hits = [mm for mm in census_mod.REF_RE.finditer(block)
                if f"{mm.group(1).replace('Prop.', 'Proposition')} "
                   f"{mm.group(2)}" == "Proposition 6.1"]
        check(len(hits) == 1,
              "Prop. 6.6 block carries exactly one Prop. 6.1 reference")
        h = hits[0]
        new_block = block[:h.start()] + block[h.end():]
        p.write_text(text[:m.start()] + new_block + text[end:],
                     encoding="utf-8")
        done = True
        break
    check(done, "MUT-DEP: Proposition 6.6 block located")


def main():
    baseline_hashes = sha_tree(WORK)
    baseline_counts = {}
    for ch, s in STR_PINS:
        t = (WORK / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
            encoding="utf-8")
        baseline_counts[(ch, s)] = t.count(s)
        check(baseline_counts[(ch, s)] >= 1, f"string pin present: {s[:40]}")
    check(baseline_counts[(8, INTERCEPT_PIN)] == 1,
          "Prop. 8.1 intercept pin occurs exactly once in Ch 8")
    base = census_summary(WORK)
    # Rev 56 closed at 124 live-extracted nodes; the Rev 57 sections
    # added exactly one further extractable node, so the
    # live-extraction baseline is 125.  The superseding census total
    # is 206 (see claim_census_rev57_supersession.json); this suite's
    # census layer is the live extraction only, so 125 is the correct
    # pin here.  Recomputed from the live extraction, not inherited
    # from any graph file.
    check(base["total"] == 125, "baseline census total 125 (live extraction)")
    check("Proposition 6.1" in base["prop66_deps"],
          "baseline: Prop. 6.6 depends on Prop. 6.1")

    results = []
    with tempfile.TemporaryDirectory() as td:
        for mut in MUTATIONS + EQUIVALENT:
            root = Path(td) / mut["id"]
            root.mkdir()
            copy_tree(root)
            apply_mutation(root, mut)
            caught_by = []
            if layer_suite_pin(root, baseline_counts):
                caught_by.append("suite-pin")
            if census_summary(root) != base:
                caught_by.append("census")
            if mut["chapter"] == 1 and layer_conversion(
                    root, baseline_counts):
                caught_by.append("conversion")
            results.append({"id": mut["id"], "class": mut["class"],
                            "chapter": mut["chapter"],
                            "caught_by": caught_by,
                            "caught": bool(caught_by),
                            "equivalent": mut in EQUIVALENT})
        # MUT-DEP: dependency-edge deletion
        root = Path(td) / "MUT-DEP"
        root.mkdir()
        copy_tree(root)
        apply_dep_mutation(root)
        cen = census_summary(root)
        caught_by = []
        dep_detail = {"edges_baseline": base["edges"],
                      "edges_mutated": cen["edges"],
                      "prop66_lost": "Proposition 6.1"
                      not in cen["prop66_deps"]}
        if layer_suite_pin(root, baseline_counts):
            caught_by.append("suite-pin")
        if cen != base:
            caught_by.append("census")
        check(cen["edges"] == base["edges"] - 1,
              "MUT-DEP removes exactly one filtered census edge")
        check(dep_detail["prop66_lost"],
              "MUT-DEP: Prop. 6.6 no longer depends on Prop. 6.1")
        check(cen["total"] == base["total"]
              and cen["by_status"] == base["by_status"],
              "MUT-DEP changes no node count or status count")
        results.append({"id": "MUT-DEP", "class": "dependency",
                        "chapter": 6, "caught_by": caught_by,
                        "caught": bool(caught_by), "equivalent": False,
                        "detail": dep_detail})
    check(sha_tree(WORK) == baseline_hashes,
          "original work tree unchanged (copies only)")

    real = [r for r in results if not r["equivalent"]]
    equiv = [r for r in results if r["equivalent"]]
    caught = [r for r in real if r["caught"]]
    missed = [r for r in real if not r["caught"]]
    check(not any(r["caught"] for r in equiv),
          "equivalent mutant accepted by every layer")
    intercept = [r for r in real if r["id"] == "MUT-INTERCEPT"][0]
    check("suite-pin" in intercept["caught_by"],
          "blind spot repaired: MUT-INTERCEPT now caught by suite-pin")
    check(len(caught) == len(real) == 8,
          "v2 expectation: all 8 mutations caught after the repair")
    by_layer = {layer: sum(1 for r in real if layer in r["caught_by"])
                for layer in ["suite-pin", "census", "conversion"]}
    table = {"format": "wst-mutation-testing-rev57-v1",
             "mutations": results, "caught": len(caught),
             "total": len(real),
             "missed": [r["id"] for r in missed],
             "equivalent_mutants": [r["id"] for r in equiv],
             "by_layer": by_layer,
             "repairs": ["intercept-pin: Prop. 8.1 sentence pinned",
                         "dependency-edge mutation implemented (MUT-DEP)"]}
    out = WORK / "verification" / "mutation_testing_rev57.json"
    out.write_text(json.dumps(table, indent=1, ensure_ascii=False),
                   encoding="utf-8")
    check(json.loads(out.read_text(encoding="utf-8"))["total"] == 8,
          "v2 mutation table round-trips")

    def check_record(rec):
        return (set(rec.keys()) == {"format", "caught", "total", "missed"}
                and rec["format"] == "wst-mutation-testing-rev57-v1"
                and rec["total"] == len(real)
                and rec["caught"] == len(caught)
                and rec["missed"] == [r["id"] for r in missed])

    honest = {"format": "wst-mutation-testing-rev57-v1",
              "caught": len(caught), "total": len(real),
              "missed": [r["id"] for r in missed]}
    check(check_record(honest), "honest v2 record accepted")
    for i, f in enumerate([
            {**honest, "caught": honest["caught"] - 1},
            {**honest, "missed": ["MUT-INTERCEPT"]},
            {**honest, "total": honest["total"] + 1},
            {**honest, "format": "wst-mutation-testing-rev51-v1"}]):
        check(not check_record(f), f"forged v2 record {i} rejected")

    print("MUTATION_TABLE_REV57", json.dumps(
        {r["id"]: r["caught_by"] or "MISSED" for r in results}))
    print(f"CAUGHT {len(caught)}/{len(real)} BY_LAYER {by_layer}")
    print(f"CHECKS={CHECKS} PASS verify_mutation_testing_rev57")
    return 0


if __name__ == "__main__":
    sys.exit(main())
