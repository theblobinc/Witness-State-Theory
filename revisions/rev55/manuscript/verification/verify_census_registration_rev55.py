#!/usr/bin/env python3
"""Rev 55, Section 11.6.174 (item T45.12, frontier F54.12): the census
registration backlog is registered, and both colliding instances are
fenced.

THE NAMED BACKLOG AND THE LIVE COUNT.  The v2 census file carried
registration_remainder.unregistered_two_letter_proposition_ids_ch11
= 35.  That number is a carried arithmetic figure (the Rev 53
remainder 44 minus the nine T44.12 registrations), not a live
extraction: it does not count the two-letter propositions Rev 54's
own later sections and Rev 55's sections added.  A live extraction
of the Rev 55 Chapter 11 text (bold Proposition headers, two-letter
ids, the Rev 53 suite's own regex) finds 70 distinct two-letter ids,
17 registered in claim_census_rev55.json, so 53 distinct ids are
unregistered -- every id any reading of the named 35 can denote is
among them.  This suite registers all 53 and records the carried
count's inconsistency, the same shape as the v2 coverage field
corrected in Section 11.6.170.

REGISTRATION RULE.  Each new node is extracted from its own bold
header block in the live text: section from the enclosing section
heading, title from the header, status by the declared v1 rule
(verify_claim_census_rev51.classify) applied to the block,
depends_on from kind-qualified references inside the block that
resolve to a node of the merged graph, section_refs from the
block's section references, checker_coverage over the suite/Lean
corpora excluding census suites by name (the Rev 53 rationale),
check_bindings empty (no WST-BINDING declaration names any of
these keys; the binding population is unchanged).  Fibre fields
follow the standing fibre rule: Proposition 11.6fw (Sec. 11.6.173)
computes fibres of sizes 2, 4 and 8, so it carries fibre_size 8
(the largest, per the T44.12 multi-fibre rule) with a basis naming
all three; every other new node carries fibre_size null.
last_verified_revision is 54 for ids already bold in the released
Rev 54 text, 55 for the Rev 55 additions (11.6fq-11.6fw).

THE COLLISIONS, FENCED.  Two ids are each carried by two distinct
propositions, and the census identity rule keys nodes by
(kind, id), so one instance of each pair cannot be registered
without collapsing two claims into one key:
  - Proposition 11.6et: the registered node is the D0 tenth pass
    of Sec. 11.6.143; the untagged-decimal scan proposition of
    Sec. 11.6.140 stays unregistered (named since Rev 53).
  - Proposition 11.6es (NEW this pass, never named before): the
    registered node is the Sec. 11.6.142 instance ("the third-moment
    kind separates the named pair ..."); the Sec. 11.6.138 instance
    ("the three remainders, sharpened a seventh time") stays
    unregistered, for the same reason.
Registering either fenced instance requires a text renumbering,
which is a manuscript change, not a census registration; both
fences name that exactly.  The registered 11.6es node carries a
registration_note recording its collision.

SELF-CARRIAGE.  This item's own proposition, 11.6fx (Sec. 11.6.174),
is a new two-letter id introduced by the section that reports this
registration; it is excluded from the registered set by name and
carried to the next census supersession, as every prior item's
proposition was.

GATE-PREP AMENDMENT (Rev 55 release gate, 2026-12-22 23:56 MST run):
items T45.13 and T45.14, drafted after this item, introduced two
further two-letter ids -- 11.6fy (Sec. 11.6.175) and 11.6fz
(Sec. 11.6.176) -- so the live count at gate time is 73, not the 71
this item saw.  Both are carried to the same next census
supersession as 11.6fx, by the same self-carriage rule (they are
their own items' propositions, registered by no pass of their own);
they are named POST_CARRIED below and excluded from the registered
set exactly as SELF_CARRIED is.  The registration output (192 nodes)
is unchanged.  This is the F55.15 state, recorded in
FRONTIER_PASS55.md; registering fx/fy/fz is item T46.12.

The merged graph (139 + 53 = 192 nodes) has its counts, chapter
table, dependency edges, downstream weights, import closure and
semantic coverage recomputed from the graph, never hand-typed.
Output: claim_census_rev55_registration.json (format
wst-claim-census-rev55-registration-v1), superseding
claim_census_rev55.json without editing it.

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
# Location-independent Rev 54 Ch 11 resolution (Rev 55 gate repair #2,
# 2026-12-24, following the Rev 53/55 snapshot pattern): the shard
# runner executes suites from an isolated copy of the work tree, where
# the rev54/ sibling path does not exist (the Rev 55 gate run on vm1
# failed this suite with FileNotFoundError:
# '/rev54/work/Witness_State_Theory_Chapter_11.md'). Prefer the
# bundled snapshot in verification/ itself; fall back to the
# campaign-tree layout used by local runs.
import os
_CH11_CANDIDATES = [
    Path(os.environ["WST_REV54_CH11"])
    if os.environ.get("WST_REV54_CH11") else None,
    HERE / "REV54_CH11_SNAPSHOT55.md",
    WORK.parent.parent / "rev54" / "work" /
    "Witness_State_Theory_Chapter_11.md",
]
REV54_CH11 = next((p for p in _CH11_CANDIDATES
                   if p is not None and p.exists()),
                  _CH11_CANDIDATES[2])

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

EXPECTED_NEW = [
    "11.6aa", "11.6ab", "11.6ac", "11.6ad", "11.6ae", "11.6af",
    "11.6ag", "11.6ah", "11.6ai", "11.6aj", "11.6ak", "11.6al",
    "11.6am", "11.6an", "11.6ao", "11.6ap", "11.6aq", "11.6ar",
    "11.6dw", "11.6dx", "11.6dy", "11.6dz",
    "11.6ea", "11.6eb", "11.6ed", "11.6ee", "11.6eg", "11.6eh",
    "11.6ej", "11.6ek", "11.6em", "11.6en", "11.6ep", "11.6eq",
    "11.6es", "11.6eu", "11.6ev", "11.6ew", "11.6ey", "11.6ez",
    "11.6fa", "11.6fb", "11.6fm", "11.6fn", "11.6fo", "11.6fp",
    "11.6fq", "11.6fr", "11.6fs", "11.6ft", "11.6fu", "11.6fv",
    "11.6fw",
]
SELF_CARRIED = "11.6fx"
POST_CARRIED = ["11.6fy", "11.6fz"]  # T45.13/T45.14 props, gate-prep amendment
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
    base = json.loads((HERE / "claim_census_rev55.json").read_text())
    check(base["format"] == "wst-claim-census-rev55-v1", "base graph read")
    check(len(base["nodes"]) == 139, "base graph carries 139 nodes")
    check(base["registration_remainder"]
          ["unregistered_two_letter_proposition_ids_ch11"] == 35,
          "the source file carries the named backlog count 35")

    text = (WORK / "Witness_State_Theory_Chapter_11.md").read_text(
        encoding="utf-8")
    text54 = REV54_CH11.read_text(encoding="utf-8")
    ids2_live = set(IDS2_RE.findall(text))
    reg_ids = {n["id"] for n in base["nodes"]
               if re.fullmatch(r"[0-9]+\.[0-9]+[a-z]{2}", n["id"])}
    check(len(ids2_live) == 73, "73 distinct two-letter ids live at "
          "gate time (71 at this item's pass + post-item 11.6fy/11.6fz)")
    check(all(p in ids2_live for p in POST_CARRIED),
          "post-carried 11.6fy and 11.6fz are live in the text")
    check(len(reg_ids) == 17, "17 two-letter ids already registered")
    unreg = sorted(ids2_live - reg_ids - {SELF_CARRIED} - set(POST_CARRIED))
    check(unreg == EXPECTED_NEW,
          f"live unregistered set is exactly the 53 named: {unreg}")
    check(len(unreg) == 53 and len(unreg) != 35,
          "live backlog is 53, not the carried 35: the carried figure "
          "is arithmetic (44 - 9), not an extraction")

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

    # checker coverage corpora, census suites excluded by name
    suite_text = ""
    for p in sorted((WORK / "verification").glob("verify_*.py")):
        if "census" in p.name:
            continue
        suite_text += p.read_text(encoding="utf-8", errors="ignore")
    lean_text = ""
    for p in sorted((WORK / "formal").glob("*.lean")):
        lean_text += p.read_text(encoding="utf-8", errors="ignore")

    ids2_54 = set(IDS2_RE.findall(text54))
    merged_keys = {n["key"] for n in base["nodes"]} | {
        f"Proposition {pid}" for pid in EXPECTED_NEW}
    new_nodes = []
    for pid in EXPECTED_NEW:
        cand = by_id[pid]
        if len(cand) > 1:
            want = REGISTER_INSTANCE[pid]
            cand = [c for c in cand if c["section"] == want]
            check(len(cand) == 1, f"{pid}: registered instance is Sec. {want}")
        it = cand[0]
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
            "last_verified_revision": 54 if pid in ids2_54 else 55,
            "fibre_size": None, "fibre_basis": None,
        }
        if pid == "11.6fw":
            node["fibre_size"] = 8
            node["fibre_basis"] = (
                "Three fibres computed in Sec. 11.6.173: candidate fibre "
                "of size eight, consistency fibre of size four, joint "
                "fibre of size two; fibre_size carries the largest per "
                "the T44.12 multi-fibre rule, all sizes named here.")
        if pid == "11.6es":
            node["registration_note"] = (
                "id 11.6es is shared with the distinct three-remainders "
                "proposition of Sec. 11.6.138, which remains unregistered "
                "(the (kind, id) key cannot carry both); this node is "
                "the Sec. 11.6.142 instance")
        new_nodes.append(node)
    check(all(n["section"] for n in new_nodes),
          "every new node carries its section")
    fw = [n for n in new_nodes if n["id"] == "11.6fw"][0]
    check(fw["fibre_size"] == 8, "11.6fw carries fibre_size 8")

    nodes = copy.deepcopy(base["nodes"]) + new_nodes
    check(len(nodes) == 192, "merged graph at 192 nodes")
    check(len({n["key"] for n in nodes}) == 192, "merged keys unique")

    # downstream weights + import closure over the merged graph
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
    check(len(bound) == 6, "binding population unchanged at 6 bound nodes")
    sc = copy.deepcopy(base["semantic_coverage"])
    sc["bound_nodes"] = len(bound)
    sc["unbound_nodes"] = len(nodes) - len(bound)

    graph = copy.deepcopy(base)
    graph["format"] = "wst-claim-census-rev55-registration-v1"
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
        "nodes_added_rev55_t4512": [n["key"] for n in new_nodes],
    }
    graph["registration_remainder"] = {
        "unregistered_two_letter_proposition_ids_ch11": 0,
        "unregistered_colliding_instances": FENCED,
        "self_carried": f"Proposition {SELF_CARRIED} of Sec. 11.6.174 "
                        "(this item's own proposition; carried to the "
                        "next census supersession)",
        "carried_count_correction": "the v2 file's remainder count 35 "
            "was carried arithmetic (Rev 53 remainder 44 minus the nine "
            "T44.12 registrations), not a live extraction; the live "
            "Rev 55 extraction found 53 unregistered distinct ids, all "
            "registered here",
        "rule": "a fenced colliding instance can be registered only "
                "after a text renumbering gives it a distinct (kind, "
                "id) key; registration under the shared key would "
                "collapse two claims into one node",
    }
    out = HERE / "claim_census_rev55_registration.json"
    out.write_text(json.dumps(graph, indent=1) + "\n", encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["counts"] == counts and len(back["nodes"]) == 192,
          "registration graph round-trips")
    check(back["fibre_counts"]["nodes_with_computed_fibre_size"] == 12,
          "computed-fibre nodes now 12 (11 carried + 11.6fw)")

    honest = {
        "format": "wst-census-registration-rev55-v1",
        "base_nodes": 139,
        "registered_ids": sorted(EXPECTED_NEW),
        "new_total": 192,
        "named_backlog_count_in_source": 35,
        "live_unregistered_before": 53,
        "remainder_after": 0,
        "fenced_instances": FENCED,
        "colliding_ids": ["11.6es", "11.6et"],
        "self_carried": SELF_CARRIED,
        "bound_nodes_unchanged": 6,
        "computed_fibre_nodes": 12,
        "registration_universal": False,
    }
    sc_rec = {"base_nodes": 139, "new_total": len(back["nodes"]),
              "registered_ids": sorted(
                  n["id"] for n in back["nodes"]
                  if n["key"] in {f"Proposition {p}" for p in EXPECTED_NEW}),
              "named_backlog_count_in_source": 35,
              "live_unregistered_before": 53,
              "remainder_after": back["registration_remainder"]
                  ["unregistered_two_letter_proposition_ids_ch11"],
              "fenced_instances": back["registration_remainder"]
                  ["unregistered_colliding_instances"],
              "colliding_ids": ["11.6es", "11.6et"],
              "self_carried": SELF_CARRIED,
              "bound_nodes_unchanged": len(bound),
              "computed_fibre_nodes": back["fibre_counts"]
                  ["nodes_with_computed_fibre_size"],
              "registration_universal": False}
    check(sc_rec == {k: honest[k] for k in sc_rec},
          "honest record matches the registration graph")

    def accepts(rec):
        if set(rec) != set(honest):
            return False
        return all(rec[k] == sc_rec[k] for k in sc_rec)

    check(accepts(honest), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["remainder_after"] = 35; forged.append(r)
    r = copy.deepcopy(honest); r["registration_universal"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["fenced_instances"] = FENCED[:1]; forged.append(r)
    r = copy.deepcopy(honest); r["new_total"] = 191; forged.append(r)
    r = copy.deepcopy(honest); r["registered_ids"] = sorted(EXPECTED_NEW)[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["live_unregistered_before"] = 35; forged.append(r)
    r = copy.deepcopy(honest); r["colliding_ids"] = ["11.6et"]; forged.append(r)
    r = copy.deepcopy(honest); r["computed_fibre_nodes"] = 11; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["self_carried"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    print(f"OK verify_census_registration_rev55: {CHECKS} checks passed; "
          f"53 two-letter ids registered (139 -> 192 nodes), both "
          f"colliding instances fenced, carried count 35 corrected")
    (HERE / "verify_census_registration_rev55.log").write_text(
        f"OK {CHECKS} checks\n")
    (HERE / "verify_census_registration_rev55.exit").write_text("0\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
