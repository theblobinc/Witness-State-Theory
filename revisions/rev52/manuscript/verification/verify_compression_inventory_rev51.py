"""S51.7 (Rev 51): compression gate -- inventory with dispositions.

Meta AI's structural point on the released Rev 50: v2 330 pp ->
Rev 50 678 pp; a loop that only appends shows productivity, not
convergence.  This suite guards the first compression inventory
(verification/compression_inventory_rev51.json, generated
mechanically by rev51/campaign/build_s517.py; human layer:
COMPRESSION_INVENTORY.md at the work root).  The Rev 51 gate
criterion, per the seed: the inventory EXISTS with dispositions,
and the combined volume's duplicated matter is either consolidated
or explicitly justified per instance.

What the inventory measures (all recomputed here, not trusted):
- FRONT: per-chapter title+contents pages before the first body
  section, from the S51.6 global page map -- 29 pp over 11 chapters.
- BACK: per-chapter bibliography pages from the References-titled
  section to the chapter end -- 19 pp over 10 chapters; Chapter 9
  carries no References section (recorded exception).
- Both are JUSTIFIED-STANDALONE per instance: every chapter PDF
  ships standalone in the manuscript zip, so each carries its own
  title, contents and bibliography.
- DUP-PARA: exact duplicate paragraphs (>= 25 words) across the
  chapter .md sources -- 5 distinct, 10 extra copies, 580 extra
  words; the one prose duplication (Notation-and-scope, Chapters
  2-7) is a named MERGE-CANDIDATE with its canonical home in
  Chapter 1 section 1.1.3; the rest are bibliography entries.
- APPENDIX OVERLAP: Chapter 11 vs its verification appendix share
  zero verbatim paragraphs >= 25 words -- the appendix is a move
  (sections 11.6.28-11.6.109), not a copy.  Its 118 pp of per-pass
  slices are INVENTORIED as the growth structure; deletion only
  where a later consolidated section fully carries a slice, under
  the correction directive, assessed at the frontier pass.
- GROWTH: Rev 49 660 pp -> Rev 50 678 pp (+18), from the campaign
  STATE release records; Rev 51 is a staged carried baseline and
  asserts no delta of its own.

State at drafting: chapter PDFs are the Rev 50 builds carried
unchanged; the inventory is regenerated at Rev 51 assembly.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
import hashlib
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
VER = ROOT / "verification"
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


def paras(t):
    return [re.sub(r"\s+", " ", p.strip()) for p in re.split(r"\n\s*\n", t)]


def main():
    inv = json.loads((VER / "compression_inventory_rev51.json").read_text())
    check(inv["format"] == "wst-compression-inventory-rev51-v1", "inventory format")
    check(inv["status"] == "staged-baseline-carried-pdfs",
          "inventory must be labeled a staged carried-PDF baseline")
    check(not (ROOT / "release").exists(),
          "release tree exists; inventory status rule must be revisited")
    md = (ROOT / "COMPRESSION_INVENTORY.md").read_text()
    check("MERGE-CANDIDATE" in md and "S51.7" in md, "human inventory layer")

    gmap = json.loads((VER / "global_page_map_rev51.json").read_text())
    check(inv["combined_pages"] == 678, "combined page count")
    front_total = back_total = 0
    check(len(inv["chapters"]) == 11, "eleven chapter instances required")
    for ic, gc in zip(inv["chapters"], gmap["chapters"]):
        check(ic["chapter"] == gc["chapter"] and ic["pages"] == gc["pages"],
              "chapter instance disagrees with page map")
        secs = list(gc["sections"])
        if secs and not secs[0]["id"]:
            secs = secs[1:]
        check(ic["front_pages"] == secs[0]["local_page"] - 1, "front pages ch")
        refs = [s for s in secs if re.search(r"reference|bibliograph", s["title"], re.I)]
        expect_back = (gc["pages"] - refs[0]["local_page"] + 1) if refs else 0
        check(ic["back_pages"] == expect_back, "back pages ch")
        check(ic["front_disposition"].startswith("JUSTIFIED-STANDALONE"),
              "front matter not justified per instance")
        check(ic["back_disposition"].startswith(
            "JUSTIFIED-STANDALONE" if refs else "NO BACK MATTER"),
            "back matter disposition wrong for instance")
        front_total += ic["front_pages"]; back_total += ic["back_pages"]
    check(front_total == inv["front_total"] == 29, "front total")
    check(back_total == inv["back_total"] == 19, "back total")

    seen = {}
    for n in range(1, 12):
        for p in paras((ROOT / f"Witness_State_Theory_Chapter_{n}.md").read_text()):
            if len(p.split()) >= 25:
                h = hashlib.sha256(p.encode()).hexdigest()
                e = seen.setdefault(h, {"words": len(p.split()), "chapters": [], "count": 0, "sample": p[:110]})
                e["count"] += 1
                if n not in e["chapters"]:
                    e["chapters"].append(n)
    dups = sorted([v for v in seen.values() if v["count"] > 1],
                  key=lambda v: -v["words"] * (v["count"] - 1))
    di = inv["duplicate_paragraphs"]
    check(di["distinct"] == len(dups) == 5, "duplicate paragraph count")
    check(di["extra_copies"] == sum(d["count"] - 1 for d in dups) == 10, "extra copies")
    check(di["extra_words"] == sum(d["words"] * (d["count"] - 1) for d in dups) == 580,
          "extra words")
    check(di["items"] == dups, "duplicate items disagree with recomputation")
    notation = [d for d in dups if d["sample"].startswith("**Notation and scope.**")]
    check(len(notation) == 1 and notation[0]["chapters"] == [2, 3, 4, 5, 6, 7]
          and notation[0]["count"] == 6, "notation paragraph duplication moved")
    check("MERGE-CANDIDATE" in di["notation_disposition"], "notation disposition")

    s11 = {p for p in paras((ROOT / "Witness_State_Theory_Chapter_11.md").read_text()) if len(p.split()) >= 25}
    sapp = {p for p in paras((ROOT / "WST_Chapter_11_Verification_Appendix.md").read_text()) if len(p.split()) >= 25}
    check(inv["appendix_overlap"]["verbatim_overlap"] == len(s11 & sapp) == 0,
          "appendix is a copy, not a move")
    check(inv["appendix_overlap"]["disposition"].startswith("JUSTIFIED"), "appendix disposition")
    check(inv["growth"]["rev50_pages"] - inv["growth"]["rev49_pages"]
          == inv["growth"]["rev50_delta"] == 18, "growth arithmetic")
    check(inv["gate_criterion"]["inventory_exists_with_dispositions"] is True,
          "gate criterion flag")

    def accepts(rec):
        keys = {"format", "inventory_complete", "all_instances_dispositioned",
                "status_state", "duplication_unaccounted"}
        if set(rec) != keys or rec["format"] != "wst-compression-rev51-v1":
            return False
        state_ok = (rec["status_state"] == "staged"
                    or (rec["status_state"] == "released" and (ROOT / "release").exists()))
        return (rec["inventory_complete"] is True
                and rec["all_instances_dispositioned"] is True
                and state_ok and rec["duplication_unaccounted"] is False)

    honest = {"format": "wst-compression-rev51-v1", "inventory_complete": True,
              "all_instances_dispositioned": True, "status_state": "staged",
              "duplication_unaccounted": False}
    check(accepts(honest), "honest record rejected")
    forged = [dict(honest, inventory_complete=False),
              dict(honest, all_instances_dispositioned=False),
              dict(honest, status_state="released"),
              dict(honest, duplication_unaccounted=True),
              dict(honest, format="wst-compression-rev50-v1"),
              {k: v for k, v in honest.items() if k != "duplication_unaccounted"},
              dict(honest, extra=1),
              dict(honest, status_state="unknown"),
              dict(honest, inventory_complete="yes")]
    for f in forged:
        check(not accepts(f), "forged record accepted: " + str(f))
    print("COMPRESSION_OK checks=%d front=%d back=%d dups=%d" % (CHECKS, front_total, back_total, len(dups)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
