"""S51.2 census refresh v2 (Rev 51): refreshed claim-graph census.

WHY THIS SUITE EXISTS.  Census v1 (verify_claim_census_rev51.py,
13:38 run) extracted 118 nodes from the tree as it stood then.
Rev 51 sections drafted AFTER v1 added claim nodes to the chapters,
so the live extraction drifted from v1's hard 118 pin: the drift was
recorded at S51.5 (13:58 run) and recomputed at S51.1 v2 (14:13 run).
This refresh is the reconciliation: it reruns the SAME extraction and
the SAME declared status rule (imported from the v1 module, not
re-implemented), asserts the refreshed baseline exactly, and writes
the refreshed graph to verification/claim_census_rev51_v2.json.

V1 HISTORY IS NOT EDITED.  The v1 suite and its graph file
claim_census_rev51.json stand as the Rev 51 opening census; this
suite asserts the v1 file still reads 118 nodes.  The delta between
v1 and the live tree is asserted to be EXACTLY one node, identified
by key, kind, chapter, section, status and dependency -- a refresh
that cannot name its own delta is not a refresh.  Downstream
consumers that read the v1 graph file (the S51.5 scope suite and its
front-matter abstract, whose spelled-out counts equal the v1 census)
are NOT silently re-based here: their regeneration is the S51.5
assembly step, queued with the Rev 51 gate pin cascade, and this
suite asserts the abstract still matches the v1 file it was written
against.

REFRESHED BASELINE (computed live by this suite, never hand-typed
into the graph): 119 nodes; PROVED 49, FINITE-CHECKED 42,
CONDITIONAL 23, IMPORTED 4, OPEN 1; edges 70; import-closure clean
111 of 119.  The one added node is Proposition 11.3r (FINITE-CHECKED,
section 11.3.20, the S51.3 sharpened enclosure), depending on
Proposition 11.3b.  Chapter 11 carries 67 nodes (was 66); every
other chapter count is unchanged from v1.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import importlib.util
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent

spec = importlib.util.spec_from_file_location(
    "census_v1", HERE / "verify_claim_census_rev51.py")
v1 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v1)

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


def check_record(rec, census):
    if set(rec.keys()) != {"format", "total_nodes", "status_sum",
                           "duo_total", "import_closure_clean",
                           "added_keys"}:
        return False
    if rec["format"] != "wst-claim-census-rev51-v2":
        return False
    c = census["counts"]
    if rec["total_nodes"] != c["total_nodes"]:
        return False
    if rec["status_sum"] != sum(v for k, v in c.items()
                                if k.startswith("status_")):
        return False
    if rec["status_sum"] != rec["total_nodes"]:
        return False
    if rec["duo_total"] != v1.duo_encode(rec["total_nodes"]):
        return False
    if rec["import_closure_clean"] != c["import_closure_clean"]:
        return False
    if rec["added_keys"] != ["Proposition 11.3r"]:
        return False
    return True


def main():
    prev = WORK.parents[1] / "rev50" / "work"
    census = v1.build_census(WORK, prev if prev.exists() else None)
    counts = census["counts"]

    # refreshed baseline, exact
    check(counts["total_nodes"] == 119, "refreshed census total is 119")
    check(counts["status_PROVED"] == 49, "PROVED 49")
    check(counts["status_FINITE-CHECKED"] == 42, "FINITE-CHECKED 42")
    check(counts["status_CONDITIONAL"] == 23, "CONDITIONAL 23")
    check(counts["status_IMPORTED"] == 4, "IMPORTED 4")
    check(counts["status_OPEN"] == 1, "OPEN 1")
    check(counts["edges"] == 70, "edges 70")
    check(counts["import_closure_clean"] == 111,
          "import-closure clean 111")
    per_ch = [sum(census["by_chapter"][str(c)].values())
              for c in range(1, 12)]
    check(per_ch == [5, 5, 4, 6, 6, 6, 7, 4, 4, 5, 67],
          "per-chapter counts: only Ch 11 moved (66 -> 67)")
    check(all(v1.duo_decode(v["duo"]) == v["decimal"]
              for v in census["conversion_register"].values()),
          "conversion register decodes back exactly at 119")

    # the delta against v1 is exactly one named node
    old = json.loads((HERE / "claim_census_rev51.json").read_text(
        encoding="utf-8"))
    check(old["counts"]["total_nodes"] == 118,
          "v1 graph file still reads 118 (history not edited)")
    old_keys = {n["key"] for n in old["nodes"]}
    new_keys = {n["key"] for n in census["nodes"]}
    check(new_keys - old_keys == {"Proposition 11.3r"},
          "added node is exactly Proposition 11.3r")
    check(old_keys - new_keys == set(), "no node removed by the refresh")
    node = [n for n in census["nodes"]
            if n["key"] == "Proposition 11.3r"][0]
    check(node["kind"] == "Proposition" and node["chapter"] == 11
          and node["section"] == "11.3.20"
          and node["status"] == "FINITE-CHECKED"
          and node["depends_on"] == ["Proposition 11.3b"]
          and node["last_verified_revision"] == "51-staged",
          "Prop. 11.3r node fields exact (S51.3, sec. 11.3.20)")

    # downstream v1 consumers are not silently re-based
    fm = (WORK / "frontmatter51.tex").read_text(encoding="utf-8")
    check("one hundred eighteen named claims" in fm
          and "forty-one are checked exactly" in fm,
          "front-matter abstract still carries the v1 counts it was "
          "written against; its regeneration stays queued with the "
          "gate pin cascade (S51.5)")

    # write the refreshed graph (v2 file; v1 file untouched)
    out_census = dict(census)
    out_census["format"] = "wst-claim-census-rev51-v2"
    out_census["refresh_note"] = (
        "Refresh of census v1 after post-v1 Rev 51 drafting; delta is "
        "exactly Proposition 11.3r (FINITE-CHECKED, sec. 11.3.20). "
        "v1 file claim_census_rev51.json stands unedited.")
    out = HERE / "claim_census_rev51_v2.json"
    out.write_text(json.dumps(out_census, indent=1, ensure_ascii=False),
                   encoding="utf-8")
    back = json.loads(out.read_text(encoding="utf-8"))
    check(back["counts"] == counts and len(back["nodes"]) == 119,
          "refreshed graph file round-trips with identical counts")
    check(json.loads((HERE / "claim_census_rev51.json").read_text(
        encoding="utf-8"))["counts"]["total_nodes"] == 118,
        "v1 graph file unchanged after the refresh write")

    honest = {"format": "wst-claim-census-rev51-v2",
              "total_nodes": counts["total_nodes"],
              "status_sum": counts["total_nodes"],
              "duo_total": v1.duo_encode(counts["total_nodes"]),
              "import_closure_clean": counts["import_closure_clean"],
              "added_keys": ["Proposition 11.3r"]}
    check(check_record(honest, census), "honest v2 record accepted")
    forged = []
    f = copy.deepcopy(honest); f["total_nodes"] = 118; forged.append(f)
    f = copy.deepcopy(honest); f["status_sum"] -= 1; forged.append(f)
    f = copy.deepcopy(honest); f["duo_total"] = v1.duo_encode(118)
    forged.append(f)
    f = copy.deepcopy(honest); f["import_closure_clean"] += 1
    forged.append(f)
    f = copy.deepcopy(honest); f["added_keys"] = []; forged.append(f)
    f = copy.deepcopy(honest)
    f["format"] = "wst-claim-census-rev51-v1"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = "x"; forged.append(f)
    for i, r in enumerate(forged):
        check(not check_record(r, census), f"forged record {i} rejected")
    print("CENSUS_V2_COUNTS", json.dumps(counts, sort_keys=True))
    print(f"CHECKS={CHECKS} PASS verify_claim_census_rev51_v2")
    return 0


if __name__ == "__main__":
    sys.exit(main())
