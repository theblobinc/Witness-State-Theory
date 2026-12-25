#!/usr/bin/env python3
"""Rev 56, Section 11.6.185 (item T46.12, frontier F55.15): the census
supersession -- the ten carried two-letter ids are registered into a
superseding graph, and the two colliding instances are fenced with
the reason a renumbering is not made in this item.

THE CARRIED SET.  The Rev 55 registration (Sec. 11.6.174) carried
three ids to this supersession by the self-carriage rule: 11.6fx
(its own proposition), 11.6fy and 11.6fz (the T45.13/T45.14
propositions, gate-prep amendment).  Rev 56's own drafting items
carried seven more by the same rule, recorded in each item's Status:
11.6ga (T46.1, Sec. 11.6.177), 11.6gb (T46.3, Sec. 11.6.178),
11.6gc (T46.4, Sec. 11.6.179), 11.6gd (T46.7, Sec. 11.6.181),
11.6ge (T46.9, Sec. 11.6.182), 11.6gf (T46.10, Sec. 11.6.183) and
11.6gg (T46.11, Sec. 11.6.184).  A live extraction of the Rev 56
Chapter 11 text finds 80 distinct two-letter proposition ids; the
binding graph (claim_census_rev56_binding.json, 192 nodes) carries
70 of them, so the carried ten are exactly the unregistered set.

REGISTRATION RULE.  As in the Rev 55 registration: each new node is
extracted from its own bold header block in the live text (section,
title, status by the declared v1 rule, depends_on from
kind-qualified references resolving in the merged graph,
section_refs, checker coverage over the suite/Lean corpora with
census suites excluded by name).  No WST-BINDING declaration names
any of the ten keys, so the binding population is unchanged at 11
bound of 202.  One fibre field is new: Proposition 11.6gg computes
the residual fibres over the fibres of sizes eight, four and two
registered at Proposition 11.6fw, so it carries fibre_size 8 (the
largest, per the multi-fibre rule) with a basis naming the
residuals; every other new node carries fibre_size null.

THE COLLISIONS, FENCED WITH THE RENUMBERING REASON.  The two shared
ids stand exactly as the Rev 55 registration found them (11.6et at
Secs. 11.6.140/11.6.143; 11.6es at Secs. 11.6.138/11.6.142).
T46.12 permits resolution by text renumbering or a fence stating why
a renumbering is not made.  The fence is this: a proposition id in
this book is a cross-revision citation key.  The shared ids are
cited, as identifiers of specific claims, in the released Rev 51-55
packages, in live suites and in the frontier passes (the suite
counts the citing files in this tree).  Renumbering one instance in
Rev 56 alone would leave the same claim carrying two different ids
in two released-or-staged revisions and the other claim's citations
ambiguous as to revision; renumbering consistently across the
released packages is not available to this campaign (Hugh's shipped
packages and released trees are the record and are never edited),
and a manuscript-wide renumbering with its own gate and changelog
is a separate correction item, not a census registration act.  Both
instances therefore remain unregistered under their shared keys,
each fenced with its section, and registration is complete for
every distinct (kind, id) key the live text carries.

SELF-CARRIAGE.  This item's own proposition, 11.6gh (Sec. 11.6.185),
is excluded from the registered set by name and carried to the next
census supersession, as every prior item's proposition was.  The
single-letter Section 11.5 propositions 11.5q and 11.5r are not
two-letter census ids and are not registered here (recorded for
11.5q already at Sec. 11.6.181).

The merged graph (192 + 10 = 202 nodes) has its counts, chapter
table, dependency edges, downstream weights, import closure and
semantic coverage recomputed from the graph, never hand-typed.
Output: claim_census_rev56_supersession.json (format
wst-claim-census-rev56-supersession-v1), superseding
claim_census_rev56_binding.json without editing it.

Exact integer arithmetic throughout; no floating point except the
carried import_closure_fraction, recomputed as clean/total.
Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import importlib.util
import json
import re
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent

spec = importlib.util.spec_from_file_location(
    "census_v1", HERE / "verify_claim_census_rev51.py")
v1 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v1)

CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


NODE2_RE = re.compile(
    r"\*\*(Proposition|Theorem|Lemma|Corollary|Definition) "
    r"([0-9]+(?:\.[0-9]+)+[a-z]{0,2})(?: \(([^)]*)\))?\.\*\*")
HEAD_RE = re.compile(r"^## (.+)$", re.M)
IDS2_RE = re.compile(r"\*\*Proposition ([0-9]+\.[0-9]+[a-z]{2})\b")

EXPECTED_NEW = ["11.6fx", "11.6fy", "11.6fz", "11.6ga", "11.6gb",
                "11.6gc", "11.6gd", "11.6ge", "11.6gf", "11.6gg"]
NEW_SECTION = {"11.6fx": "11.6.174", "11.6fy": "11.6.175",
               "11.6fz": "11.6.176", "11.6ga": "11.6.177",
               "11.6gb": "11.6.178", "11.6gc": "11.6.179",
               "11.6gd": "11.6.181", "11.6ge": "11.6.182",
               "11.6gf": "11.6.183", "11.6gg": "11.6.184"}
NEW_REV = {"11.6fx": 55, "11.6fy": 55, "11.6fz": 55}
SELF_CARRIED = "11.6gh"
FENCED = [
    "Proposition 11.6et of Sec. 11.6.140 (scan proposition; id shared "
    "with the registered D0 tenth pass of Sec. 11.6.143)",
    "Proposition 11.6es of Sec. 11.6.138 (three-remainders proposition; "
    "id shared with the registered Sec. 11.6.142 instance)",
]
REGISTER_INSTANCE = {"11.6et": "11.6.143", "11.6es": "11.6.142"}


def extract_instances(text):
    ms = list(NODE2_RE.finditer(text))
    heads = [(m.start(), m.group(1).strip())
             for m in HEAD_RE.finditer(text)]

    def section_of(m):
        sec = [h for p, h in heads if p < m.start()][-1]
        sm = re.match(r"([0-9]+(?:\.[0-9]+)*)", sec)
        return sm.group(1) if sm else ""

    def block_of(i):
        m = ms[i]
        end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
        nxt = [h for h in heads if m.start() < h[0] < end]
        if nxt:
            end = nxt[0][0]
        return text[m.start():end]

    out = []
    for i, m in enumerate(ms):
        out.append({"kind": m.group(1), "id": m.group(2),
                    "title": (m.group(3) or "").strip(),
                    "section": section_of(m), "block": block_of(i)})
    return out


def main():
    base = json.loads((HERE / "claim_census_rev56_binding.json").read_text())
    check(base["format"] == "wst-claim-census-rev56-binding-v1",
          "base graph read")
    check(len(base["nodes"]) == 192, "base graph carries 192 nodes")
    check(base["semantic_coverage"]["bound_nodes"] == 11,
          "base binding population is 11 bound of 192")

    text = (WORK / "Witness_State_Theory_Chapter_11.md").read_text(
        encoding="utf-8")
    ids2_live = set(IDS2_RE.findall(text))
    reg_ids = {n["id"] for n in base["nodes"]
               if re.fullmatch(r"[0-9]+\.[0-9]+[a-z]{2}", n["id"])}
    check(len(ids2_live) == 81,
          "81 distinct two-letter ids live (80 carried-era + this "
          "item's own 11.6gh)")
    check(len(reg_ids) == 70, "70 two-letter ids already registered")
    unreg = sorted(ids2_live - reg_ids - {SELF_CARRIED})
    check(unreg == EXPECTED_NEW,
          f"live unregistered set is exactly the carried ten: {unreg}")

    inst = extract_instances(text)
    by_id = {}
    for it in inst:
        if it["kind"] == "Proposition":
            by_id.setdefault(it["id"], []).append(it)
    check(len(by_id["11.6et"]) == 2, "exactly two propositions carry 11.6et")
    check(len(by_id["11.6es"]) == 2, "exactly two propositions carry 11.6es")
    check({i["section"] for i in by_id["11.6et"]} == {"11.6.140", "11.6.143"},
          "11.6et instances at Secs. 11.6.140 and 11.6.143")
    check({i["section"] for i in by_id["11.6es"]} == {"11.6.138", "11.6.142"},
          "11.6es instances at Secs. 11.6.138 and 11.6.142")
    coll_id_sets = {pid for pid, lst in by_id.items() if len(lst) > 1
                    and re.fullmatch(r"[0-9]+\.[0-9]+[a-z]{2}", pid)}
    check(coll_id_sets == {"11.6et", "11.6es"},
          "no other two-letter id is carried by two propositions")
    # the renumbering fence's evidence: both shared ids are cited as
    # identifiers outside their own two header blocks, in this tree
    citing = set()
    for pat in ("11.6et", "11.6es"):
        for p in WORK.rglob("*"):
            if p.is_file() and p.suffix in (".py", ".md") \
                    and "rev55" not in p.name and "rev56" not in p.name \
                    and p.name != Path(__file__).name:
                try:
                    t = p.read_text(encoding="utf-8", errors="ignore")
                except OSError:
                    continue
                if pat in t:
                    citing.add(p.name)
    check(len(citing) >= 5,
          f"shared ids cited in at least five other files: {sorted(citing)}")

    suite_text = ""
    for p in sorted((WORK / "verification").glob("verify_*.py")):
        if "census" in p.name:
            continue
        suite_text += p.read_text(encoding="utf-8", errors="ignore")
    lean_text = ""
    for p in sorted((WORK / "formal").glob("*.lean")):
        lean_text += p.read_text(encoding="utf-8", errors="ignore")

    merged_keys = {n["key"] for n in base["nodes"]} | {
        f"Proposition {pid}" for pid in EXPECTED_NEW}
    new_nodes = []
    for pid in EXPECTED_NEW:
        cand = by_id[pid]
        check(len(cand) == 1, f"{pid}: exactly one instance")
        it = cand[0]
        check(it["section"] == NEW_SECTION[pid],
              f"{pid}: instance sits at Sec. {NEW_SECTION[pid]}")
        block = it["block"]
        refs = sorted({f"{k.replace('Prop.', 'Proposition')} {r}"
                       for k, r in v1.REF_RE.findall(block)})
        deps = [r for r in refs if r in merged_keys
                and r != f"Proposition {pid}"]
        cov = []
        if pid in suite_text:
            cov.append("suite")
        if pid in lean_text:
            cov.append("lean")
        node = {
            "key": f"Proposition {pid}", "id": pid, "kind": "Proposition",
            "chapter": 11, "section": it["section"],
            "title": it["title"], "status": v1.classify(block),
            "depends_on": deps,
            "section_refs": sorted(set(v1.SEC_RE.findall(block))),
            "checker_coverage": cov if cov else ["none"],
            "check_bindings": [],
            "downstream_weight": 0,
            "last_verified_revision": NEW_REV.get(pid, 56),
            "fibre_size": None, "fibre_basis": None,
        }
        if pid == "11.6gg":
            node["fibre_size"] = 8
            node["fibre_basis"] = (
                "Residual fibres computed in Sec. 11.6.184 over the "
                "three fibres registered at Proposition 11.6fw: the "
                "D0 candidate fibre of size eight (residuals four, "
                "three, two at two, three, four values), the "
                "consistency fibre of size four and the joint fibre "
                "of size two; fibre_size carries the largest fibre "
                "computed over, per the multi-fibre rule.")
        new_nodes.append(node)
    check(all(n["section"] for n in new_nodes),
          "every new node carries its section")
    check(all(not n["check_bindings"] for n in new_nodes),
          "no binding declaration names any of the ten keys")
    gg = [n for n in new_nodes if n["id"] == "11.6gg"][0]
    check(gg["fibre_size"] == 8, "11.6gg carries fibre_size 8")

    nodes = copy.deepcopy(base["nodes"]) + new_nodes
    check(len(nodes) == 202, "merged graph at 202 nodes")
    check(len({n["key"] for n in nodes}) == 202, "merged keys unique")

    by_key = {n["key"]: n for n in nodes}
    closure = {}

    def close(k, seen):
        if k in closure:
            return closure[k]
        out = set()
        for r in by_key[k]["depends_on"]:
            if r not in seen and r in by_key:
                out.add(r)
                out |= close(r, seen | {r})
        closure[k] = out
        return out

    for n in nodes:
        close(n["key"], {n["key"]})
    for n in nodes:
        n["downstream_weight"] = sum(
            1 for m in nodes if n["key"] in closure[m["key"]])
    imported = {n["key"] for n in nodes if n["status"] == "IMPORTED"}
    clean = sum(1 for n in nodes
                if not (closure[n["key"]] & imported)
                and n["status"] != "IMPORTED")
    by_status = Counter(n["status"] for n in nodes)
    counts = {"total_nodes": len(nodes)}
    counts.update({f"status_{k}": by_status[k] for k in sorted(by_status)})
    counts["import_closure_clean"] = clean
    counts["edges"] = sum(len(n["depends_on"]) for n in nodes)
    by_chapter = {}
    for n in nodes:
        by_chapter.setdefault(str(n["chapter"]), Counter())[n["status"]] += 1
    by_chapter = {k: dict(v) for k, v in sorted(
        by_chapter.items(), key=lambda kv: int(kv[0]))}
    register = {k: {"decimal": v, "duo": v1.duo_encode(v)}
                for k, v in counts.items()}
    check(all(v1.duo_decode(v["duo"]) == v["decimal"]
              for v in register.values()),
          "conversion register decodes back exactly")
    bound = [n for n in nodes if n["check_bindings"]]
    check(len(bound) == 11, "binding population unchanged at 11 bound nodes")
    sc = copy.deepcopy(base["semantic_coverage"])
    sc["bound_nodes"] = len(bound)
    sc["unbound_nodes"] = len(nodes) - len(bound)

    graph = copy.deepcopy(base)
    graph["format"] = "wst-claim-census-rev56-supersession-v1"
    graph["nodes"] = nodes
    graph["counts"] = counts
    graph["by_chapter"] = by_chapter
    graph["import_closure_fraction"] = clean / len(nodes)
    graph["conversion_register"] = register
    graph["semantic_coverage"] = sc
    graph["fibre_counts"] = {
        "nodes_with_computed_fibre_size": sum(
            1 for n in nodes if n["fibre_size"] is not None),
        "total_nodes": len(nodes),
        "carried_from_rev55_base": 139,
        "nodes_added_rev55_t4512": base["fibre_counts"]
            ["nodes_added_rev55_t4512"],
        "nodes_added_rev56_t4612": [n["key"] for n in new_nodes],
    }
    graph["registration_remainder"] = {
        "unregistered_two_letter_proposition_ids_ch11": 0,
        "unregistered_colliding_instances": FENCED,
        "self_carried": f"Proposition {SELF_CARRIED} of Sec. 11.6.185 "
                        "(this item's own proposition; carried to the "
                        "next census supersession)",
        "renumbering_fence": "the two fenced instances are not "
            "renumbered in this item: a proposition id is a "
            "cross-revision citation key, both shared ids are cited "
            "as identifiers of specific claims in the released "
            "Rev 51-55 packages, live suites and frontier passes, and "
            "Hugh's shipped packages and released trees are never "
            "edited; a Rev 56-only renumbering would split one claim "
            "across two ids and leave the other's citations "
            "revision-ambiguous. A manuscript-wide renumbering is a "
            "separate correction item with its own gate, not a "
            "census registration act",
        "rule": "a fenced colliding instance can be registered only "
                "after a text renumbering gives it a distinct (kind, "
                "id) key; registration under the shared key would "
                "collapse two claims into one node",
    }
    out = HERE / "claim_census_rev56_supersession.json"
    out.write_text(json.dumps(graph, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["counts"] == counts and len(back["nodes"]) == 202,
          "supersession graph round-trips")
    check(back["fibre_counts"]["nodes_with_computed_fibre_size"] == 13,
          "computed-fibre nodes now 13 (12 carried + 11.6gg)")

    honest = {
        "format": "wst-census-supersession-rev56-v1",
        "base_nodes": 192,
        "registered_ids": sorted(EXPECTED_NEW),
        "new_total": 202,
        "live_two_letter_ids": 81,
        "remainder_after": 0,
        "fenced_instances": FENCED,
        "colliding_ids": ["11.6es", "11.6et"],
        "renumbering_made": False,
        "self_carried": SELF_CARRIED,
        "bound_nodes_unchanged": 11,
        "computed_fibre_nodes": 13,
        "registration_universal": False,
    }
    sc_rec = {"base_nodes": 192, "new_total": len(back["nodes"]),
              "registered_ids": sorted(
                  n["id"] for n in back["nodes"]
                  if n["key"] in {f"Proposition {p}" for p in EXPECTED_NEW}),
              "live_two_letter_ids": 81,
              "remainder_after": back["registration_remainder"]
                  ["unregistered_two_letter_proposition_ids_ch11"],
              "fenced_instances": back["registration_remainder"]
                  ["unregistered_colliding_instances"],
              "colliding_ids": ["11.6es", "11.6et"],
              "renumbering_made": False,
              "self_carried": SELF_CARRIED,
              "bound_nodes_unchanged": len(bound),
              "computed_fibre_nodes": back["fibre_counts"]
                  ["nodes_with_computed_fibre_size"],
              "registration_universal": False}
    check(sc_rec == {k: honest[k] for k in sc_rec},
          "honest record matches the supersession graph")

    def accepts(rec):
        if set(rec) != set(honest):
            return False
        return all(rec[k] == sc_rec[k] for k in sc_rec)

    check(accepts(honest), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["remainder_after"] = 10; forged.append(r)
    r = copy.deepcopy(honest); r["registration_universal"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["fenced_instances"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["new_total"] = 201; forged.append(r)
    r = copy.deepcopy(honest); r["registered_ids"] = sorted(EXPECTED_NEW)[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["renumbering_made"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["colliding_ids"] = ["11.6et"]; forged.append(r)
    r = copy.deepcopy(honest); r["computed_fibre_nodes"] = 12; forged.append(r)
    r = copy.deepcopy(honest); r["bound_nodes_unchanged"] = 6; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["self_carried"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    print(f"OK verify_census_supersession_rev56: {CHECKS} checks passed; "
          f"ten carried ids registered (192 -> 202 nodes), both "
          f"colliding instances fenced with the renumbering reason, "
          f"binding population unchanged at 11")
    (HERE / "verify_census_supersession_rev56.log").write_text(
        f"OK {CHECKS} checks\n")
    (HERE / "verify_census_supersession_rev56.exit").write_text("0\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
