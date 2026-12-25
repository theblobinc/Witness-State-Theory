"""T44.8 (Rev 54): assembly page-map regeneration, staged stage.

F53.8 required the Rev 53 assembly to regenerate the global page map
under a Rev 53 name/status; that was done: verification/
global_page_map_rev53.json carries format wst-global-map-rev53-v1,
status release-assembly-rebuilt-pdfs, 719 pp, toc_discrepancies == [].
T44.8 is the same item one revision on: the Rev 54 map may be
regenerated only at Rev 54 assembly, from PDFs rebuilt from the
Rev 54 sources.  This suite pins the staged truth exactly:

- the Rev 53 map is intact (11 chapters, contiguous combined ranges
  from page 6 after 5 front-matter pages, appendix closing the
  volume at 719, every section located, discrepancy register empty);
- the chapter PDFs in the Rev 54 work tree are still those Rev 53
  release builds, carried unchanged -- their pdfinfo page counts
  match the Rev 53 map chapter for chapter, the appendix matches,
  and the combined PDF is 719 pp;
- the Rev 54 additions (Ch. 11 Secs. 11.6.155--11.6.158 and
  Sec. 11.5.19, Ch. 1 Sec. 1.8.13) are present in the .md sources
  and ABSENT from the carried PDFs, so no Rev 54-named map exists
  yet and any record claiming release-assembly status for Rev 54
  now is forged.

At Rev 54 gate assembly the generator is rerun on the rebuilt PDFs,
global_page_map_rev54.json is written with status
release-assembly-rebuilt-pdfs, and this suite is superseded by a
gate suite asserting that regenerated map (the Rev 53 pattern).

Code layer: plain 0 under the declared code-layer exemption.
"""
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def pdf_pages(path):
    out = subprocess.run(["pdfinfo", str(path)], capture_output=True,
                         text=True, check=True).stdout
    for line in out.splitlines():
        if line.startswith("Pages:"):
            return int(line.split()[1])
    raise AssertionError(f"no Pages line for {path}")


def pdf_text(path):
    return subprocess.run(["pdftotext", str(path), "-"], capture_output=True,
                          text=True, check=True).stdout


def accepts(rec, staged_status):
    if set(rec) != {"format", "status", "total_combined_pages",
                    "toc_discrepancies"}:
        return False
    return (rec["format"] == "wst-global-map-rev54-v1"
            and rec["status"] == staged_status
            and rec["total_combined_pages"] == 719
            and rec["toc_discrepancies"] == 0)


def main():
    gmap = json.loads((HERE / "global_page_map_rev53.json").read_text())
    check(gmap["format"] == "wst-global-map-rev53-v1", "rev53 map format")
    check(gmap["status"] == "release-assembly-rebuilt-pdfs",
          "rev53 map regenerated at Rev 53 assembly (F53.8 closed)")
    check(gmap["total_combined_pages"] == gmap["complete_pdf_pages"] == 719,
          "rev53 map 719 pp")
    check(gmap["frontmatter_pages"] == 5, "front matter 5")
    check(gmap["toc_discrepancies"] == [], "discrepancy register empty")
    chs = gmap["chapters"]
    check(len(chs) == 11 and [c["chapter"] for c in chs] == list(range(1, 12)),
          "11 chapters")
    expect = 6
    for c in chs:
        check(c["combined_start"] == expect, "contiguous combined ranges")
        check(c["combined_end"] == expect + c["pages"] - 1, "chapter end")
        expect += c["pages"]
        for s in c["sections"]:
            check(s["status"] == "located" and s["local_page"] is not None,
                  "section located")
            check(s["combined_page"] == c["combined_start"] + s["local_page"] - 1,
                  "combined page arithmetic")
    check(expect - 1 == 601, "chapter ranges close at 601")
    ap = gmap["appendix"]
    check(ap["combined_start"] == 602 and ap["combined_end"] == 719
          and ap["pages"] == 118, "appendix closes volume at 719")
    check(gmap["section_counts"] == {"located": 130, "pending_rebuild": 0,
                                      "total": 130}, "section counts")

    # Carried PDFs still match the Rev 53 map exactly.
    for c in chs:
        p = ROOT / f"Witness_State_Theory_Chapter_{c['chapter']}.pdf"
        check(pdf_pages(p) == c["pages"], f"carried Ch{c['chapter']} pages")
    check(pdf_pages(ROOT / "WST_Chapter_11_Verification_Appendix.pdf") == 118,
          "carried appendix pages")
    check(pdf_pages(ROOT / "Witness_State_Theory_Complete.pdf") == 719,
          "carried complete PDF 719")

    # Rev 54 additions: in the sources, not yet in the carried PDFs.
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
    for sec in ("11.6.155", "11.6.156", "11.6.157", "11.6.158", "11.5.19"):
        check(sec in ch11, f"Rev 54 section {sec} in Ch 11 source")
    check("1.8.13" in ch1, "Rev 54 section 1.8.13 in Ch 1 source")
    t11 = pdf_text(ROOT / "Witness_State_Theory_Chapter_11.pdf")
    t1 = pdf_text(ROOT / "Witness_State_Theory_Chapter_1.pdf")
    for sec in ("11.6.155", "11.6.158"):
        check(sec not in t11, f"section {sec} pending rebuild in Ch 11 PDF")
    check("1.8.13" not in t1, "section 1.8.13 pending rebuild in Ch 1 PDF")
    check(not (HERE / "global_page_map_rev54.json").exists(),
          "no Rev 54 map before the Rev 54 rebuild")

    staged = "staged-carried-rev53-pdfs-pending-rev54-rebuild"
    honest = {"format": "wst-global-map-rev54-v1", "status": staged,
              "total_combined_pages": 719, "toc_discrepancies": 0}
    check(accepts(honest, staged), "honest staged record accepted")
    for f in [dict(honest, status="release-assembly-rebuilt-pdfs"),
              dict(honest, status="staged-baseline-carried-pdfs"),
              dict(honest, toc_discrepancies=56),
              dict(honest, total_combined_pages=703),
              dict(honest, format="wst-global-map-rev53-v1"),
              {k: v for k, v in honest.items() if k != "status"}]:
        check(not accepts(f, staged), "forged rejected")
    print(f"OK verify_page_map_rev54: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
