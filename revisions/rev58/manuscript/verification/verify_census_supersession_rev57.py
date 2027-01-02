#!/usr/bin/env python3
"""Rev 57, Section 11.6.190 (item T47.7, frontiers F56.7/F56.14): the
census supersession and binding extension -- the four carried
identifiers are registered into a superseding graph of 206 nodes,
the binding population is extended checker-by-checker from 11 to 15
bound nodes, and the two colliding instances remain fenced with the
renumbering reason.

THE CARRIED SET.  The Rev 56 supersession (Sec. 11.6.185) self-carried
its own proposition 11.6gh.  Rev 57's drafting items carried three
more by the same rule, recorded in each item's Status: 11.6gi
(T47.1, Sec. 11.6.186), 11.6gj (T47.3, Sec. 11.6.187) and 11.6gk
(T47.4, Sec. 11.6.188).  (Sec. 11.6.189, the T47.5 batch section,
carries no proposition header and introduces no identifier.)  A live
extraction of the Rev 57 Chapter 11 text finds 85 distinct two-letter
proposition ids, this item's own 11.6gl included; the supersession
graph (claim_census_rev56_supersession.json, 202 nodes) carries 80
of them, so the carried four are exactly the unregistered set.

REGISTRATION RULE.  As in the Rev 55/56 passes: each new node is
extracted from its own bold header block in the live text (section,
title, status by the declared v1 rule, depends_on from kind-qualified
references resolving in the merged graph, section_refs, checker
coverage over the suite/Lean corpora with census suites excluded by
name).  No new node computes a fibre, so the computed-fibre
population is unchanged at 13.

BINDING EXTENSION (the F56.7 leg).  Four checkers now carry the
checker-declared WST-BINDING line for the proposition each
recomputes, each admitted only because the checker's own text names
that proposition's section (authorial match, checked here):
verify_d0_spectral_id_rev57.py -> Proposition 11.6gi (Sec. 11.6.186);
verify_d0_joint_delivery_rev57.py -> Proposition 11.6gj
(Sec. 11.6.187); verify_supply_remainders_rev57.py -> Proposition
11.6gk (Sec. 11.6.188); and verify_witness_memory_stack_rev55.py ->
Proposition 11.6fz (Sec. 11.6.176) -- the Rev 56 binding pass's
refusal for that checker (11.6fz was not a node of the 192-node
graph) is discharged by the Rev 56 supersession, which registered
11.6fz, so the declaration is made now and binds.  The four new
bindings are at checker granularity; the per-check layer is
unchanged (5 bindings carrying 15 declarations).  Population after
this pass: 15 bound of 206 (suite-only 14, Lean-only 1, two-model 0).
Three candidates are NOT declared, and the record says why:
verify_compression_rev55.py's proposition 11.6fu (Sec. 11.6.171) is
still not declared because its text still does not name Sec. 11.6.171
(authorial match still fails); verify_g1_construction_rev57.py
recomputes Proposition 11.5s, which is not a node of this graph;
and Proposition 11.6gh's only checker is the census supersession
suite itself, excluded as a checker by name, so 11.6gh registers
unbound.  The remaining 191 unbound nodes bind only by this same
route in later passes.

THE COLLISIONS, FENCED.  The two shared ids stand as the Rev 56
supersession found them (11.6et at Secs. 11.6.140/11.6.143; 11.6es
at Secs. 11.6.138/11.6.142), fenced with the same reason: a
proposition id is a cross-revision citation key, cited in released
packages, live suites and frontier passes; a renumbering in this
revision alone would split one claim across two ids and leave the
other's citations revision-ambiguous, and the released packages are
never edited.  A manuscript-wide renumbering is a separate
correction item, not a census registration act.

SELF-CARRIAGE.  This item's own proposition, 11.6gl (Sec. 11.6.190),
is excluded from the registered set by name and carried to the next
census supersession, as every prior item's proposition was.  The
single-letter Section 11.5 propositions (11.5s among them) are not
two-letter census ids and are not registered here.

SUPERSESSION NOTE.  The Rev 56 binding and supersession suites pin
the old populations (202 nodes; bound 11; "no binding declaration
names any of the ten carried keys") and now fail at exactly those
pins; their records are superseded by this suite, the standing
disposition of census passes.

The merged graph (202 + 4 = 206 nodes) has its counts, chapter
table, dependency edges, downstream weights, import closure and
semantic coverage recomputed from the graph, never hand-typed.
Output: claim_census_rev57_supersession.json (format
wst-claim-census-rev57-supersession-v1), superseding
claim_census_rev56_supersession.json without editing it.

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
DECL = re.compile(r"^(?:#|--)\s*WST-BINDING:\s*(.+?)\s*$")
CDECL = re.compile(r"^#\s*WST-BINDING-CHECK:\s*(.+?)\s*::\s*(\S+)\s*$")

EXPECTED_NEW = ["11.6gh", "11.6gi", "11.6gj", "11.6gk"]
NEW_SECTION = {"11.6gh": "11.6.185", "11.6gi": "11.6.186",
               "11.6gj": "11.6.187", "11.6gk": "11.6.188"}
NEW_REV = {"11.6gh": 56}
SELF_CARRIED = "11.6gl"
FENCED = [
    "Proposition 11.6et of Sec. 11.6.140 (scan proposition; id shared "
    "with the registered D0 tenth pass of Sec. 11.6.143)",
    "Proposition 11.6es of Sec. 11.6.138 (three-remainders proposition; "
    "id shared with the registered Sec. 11.6.142 instance)",
]
REGISTER_INSTANCE = {"11.6et": "11.6.143", "11.6es": "11.6.142"}

OLD_BINDINGS = {
    ("Proposition 8.2", "suite", "verify_s_consequence.py"),
    ("Proposition 11.3a", "suite", "verify_rate_data.py"),
    ("Proposition 11.4a", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4b", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.4c", "suite", "verify_no_go_extension.py"),
    ("Proposition 11.1b", "lean", "ZeroTypeKernel.lean"),
    ("Proposition 11.6fq", "suite", "verify_d0_spectral_id_rev55.py"),
    ("Proposition 11.6fr", "suite", "verify_d0_joint_delivery_rev55.py"),
    ("Proposition 11.6fs", "suite", "verify_supply_remainders_rev55.py"),
    ("Proposition 11.6fn", "suite", "verify_racetrack_datum_rev55.py"),
    ("Proposition 11.6fw", "suite", "verify_vacuum_selection_rev55.py"),
}
NEW_BINDINGS = {
    ("Proposition 11.6gi", "suite", "verify_d0_spectral_id_rev57.py"),
    ("Proposition 11.6gj", "suite", "verify_d0_joint_delivery_rev57.py"),
    ("Proposition 11.6gk", "suite", "verify_supply_remainders_rev57.py"),
    ("Proposition 11.6fz", "suite", "verify_witness_memory_stack_rev55.py"),
}
NEW_BINDING_SECTION = {
    "Proposition 11.6gi": "11.6.186", "Proposition 11.6gj": "11.6.187",
    "Proposition 11.6gk": "11.6.188", "Proposition 11.6fz": "11.6.176",
}
NOT_DECLARED = {
    "verify_compression_rev55.py":
        "its text does not name Sec. 11.6.171 (authorial match fails)",
    "verify_g1_construction_rev57.py":
        "Proposition 11.5s is not a node of this graph",
}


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


def scan_bindings():
    node_bindings = set()
    per_check = {}
    texts = {}

    def is_checker(p):
        return "census" not in p.name and p.name != Path(__file__).name

    suite_files = [p for p in sorted((WORK / "verification").glob("verify_*.py"))
                   if is_checker(p)]
    lean_files = sorted((WORK / "formal").glob("*.lean"))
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
                        per_check.setdefault((cm.group(1), p.name),
                                             []).append(cm.group(2))
    return node_bindings, per_check, texts


def main():
    base = json.loads(
        (HERE / "claim_census_rev56_supersession.json").read_text())
    check(base["format"] == "wst-claim-census-rev56-supersession-v1",
          "base graph read")
    check(len(base["nodes"]) == 202, "base graph carries 202 nodes")
    check(base["semantic_coverage"]["bound_nodes"] == 11,
          "base binding population is 11 bound of 202")
    base_bound = {n["key"] for n in base["nodes"] if n["check_bindings"]}
    check(len(base_bound) == 11, "base bound key set is 11")

    text = (WORK / "Witness_State_Theory_Chapter_11.md").read_text(
        encoding="utf-8")
    ids2_live = set(IDS2_RE.findall(text))
    reg_ids = {n["id"] for n in base["nodes"]
               if re.fullmatch(r"[0-9]+\.[0-9]+[a-z]{2}", n["id"])}
    check(len(ids2_live) == 85,
          "85 distinct two-letter ids live (84 carried-era + this "
          "item's own 11.6gl)")
    check(len(reg_ids) == 80, "80 two-letter ids already registered")
    unreg = sorted(ids2_live - reg_ids - {SELF_CARRIED})
    check(unreg == EXPECTED_NEW,
          f"live unregistered set is exactly the carried four: {unreg}")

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
    citing = set()
    for pat in ("11.6et", "11.6es"):
        for p in WORK.rglob("*"):
            if p.is_file() and p.suffix in (".py", ".md") \
                    and "rev55" not in p.name and "rev56" not in p.name \
                    and "rev57" not in p.name \
                    and p.name != Path(__file__).name:
                try:
                    t = p.read_text(encoding="utf-8", errors="ignore")
                except OSError:
                    continue
                if pat in t:
                    citing.add(p.name)
    check(len(citing) >= 5,
          f"shared ids cited in at least five other files: {sorted(citing)}")

    # ---- binding extension: the live declaration scan
    node_bindings, per_check, texts = scan_bindings()
    check(node_bindings == OLD_BINDINGS | NEW_BINDINGS,
          "declaration scan is exactly the old eleven plus the new "
          f"four: extra {sorted(node_bindings - OLD_BINDINGS - NEW_BINDINGS)}")
    check(sum(len(v) for v in per_check.values()) == 15,
          "per-check declarations unchanged at fifteen")
    merged_keys_pre = {n["key"] for n in base["nodes"]} | {
        f"Proposition {pid}" for pid in EXPECTED_NEW}
    for key, model, checker in sorted(NEW_BINDINGS):
        check(key in merged_keys_pre, f"{key} is a node of the merged graph")
        check(NEW_BINDING_SECTION[key] in texts[checker],
              f"{checker} names its proposition's section "
              f"{NEW_BINDING_SECTION[key]}")
        check(not any(True for (k, c) in per_check if k == key),
              f"{key} carries no per-check labels: checker granularity")
    for fn, why in NOT_DECLARED.items():
        check("WST-BINDING:" not in texts[fn], f"{fn} not declared ({why})")
    check("11.6.171" not in texts["verify_compression_rev55.py"],
          "compression checker still does not name Sec. 11.6.171")

    suite_text = ""
    for p in sorted((WORK / "verification").glob("verify_*.py")):
        if "census" in p.name:
            continue
        suite_text += p.read_text(encoding="utf-8", errors="ignore")
    lean_text = ""
    for p in sorted((WORK / "formal").glob("*.lean")):
        lean_text += p.read_text(encoding="utf-8", errors="ignore")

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
        deps = [r for r in refs if r in merged_keys_pre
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
            "last_verified_revision": NEW_REV.get(pid, 57),
            "fibre_size": None, "fibre_basis": None,
        }
        new_nodes.append(node)
    check(all(n["section"] for n in new_nodes),
          "every new node carries its section")
    check(all(n["fibre_size"] is None for n in new_nodes),
          "no new node computes a fibre")

    nodes = copy.deepcopy(base["nodes"]) + new_nodes
    check(len(nodes) == 206, "merged graph at 206 nodes")
    check(len({n["key"] for n in nodes}) == 206, "merged keys unique")

    # ---- attach the recomputed bindings to every node
    by_key_bind = {}
    for key, model, checker in node_bindings:
        entry = {"model": model, "checker": checker}
        labels = sorted(per_check.get((key, checker), []))
        if model == "suite" and labels:
            entry["granularity"] = "per-check"
            entry["checks"] = labels
        else:
            entry["granularity"] = "checker"
        by_key_bind.setdefault(key, []).append(entry)
    for n in nodes:
        n["check_bindings"] = sorted(
            by_key_bind.get(n["key"], []),
            key=lambda b: (b["model"], b["checker"]))
    bound = [n for n in nodes if n["check_bindings"]]
    check(len(bound) == 15, "binding population extended to 15 bound nodes")
    new_bound = sorted(n["key"] for n in bound
                       if n["key"] not in base_bound)
    check(new_bound == sorted(k for k, _, _ in NEW_BINDINGS),
          "newly bound nodes are exactly the four declared")
    gh = [n for n in nodes if n["id"] == "11.6gh"][0]
    check(not gh["check_bindings"],
          "11.6gh registers unbound (its only checker is census-excluded)")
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
    sc_new = {
        "bound_nodes": len(bound),
        "unbound_nodes": len(nodes) - len(bound),
        "semantic_two_model": cats["two"],
        "semantic_suite_only": cats["suite"],
        "semantic_lean_only": cats["lean"],
        "per_check_bindings": per_check_nodes,
        "per_check_total": total_checks,
        "checker_granularity_bindings":
            sum(len(n["check_bindings"]) for n in bound) - per_check_nodes,
    }
    check(sc_new == {"bound_nodes": 15, "unbound_nodes": 191,
                     "semantic_two_model": 0, "semantic_suite_only": 14,
                     "semantic_lean_only": 1, "per_check_bindings": 5,
                     "per_check_total": 15,
                     "checker_granularity_bindings": 10},
          f"coverage recomputed on 206 nodes: {sc_new}")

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

    graph = copy.deepcopy(base)
    graph["format"] = "wst-claim-census-rev57-supersession-v1"
    graph["nodes"] = nodes
    graph["counts"] = counts
    graph["by_chapter"] = by_chapter
    graph["import_closure_fraction"] = clean / len(nodes)
    graph["conversion_register"] = register
    graph["semantic_coverage"] = sc_new
    graph["binding_rule"] = (
        "check_bindings is populated only by checker-declared "
        "WST-BINDING lines; the optional checks list only by "
        "WST-BINDING-CHECK lines in the same checker, valid only "
        "under a node declaration for the same key; a declaration is "
        "admitted only where the checker's own text names the "
        "proposition's section; mentions never populate either; "
        "census suites are excluded as checkers")
    graph["fibre_counts"] = {
        "nodes_with_computed_fibre_size": sum(
            1 for n in nodes if n["fibre_size"] is not None),
        "total_nodes": len(nodes),
        "carried_from_rev55_base": 139,
        "nodes_added_rev55_t4512": base["fibre_counts"]
            ["nodes_added_rev55_t4512"],
        "nodes_added_rev56_t4612": base["fibre_counts"]
            ["nodes_added_rev56_t4612"],
        "nodes_added_rev57_t477": [n["key"] for n in new_nodes],
    }
    graph["registration_remainder"] = {
        "unregistered_two_letter_proposition_ids_ch11": 0,
        "unregistered_colliding_instances": FENCED,
        "self_carried": f"Proposition {SELF_CARRIED} of Sec. 11.6.190 "
                        "(this item's own proposition; carried to the "
                        "next census supersession)",
        "renumbering_fence": "the two fenced instances are not "
            "renumbered in this item: a proposition id is a "
            "cross-revision citation key, both shared ids are cited "
            "as identifiers of specific claims in the released "
            "Rev 51-56 packages, live suites and frontier passes, and "
            "Hugh's shipped packages and released trees are never "
            "edited; a Rev 57-only renumbering would split one claim "
            "across two ids and leave the other's citations "
            "revision-ambiguous. A manuscript-wide renumbering is a "
            "separate correction item with its own gate, not a "
            "census registration act",
        "rule": "a fenced colliding instance can be registered only "
                "after a text renumbering gives it a distinct (kind, "
                "id) key; registration under the shared key would "
                "collapse two claims into one node",
    }
    out = HERE / "claim_census_rev57_supersession.json"
    out.write_text(json.dumps(graph, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["counts"] == counts and len(back["nodes"]) == 206,
          "supersession graph round-trips")
    check(back["fibre_counts"]["nodes_with_computed_fibre_size"] == 13,
          "computed-fibre nodes unchanged at 13")

    honest = {
        "format": "wst-census-supersession-rev57-v1",
        "base_nodes": 202,
        "registered_ids": sorted(EXPECTED_NEW),
        "new_total": 206,
        "live_two_letter_ids": 85,
        "remainder_after": 0,
        "fenced_instances": FENCED,
        "colliding_ids": ["11.6es", "11.6et"],
        "renumbering_made": False,
        "self_carried": SELF_CARRIED,
        "bound_before": 11,
        "bound_nodes": 15,
        "new_bindings": sorted(f"{k}|{c}" for k, _, c in NEW_BINDINGS),
        "not_declared": sorted(NOT_DECLARED),
        "computed_fibre_nodes": 13,
        "registration_universal": False,
    }
    sc_rec = {"base_nodes": 202, "new_total": len(back["nodes"]),
              "registered_ids": sorted(
                  n["id"] for n in back["nodes"]
                  if n["key"] in {f"Proposition {p}" for p in EXPECTED_NEW}),
              "live_two_letter_ids": 85,
              "remainder_after": back["registration_remainder"]
                  ["unregistered_two_letter_proposition_ids_ch11"],
              "fenced_instances": back["registration_remainder"]
                  ["unregistered_colliding_instances"],
              "colliding_ids": ["11.6es", "11.6et"],
              "renumbering_made": False,
              "self_carried": SELF_CARRIED,
              "bound_before": 11,
              "bound_nodes": len(bound),
              "new_bindings": sorted(
                  f"{n['key']}|{b['checker']}" for n in back["nodes"]
                  if n["key"] not in base_bound
                  for b in n["check_bindings"]),
              "not_declared": sorted(NOT_DECLARED),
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
    r = copy.deepcopy(honest); r["remainder_after"] = 4; forged.append(r)
    r = copy.deepcopy(honest); r["registration_universal"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["fenced_instances"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["new_total"] = 205; forged.append(r)
    r = copy.deepcopy(honest); r["registered_ids"] = sorted(EXPECTED_NEW)[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["renumbering_made"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["colliding_ids"] = ["11.6et"]; forged.append(r)
    r = copy.deepcopy(honest); r["computed_fibre_nodes"] = 14; forged.append(r)
    r = copy.deepcopy(honest); r["bound_nodes"] = 11; forged.append(r)
    r = copy.deepcopy(honest); r["new_bindings"] = r["new_bindings"][:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["self_carried"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    print(f"OK verify_census_supersession_rev57: {CHECKS} checks passed; "
          f"four carried ids registered (202 -> 206 nodes), binding "
          f"population extended 11 -> 15, both colliding instances "
          f"fenced with the renumbering reason")
    (HERE / "verify_census_supersession_rev57.log").write_text(
        f"OK {CHECKS} checks\n")
    (HERE / "verify_census_supersession_rev57.exit").write_text("0\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
