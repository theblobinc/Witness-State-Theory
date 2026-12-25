"""Rev 53 gate assembly: claim census supersession (frontier F53.12).

Supersedes (does not edit) verify_claim_census_rev52.py: that suite
asserts the Rev 52 live baseline (120 nodes) against the live
extraction, and two things have moved since.  (i) Rev 53's own
sections added one extractable node, Proposition 11.5o (Sec. 11.5.18,
item T43.2), so the live extraction now yields 121 nodes.  (ii) The
v1 extraction regex admits at most one trailing letter in a node id,
so the two-letter D0 joint-delivery passes were never extracted at
all.  Item S53.3 registered the prototype, Proposition 11.6ef, by
hand in claim_census_rev53.json; this supersession completes the
F53.12 registrations: the seven remaining D0-pass nodes named in
the campaign STATE (11.6ec, 11.6ei, 11.6el, 11.6eo, 11.6er,
11.6et, 11.6ex) are extracted here with a two-letter-aware regex,
classified by the SAME declared status rule (v1.classify), and
registered alongside 11.6ef.

FIBRE-FIELD EXTENSION (the other half of F53.12): every registered
D0 pass recomputes the D0 candidate set in its own block and states
eight pairwise distinct values, so each carries fibre_size 8 with a
basis naming that recomputation -- the S53.3 prototype's field,
extended to every D0 pass whose fibre has actually been computed.
The three non-finite fibre bases (Props. 11.3q, 11.5m, 11.5n) are
carried verbatim from the S53.3 file; every other node's fibre_size
stays null.

THE 11.6et COLLISION, named not hidden: the book carries TWO
distinct propositions under the id 11.6et -- the untagged-decimal
scan proposition of Sec. 11.6.140 ("the scan and the single
instance") and the D0 tenth pass of Sec. 11.6.143 ("the candidate
set is unchanged, the third-moment kind ...").  The registered
node is the Sec. 11.6.143 D0 pass (the F53.12 list is the D0-pass
series), disambiguated by its section field and a registration
note.  The Sec. 11.6.140 proposition remains UNREGISTERED: the
census identity rule keys nodes by (kind, id), so registering both
would collapse two claims into one key.  A renumber-or-register
decision for it is owed (frontier remainder, below).

REMAINDER, named: Chapter 11 carries 52 distinct two-letter
Proposition ids; 8 are registered here (the D0-pass series), 44
distinct ids (plus the colliding Sec. 11.6.140 instance) remain
unregistered.  They are not silently dropped: this suite asserts
their exact count, and their registration is the standing F53.12
remainder for the next census supersession.

Counts (asserted exactly): total 129 = live extraction 121 (Rev 52
file's 120 + Prop. 11.5o) + 8 manual registrations; PROVED 50,
FINITE-CHECKED 51, CONDITIONAL 23, IMPORTED 4, OPEN 1; edges 79
(72 extracted + 7, each D0 pass depending on Proposition 11.6e;
11.6ef's stored registration carries no edge); import-closure
clean 121.  Checker coverage for the manual nodes is computed over
the suite/Lean corpora EXCLUDING census suites by name (the census
suites list node keys verbatim; including them would manufacture
mentions -- the rationale of verify_census_kind_coverage_rev53.py).
Manual registrations carry last_verified_revision 52, the
registration revision of the prototype's lineage.
Code layer: plain 0 under the declared code-layer exemption.
"""
import importlib.util
import json
import re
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

D0_PASSES = [("11.6ec", "11.6.117"), ("11.6ei", "11.6.125"),
             ("11.6el", "11.6.129"), ("11.6eo", "11.6.133"),
             ("11.6er", "11.6.137"), ("11.6et", "11.6.143"),
             ("11.6ex", "11.6.147")]
FIBRE_BASIS_D0 = ("D0 candidate fibre recomputed in this pass: the "
                  "candidate set is eight pairwise distinct A^2 values "
                  "(fibre-field extension, F53.12; prototype Prop 11.6ef)")


def extract_passes(text):
    ms = list(NODE2_RE.finditer(text))
    heads = [(m.start(), m.group(1).strip())
             for m in HEAD_RE.finditer(text)]

    def block_of(i):
        m = ms[i]
        end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
        nxt = [h for h in heads if m.start() < h[0] < end]
        if nxt:
            end = nxt[0][0]
        return text[m.start():end]

    def section_of(m):
        sec = [h for p, h in heads if p < m.start()][-1]
        sm = re.match(r"([0-9]+(?:\.[0-9]+)*)", sec)
        return sm.group(1) if sm else ""

    out = []
    for pid, secwant in D0_PASSES:
        cand = [i for i, m in enumerate(ms)
                if m.group(2) == pid and section_of(m) == secwant]
        check(len(cand) == 1, f"exactly one {pid} in Sec. {secwant}")
        m = ms[cand[0]]
        block = block_of(cand[0])
        check("eight pairwise distinct" in block,
              f"{pid} block computes the eight-value candidate set")
        out.append({
            "key": f"Proposition {pid}", "id": pid,
            "kind": "Proposition", "chapter": 11, "section": secwant,
            "title": (m.group(3) or "").strip(),
            "status": v1.classify(block),
            "depends_on": [], "_block": block,
            "section_refs": sorted(set(v1.SEC_RE.findall(block))),
            "fibre_size": 8, "fibre_basis": FIBRE_BASIS_D0,
        })
    return out, ms


def build_merged():
    old52 = json.loads((HERE / "claim_census_rev52.json").read_text())
    check(old52["counts"]["total_nodes"] == 120, "rev52 graph still 120")
    stored53 = json.loads((HERE / "claim_census_rev53.json").read_text())
    live = v1.build_census(WORK, WORK)
    cnt = live["counts"]
    check(cnt["total_nodes"] == 121, "live extraction 121")
    oldk = {n["key"] for n in old52["nodes"]}
    newk = {n["key"] for n in live["nodes"]}
    check(newk - oldk == {"Proposition 11.5o"} and not (oldk - newk),
          "extraction delta vs rev52 is exactly Prop 11.5o")
    node = [n for n in live["nodes"] if n["key"] == "Proposition 11.5o"][0]
    check(node["status"] == "PROVED" and node["chapter"] == 11,
          "Prop 11.5o PROVED, Ch. 11")
    # fibre fields on extracted nodes: defaults + carried bases
    live_keys = {n["key"] for n in live["nodes"]}
    carried_basis = {n["key"]: n["fibre_basis"]
                     for n in stored53["nodes"]
                     if n.get("fibre_basis") and n["key"] in live_keys}
    for n in live["nodes"]:
        n["fibre_size"] = None
        n["fibre_basis"] = carried_basis.get(n["key"])
    check({k for k, v in carried_basis.items()
           if k != "Proposition 11.6ef"}
          == {"Proposition 11.3q", "Proposition 11.5m",
              "Proposition 11.5n"}, "three non-finite bases carried")
    ef = [n for n in stored53["nodes"]
          if n["key"] == "Proposition 11.6ef"]
    check(len(ef) == 1 and ef[0]["fibre_size"] == 8, "prototype carried")
    ef = ef[0]
    text = (WORK / "Witness_State_Theory_Chapter_11.md").read_text(
        encoding="utf-8")
    passes, ms = extract_passes(text)
    for p in passes:
        check(p["status"] == "FINITE-CHECKED",
              f"{p['key']} FINITE-CHECKED by the declared rule")
    # the 11.6et collision: exactly two bold propositions carry the id
    et_hits = [m for m in ms if m.group(2) == "11.6et"]
    check(len(et_hits) == 2, "exactly two propositions carry id 11.6et")
    reg_et = [p for p in passes if p["id"] == "11.6et"][0]
    reg_et["registration_note"] = (
        "id 11.6et is shared with the distinct untagged-decimal scan "
        "proposition of Sec. 11.6.140, which remains unregistered "
        "(the (kind, id) key cannot carry both); this node is the "
        "D0 tenth pass of Sec. 11.6.143")
    manual = [ef] + passes
    nodes = live["nodes"] + manual
    idset = {n["key"] for n in nodes}
    check(len(idset) == len(nodes) == 129, "merged keys unique, 129 nodes")
    for p in passes:
        refs = sorted({f"{k.replace('Prop.', 'Proposition')} {r}"
                       for k, r in v1.REF_RE.findall(p.pop("_block"))
                       if f"{k.replace('Prop.', 'Proposition')} {r}"
                       != p["key"]})
        p["depends_on"] = [r for r in refs if r in idset]
        check(p["depends_on"] == ["Proposition 11.6e"],
              f"{p['key']} depends on Prop 11.6e exactly")
    # coverage for manual nodes, census suites excluded by name
    suite_text = ""
    for p in sorted((WORK / "verification").glob("verify_*.py")):
        if "census" in p.name:
            continue
        suite_text += p.read_text(encoding="utf-8", errors="ignore")
    lean_text = ""
    for p in sorted((WORK / "formal").glob("*.lean")):
        lean_text += p.read_text(encoding="utf-8", errors="ignore")
    for n in manual:
        cov = []
        if n["id"] in suite_text:
            cov.append("suite")
        if n["id"] in lean_text:
            cov.append("lean")
        n["checker_coverage"] = cov if cov else ["none"]
        n["last_verified_revision"] = 52
    check("suite" in ef["checker_coverage"],
          "prototype is named by a non-census suite")
    # downstream weights + import closure over the merged graph
    by_id = {n["key"]: n for n in nodes}
    closure = {}

    def close(k, seen):
        if k in closure:
            return closure[k]
        out = set()
        for r in by_id[k]["depends_on"]:
            if r not in seen:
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
    from collections import Counter
    by_status = Counter(n["status"] for n in nodes)
    counts = {"total_nodes": len(nodes)}
    counts.update({f"status_{k}": by_status[k]
                   for k in sorted(by_status)})
    counts["import_closure_clean"] = clean
    counts["edges"] = sum(len(n["depends_on"]) for n in nodes)
    by_chapter = {}
    for n in nodes:
        by_chapter.setdefault(str(n["chapter"]), Counter())[
            n["status"]] += 1
    by_chapter = {k: dict(v) for k, v in sorted(
        by_chapter.items(), key=lambda kv: int(kv[0]))}
    register = {k: {"decimal": v, "duo": v1.duo_encode(v)}
                for k, v in counts.items()}
    census = {
        "format": "wst-claim-census-rev53-v1",
        "status_rule": "declared in verify_claim_census_rev51.py docstring",
        "counts": counts,
        "by_chapter": by_chapter,
        "import_closure_fraction": clean / len(nodes),
        "conversion_register": register,
        "nodes": nodes,
        "fibre_field_rule": stored53["fibre_field_rule"],
        "fibre_counts": {
            "nodes_with_computed_fibre_size": 8,
            "total_nodes": 129,
            "carried_from_rev52": 120,
            "nodes_added_rev53": ["Proposition 11.5o"]
            + [p["key"] for p in manual],
        },
        "registration_remainder": {
            "unregistered_two_letter_proposition_ids_ch11": 44,
            "unregistered_colliding_instance":
                "Proposition 11.6et of Sec. 11.6.140 (scan proposition; "
                "id shared with the registered D0 tenth pass)",
            "rule": "registration of the remaining two-letter nodes is "
                    "the standing F53.12 remainder for the next census "
                    "supersession",
        },
    }
    return census, text


def check_record(rec, census):
    if set(rec) != {"format", "total_nodes", "status_sum", "duo_total",
                    "import_closure_clean", "computed_fibre_sizes"}:
        return False
    if rec["format"] != "wst-claim-census-rev53-v1":
        return False
    c = census["counts"]
    if rec["total_nodes"] != c["total_nodes"]:
        return False
    if rec["status_sum"] != sum(
            v for k, v in c.items() if k.startswith("status_")):
        return False
    if rec["status_sum"] != rec["total_nodes"]:
        return False
    if rec["duo_total"] != v1.duo_encode(rec["total_nodes"]):
        return False
    if rec["import_closure_clean"] != c["import_closure_clean"]:
        return False
    sized = {n["key"]: n["fibre_size"] for n in census["nodes"]
             if n["fibre_size"] is not None}
    if rec["computed_fibre_sizes"] != sized:
        return False
    return True


def main():
    census, text = build_merged()
    cnt = census["counts"]
    check(cnt["total_nodes"] == 129, "merged total 129")
    check(cnt["status_PROVED"] == 50
          and cnt["status_FINITE-CHECKED"] == 51
          and cnt["status_CONDITIONAL"] == 23
          and cnt["status_IMPORTED"] == 4
          and cnt["status_OPEN"] == 1, "merged status counts")
    check(cnt["edges"] == 79 and cnt["import_closure_clean"] == 121,
          "edges 79, closure clean 121")
    check(census["by_chapter"]["11"] == {
        "IMPORTED": 4, "CONDITIONAL": 13, "FINITE-CHECKED": 50,
        "PROVED": 9, "OPEN": 1}, "Ch. 11 merged counts")
    check(all(v1.duo_decode(v["duo"]) == v["decimal"]
              for v in census["conversion_register"].values()),
          "conversion register decodes back exactly")
    ids2 = set(re.findall(r"\*\*Proposition ([0-9]+\.[0-9]+[a-z]{2})\b",
                          text))
    registered2 = {n["id"] for n in census["nodes"]
                   if re.fullmatch(r"[0-9]+\.[0-9]+[a-z]{2}", n["id"])}
    check(len(ids2) == 52 and len(ids2 - registered2) == 44,
          "44 distinct two-letter ids remain unregistered, as named")
    (HERE / "claim_census_rev53.json").write_text(
        json.dumps(census, indent=1) + "\n")
    back = json.loads((HERE / "claim_census_rev53.json").read_text())
    check(back["counts"] == cnt and len(back["nodes"]) == 129,
          "graph round-trips")
    sized = {n["key"]: n["fibre_size"] for n in census["nodes"]
             if n["fibre_size"] is not None}
    check(len(sized) == 8 and set(sized.values()) == {8},
          "eight computed fibre sizes, all 8")
    honest = {"format": "wst-claim-census-rev53-v1", "total_nodes": 129,
              "status_sum": 129, "duo_total": v1.duo_encode(129),
              "import_closure_clean": 121, "computed_fibre_sizes": sized}
    check(check_record(honest, census), "honest record accepted")
    bad_sizes = dict(sized)
    bad_sizes["Proposition 11.6z"] = 11
    for f in [dict(honest, total_nodes=128), dict(honest, status_sum=128),
              dict(honest, duo_total=v1.duo_encode(128)),
              dict(honest, import_closure_clean=120),
              dict(honest, computed_fibre_sizes=bad_sizes),
              dict(honest, format="wst-claim-census-rev52-v1"),
              {k: v for k, v in honest.items()
               if k != "computed_fibre_sizes"}]:
        check(not check_record(f, census), "forged rejected")
    print(f"OK verify_claim_census_rev53: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
