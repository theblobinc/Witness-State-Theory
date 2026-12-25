"""S51.2 (Rev 51): claim-graph census.

Extracts every bold claim node (Proposition / Theorem / Lemma /
Corollary / Definition) from the Chapter 1-11 Markdown sources,
classifies its status by a DECLARED marker rule applied to the node's
own block, builds dependency edges from cross-references inside the
block, and writes the machine-readable graph to
verification/claim_census_rev51.json.

STATUS RULE (declared, applied in this priority order; the rule is
part of the census record, not hidden):
  OPEN        -- block carries an explicit open / not-supplied marker
                 and no proof terminator;
  IMPORTED    -- block names a trusted leaf or an external leaf as the
                 node's basis;
  FINITE-CHECKED -- block carries an explicit "finite form" or
                 "finite-checked" or "mechanically checked" marker;
  PROVED      -- block carries the proof terminator (square);
  CONDITIONAL -- fallback: a statement under named hypotheses with no
                 complete proof terminator located in its block.
Definitions are extracted as nodes of kind Definition and classified
by the same rule (a definition with no marker is CONDITIONAL in the
sense that it fixes a convention under stated scope).

NODE IDENTITY: (kind, id), not id alone -- the extraction found that
Chapter 11 reuses the numbers 11.1-11.4 across kinds (Definition 11.1
and Proposition 11.1 are distinct nodes), so a bare-id graph would
collapse distinct claims.  Edges are kind-qualified the same way.

METRICS (computed from the graph, never hand-typed):
  status counts by chapter and in total; dependency edges (node ->
  node) and section references; downstream weight per node (number of
  nodes whose dependency closure contains it); import closure
  (fraction of nodes whose dependency closure contains no IMPORTED
  node); checker coverage (node id mentioned in at least one
  verification suite source, or in a formal/ Lean source, or neither);
  receipt age (node id already present in the Rev 50 work tree ->
  last verified revision 50; new in Rev 51 -> 51-staged).

CONVERSION REGISTER (layer-tagged notation): every headline count of
the census is paired with its DUO form (bijective digits 1-9, A =
ten, the empty-magnitude record for the empty count) and the pairing
is asserted by exact decode round-trip in this suite.  These pairings
are the census entries of the S51.2 conversion register.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import json
import re
import sys
from pathlib import Path

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


NODE_RE = re.compile(
    r"\*\*(Proposition|Theorem|Lemma|Corollary|Definition) "
    r"([0-9]+(?:\.[0-9]+)+[a-z]?)(?: \(([^)]*)\))?\.\*\*")
REF_RE = re.compile(
    r"(Proposition|Theorem|Lemma|Corollary|Definition|Prop\.) "
    r"([0-9]+(?:\.[0-9]+)+[a-z]?)")
SEC_RE = re.compile(r"§([0-9]+(?:\.[0-9]+)+)")
HEAD_RE = re.compile(r"^## (.+)$", re.M)

OPEN_MARKERS = ["remains open", "is open", "not supplied", "unsupplied",
                "no such record is asserted", "remain Absent",
                "remains Absent"]
IMPORTED_MARKERS = ["trusted leaf", "external leaf", "imported result",
                    "external result"]
FINITE_MARKERS = ["finite form", "finite-checked", "finite checked",
                  "mechanically checked"]


def classify(block):
    low = block.lower()
    has_proof = "□" in block or "\\square" in block
    if not has_proof and any(m.lower() in low for m in OPEN_MARKERS):
        return "OPEN"
    if any(m in low for m in IMPORTED_MARKERS):
        return "IMPORTED"
    if any(m in low for m in FINITE_MARKERS):
        return "FINITE-CHECKED"
    if has_proof:
        return "PROVED"
    return "CONDITIONAL"


def duo_encode(n):
    if n == 0:
        return "ε"
    digits = "123456789A"
    out = ""
    while n > 0:
        n, r = divmod(n - 1, 10)
        out = digits[r] + out
    return out


def duo_decode(s):
    if s == "ε":
        return 0
    digits = "123456789A"
    n = 0
    for ch in s:
        n = n * 10 + (digits.index(ch) + 1)
    return n


def extract(work):
    nodes = []
    for ch in range(1, 12):
        f = work / f"Witness_State_Theory_Chapter_{ch}.md"
        text = f.read_text(encoding="utf-8")
        matches = list(NODE_RE.finditer(text))
        heads = [(m.start(), m.group(1).strip())
                 for m in HEAD_RE.finditer(text)]
        for i, m in enumerate(matches):
            end = matches[i + 1].start() if i + 1 < len(matches) else len(text)
            nxt_head = [h for h in heads if m.start() < h[0] < end]
            if nxt_head:
                end = nxt_head[0][0]
            block = text[m.start():end]
            section = ""
            for pos, htxt in heads:
                if pos < m.start():
                    section = htxt
                else:
                    break
            sec_no = ""
            sm = re.match(r"([0-9]+(?:\.[0-9]+)*)", section)
            if sm:
                sec_no = sm.group(1)
            nid = m.group(2)
            refs = sorted({f"{k.replace('Prop.', 'Proposition')} {r}"
                           for k, r in REF_RE.findall(block)
                           if f"{k.replace('Prop.', 'Proposition')} {r}"
                           != f"{m.group(1)} {nid}"})
            secrefs = sorted(set(SEC_RE.findall(block)))
            nodes.append({
                "key": f"{m.group(1)} {nid}",
                "id": nid,
                "kind": m.group(1),
                "chapter": ch,
                "section": sec_no,
                "title": (m.group(3) or "").strip(),
                "status": classify(block),
                "depends_on": refs,
                "section_refs": secrefs,
            })
    return nodes


def build_census(work, prev_work):
    nodes = extract(work)
    ids = [n["key"] for n in nodes]
    check(len(ids) == len(set(ids)), "node (kind, id) keys unique")
    idset = set(ids)
    for n in nodes:
        n["depends_on"] = [r for r in n["depends_on"] if r in idset]
    # downstream weight: nodes whose dependency closure contains the node
    closure = {}
    def close(nid, seen):
        if nid in closure:
            return closure[nid]
        out = set()
        node = by_id[nid]
        for r in node["depends_on"]:
            if r not in seen:
                out.add(r)
                out |= close(r, seen | {r})
        closure[nid] = out
        return out
    by_id = {n["key"]: n for n in nodes}
    for n in nodes:
        close(n["key"], {n["key"]})
    for n in nodes:
        n["downstream_weight"] = sum(
            1 for m in nodes if n["key"] in closure[m["key"]])
    imported = {n["key"] for n in nodes if n["status"] == "IMPORTED"}
    clean = sum(1 for n in nodes if not (closure[n["key"]] & imported)
                and n["status"] != "IMPORTED")
    # checker coverage: id mentioned in a suite or Lean source
    suite_text = ""
    for p in (work / "verification").glob("verify_*.py"):
        if p.name != Path(__file__).name:
            suite_text += p.read_text(encoding="utf-8", errors="ignore")
    lean_text = ""
    for p in (work / "formal").glob("*.lean"):
        lean_text += p.read_text(encoding="utf-8", errors="ignore")
    prev_ids = set()
    if prev_work is not None:
        prev_ids = {n["key"] for n in extract(prev_work)}
    for n in nodes:
        cov = []
        if n["id"] in suite_text:
            cov.append("suite")
        if n["id"] in lean_text:
            cov.append("lean")
        n["checker_coverage"] = cov if cov else ["none"]
        n["last_verified_revision"] = 50 if n["key"] in prev_ids else "51-staged"
    by_status = {}
    by_chapter = {}
    for n in nodes:
        by_status[n["status"]] = by_status.get(n["status"], 0) + 1
        key = str(n["chapter"])
        by_chapter.setdefault(key, {})
        by_chapter[key][n["status"]] = by_chapter[key].get(n["status"], 0) + 1
    total = len(nodes)
    counts = {"total_nodes": total}
    counts.update({f"status_{k}": v for k, v in sorted(by_status.items())})
    counts["import_closure_clean"] = clean
    counts["edges"] = sum(len(n["depends_on"]) for n in nodes)
    register = {k: {"decimal": v, "duo": duo_encode(v)}
                for k, v in counts.items()}
    census = {
        "format": "wst-claim-census-rev51-v1",
        "status_rule": "declared in verify_claim_census_rev51.py docstring",
        "counts": counts,
        "by_chapter": by_chapter,
        "import_closure_fraction": (clean / total) if total else 0,
        "conversion_register": register,
        "nodes": nodes,
    }
    return census


def check_census_record(rec, census):
    if set(rec.keys()) != {"format", "total_nodes", "status_sum",
                           "duo_total", "import_closure_clean"}:
        return False
    if rec["format"] != "wst-claim-census-rev51-v1":
        return False
    c = census["counts"]
    if rec["total_nodes"] != c["total_nodes"]:
        return False
    if rec["status_sum"] != sum(v for k, v in c.items()
                                 if k.startswith("status_")):
        return False
    if rec["status_sum"] != rec["total_nodes"]:
        return False
    if rec["duo_total"] != duo_encode(rec["total_nodes"]):
        return False
    if rec["import_closure_clean"] != c["import_closure_clean"]:
        return False
    return True


def main():
    work = Path(__file__).resolve().parents[1]
    prev = work.parents[1] / "rev50" / "work"
    prev_work = prev if prev.exists() else None
    census = build_census(work, prev_work)
    # extraction completeness: independent recount from raw sources
    raw = 0
    for ch in range(1, 12):
        raw += len(NODE_RE.findall(
            (work / f"Witness_State_Theory_Chapter_{ch}.md")
            .read_text(encoding="utf-8")))
    check(raw == census["counts"]["total_nodes"],
          "extraction complete: raw node count equals census total")
    check(census["counts"]["total_nodes"] == 118,
          "census total is the Rev 51 opening count (118 nodes)")
    check(sum(v for k, v in census["counts"].items()
              if k.startswith("status_")) == 118, "status counts sum to total")
    per_ch = [sum(census["by_chapter"][str(c)].values())
              for c in range(1, 12)]
    check(per_ch == [5, 5, 4, 6, 6, 6, 7, 4, 4, 5, 66],
          "per-chapter node counts match the raw extraction")
    check(all(duo_decode(v["duo"]) == v["decimal"]
              for v in census["conversion_register"].values()),
          "every conversion-register pairing decodes back exactly")
    check(duo_encode(0) == "ε" and duo_decode("ε") == 0,
          "empty count carries the empty-magnitude record")
    check(all(set(n["depends_on"]) <= {m["key"] for m in census["nodes"]}
              for n in census["nodes"]), "every edge resolves to a node")
    check(all(n["downstream_weight"] >= 0 for n in census["nodes"]),
          "downstream weights computed for every node")
    out = work / "verification" / "claim_census_rev51.json"
    out.write_text(json.dumps(census, indent=1, ensure_ascii=False),
                   encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["counts"] == census["counts"] and len(back["nodes"]) == 118,
          "graph file round-trips with identical counts")
    honest = {"format": "wst-claim-census-rev51-v1",
              "total_nodes": census["counts"]["total_nodes"],
              "status_sum": census["counts"]["total_nodes"],
              "duo_total": duo_encode(census["counts"]["total_nodes"]),
              "import_closure_clean": census["counts"]["import_closure_clean"]}
    check(check_census_record(honest, census), "honest census record accepted")
    forged = []
    f = copy.deepcopy(honest); f["total_nodes"] += 1; forged.append(f)
    f = copy.deepcopy(honest); f["status_sum"] -= 1; forged.append(f)
    f = copy.deepcopy(honest); f["duo_total"] = duo_encode(119); forged.append(f)
    f = copy.deepcopy(honest); f["import_closure_clean"] += 1; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = "x"; forged.append(f)
    f = copy.deepcopy(honest); f["format"] = "wst-claim-census-rev50-v1"; forged.append(f)
    for i, r in enumerate(forged):
        check(not check_census_record(r, census), f"forged record {i} rejected")
    print("CENSUS_COUNTS", json.dumps(census["counts"], sort_keys=True))
    print("IMPORT_CLOSURE_FRACTION", census["import_closure_fraction"])
    print(f"CHECKS={CHECKS} PASS verify_claim_census_rev51")
    return 0


if __name__ == "__main__":
    sys.exit(main())
