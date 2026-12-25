"""S51.6 (Rev 51): global contents / page map for the combined volume.

The combined PDF binds eleven standalone chapter manuscripts (own
title pages, contents, references; pagination restarts) with no
global contents or page map.  This suite guards the mechanically
generated map in verification/global_page_map_rev51.json (generator:
rev51/campaign/build_s516.py, which reads the chapter PDFs with
pdfinfo/pdftotext -- page counts from pdfinfo, chapter starts by
cumulative sum offset by the front matter, section local pages by
the body heading's first occurrence after the chapter's own
contents pages, cross-checked against the chapter TOC's printed
page numbers).

State at drafting: the chapter PDFs in this work tree are the
Rev 50 builds, carried unchanged (Rev 51 is not yet typeset), so
the map is a staged baseline -- its status field says exactly
that, and at Rev 51 assembly the generator is rerun on the rebuilt
PDFs and this suite re-asserts the regenerated map.  A map whose
status claims the Rev 51 build while the tree's PDFs are carried
is rejected.

FINDING recorded in the map (toc_discrepancies): the printed
contents of Chapters 1, 2, 4, 5 lag the body by one page and
Chapter 11's by three (their Contents outgrew the pagination the
TOC numbers were set against; the lag is constant within each
chapter).  The map's body-heading locations are
authoritative; the TOC claims are recorded, not silently trusted
and not silently corrected in the chapters (that fix belongs to
the Rev 51 typesetting pass).

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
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


def main():
    gmap = json.loads((VER / "global_page_map_rev51.json").read_text())
    check(gmap["format"] == "wst-global-map-rev51-v1", "map format")
    check(gmap["status"] == "staged-baseline-carried-pdfs",
          "map must be labeled a staged carried-PDF baseline")
    check(not (ROOT / "release").exists(),
          "release tree exists; map status rule must be revisited")

    fm = (ROOT / "frontmatter51.tex").read_text()
    fm_starts = {}
    for m in re.finditer(r"^(\d+)\.\s+\\>.*?\\dotfill\s+(\d+)\\\\", fm, re.M):
        fm_starts[int(m.group(1))] = int(m.group(2))

    chapters = gmap["chapters"]
    check([c["chapter"] for c in chapters] == list(range(1, 12)),
          "chapter list must be 1..11 in order")
    check(gmap["frontmatter_pages"] == fm_starts[1] - 1 == 5,
          "front-matter length disagrees with frontmatter51 Contents")
    start = gmap["frontmatter_pages"] + 1
    total_sections = 0
    for c in chapters:
        check(c["combined_start"] == start, "chapter start not cumulative")
        check(c["combined_start"] == fm_starts[c["chapter"]],
              "chapter start disagrees with frontmatter51 Contents")
        check(c["combined_end"] == start + c["pages"] - 1, "chapter end")
        # section index: ids/titles equal the fence-aware .md headings
        md = (ROOT / f"Witness_State_Theory_Chapter_{c['chapter']}.md").read_text()
        heads, in_fence = [], False
        for line in md.splitlines():
            if line.startswith("```"):
                in_fence = not in_fence
            elif line.startswith("# ") and not in_fence:
                heads.append(line[2:].strip())
        check([ (s["id"] + " " + s["title"]).strip() for s in c["sections"]]
              == heads, "section index disagrees with chapter headings")
        prev = 0
        for s in c["sections"]:
            check(s["status"] == "located" and s["local_page"] is not None,
                  "unlocated section in carried-PDF baseline")
            check(1 <= s["local_page"] <= c["pages"], "local page in range")
            check(s["local_page"] >= prev, "section pages not monotone")
            check(s["combined_page"] == c["combined_start"] + s["local_page"] - 1,
                  "combined page arithmetic")
            prev = s["local_page"]
        total_sections += len(c["sections"])
        start = c["combined_end"] + 1
    app = gmap["appendix"]
    check(app["combined_start"] == start == 561, "appendix start")
    check(app["combined_end"] == app["combined_start"] + app["pages"] - 1,
          "appendix end")
    check(gmap["total_combined_pages"] == app["combined_end"] == 678,
          "combined total")
    check(gmap["complete_pdf_pages"] == gmap["total_combined_pages"],
          "map total disagrees with the Complete PDF page count")
    check(gmap["section_counts"] == {"located": total_sections,
                                      "pending_rebuild": 0,
                                      "total": total_sections},
          "section counts")
    check(total_sections == 130, "top-level section count moved")

    # spot checks (body-heading locations, not TOC claims)
    ch1 = chapters[0]
    s11 = [s for s in ch1["sections"] if s["id"] == "1.1"][0]
    check(s11["local_page"] == 4 and s11["combined_page"] == 9,
          "Ch.1 Sec.1.1 spot check")
    ch11 = chapters[10]
    check(ch11["combined_start"] == 397 and ch11["pages"] == 164,
          "Ch.11 spot check")

    # TOC discrepancy register: every entry is a genuine one-page lag
    disc = gmap["toc_discrepancies"]
    check(len(disc) == 56, "TOC discrepancy count moved")
    by_id = {}
    for c in chapters:
        for s in c["sections"]:
            by_id[(c["chapter"], s["id"])] = s
    lags = {}
    for d in disc:
        s = by_id[(d["chapter"], d["id"])]
        check(s["local_page"] == d["body_local_page"], "discrepancy body page")
        lag = d["body_local_page"] - d["toc_printed_page"] - 1
        check(lag >= 1, "discrepancy is not a positive TOC lag")
        lags.setdefault(d["chapter"], set()).add(lag)
    check(all(len(v) == 1 for v in lags.values()),
          "TOC lag is not constant within a chapter")
    check({c: next(iter(v)) for c, v in lags.items()}
          == {1: 1, 2: 1, 4: 1, 5: 1, 11: 3},
          "per-chapter TOC lag register moved")

    # the human-readable global contents carries the same starts
    gc = (ROOT / "GLOBAL_CONTENTS.md").read_text()
    for c in chapters:
        check(f"combined {c['combined_start']}-{c['combined_end']}" in gc,
              "GLOBAL_CONTENTS chapter range missing")
    check(f"Total combined pages: {gmap['total_combined_pages']}" in gc,
          "GLOBAL_CONTENTS total missing")

    def accepts(rec):
        keys = {"format", "total_combined_pages", "chapters",
                "sections_located", "status", "frontmatter_match"}
        if set(rec) != keys or rec["format"] != "wst-global-map-rev51-v1":
            return False
        return (rec["total_combined_pages"] == gmap["total_combined_pages"]
                and rec["chapters"] == 11
                and rec["sections_located"] == total_sections
                and rec["status"] == gmap["status"]
                and rec["frontmatter_match"] is True)

    honest = {"format": "wst-global-map-rev51-v1",
              "total_combined_pages": gmap["total_combined_pages"],
              "chapters": 11, "sections_located": total_sections,
              "status": gmap["status"], "frontmatter_match": True}
    check(accepts(honest), "honest record rejected")
    forged = [dict(honest, total_combined_pages=679),
              dict(honest, chapters=10),
              dict(honest, sections_located=total_sections - 1),
              dict(honest, status="released"),
              dict(honest, status="final"),
              dict(honest, frontmatter_match=False),
              dict(honest, format="wst-global-map-rev50-v1"),
              {k: v for k, v in honest.items() if k != "status"},
              dict(honest, extra=1)]
    for f in forged:
        check(not accepts(f), "forged record accepted: " + str(f))
    print("GLOBAL_MAP_OK checks=%d chapters=11 sections=%d total=%d disc=%d"
          % (CHECKS, total_sections, gmap["total_combined_pages"], len(disc)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
