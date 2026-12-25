"""Rev 52 gate pin cascade: global page map re-baselined.

Supersedes (does not edit) verify_global_page_map_rev51.py: that suite
asserts the STAGED baseline (status staged-baseline-carried-pdfs, 56
TOC discrepancies).  At Rev 51 assembly the generator was rerun on the
rebuilt PDFs: global_page_map_rev51.json now carries status
release-assembly-rebuilt-pdfs and toc_discrepancies == [] (the T42.8
fix).  This suite asserts the regenerated map exactly: 11 chapters,
combined 692 pp = complete PDF 692 pp, front matter 5 pp, chapter
combined ranges contiguous from page 6, every section located, and an
empty discrepancy register.  Forged records (staged status on this
tree, nonzero discrepancies, dropped chapter) are rejected.
Code layer: plain 0 under the declared code-layer exemption.
"""
import json
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0
def check(c, m):
    global CHECKS; CHECKS += 1
    if not c: raise AssertionError(m)
def accepts(rec, gmap):
    if set(rec) != {"format", "status", "total_combined_pages", "toc_discrepancies"}:
        return False
    return (rec["format"] == "wst-global-map-rev52-v1"
            and rec["status"] == gmap["status"] == "release-assembly-rebuilt-pdfs"
            and rec["total_combined_pages"] == gmap["total_combined_pages"]
            and rec["toc_discrepancies"] == len(gmap["toc_discrepancies"]) == 0)
def main():
    gmap = json.loads((HERE / "global_page_map_rev51.json").read_text())
    check(gmap["format"] == "wst-global-map-rev51-v1", "map format")
    check(gmap["status"] == "release-assembly-rebuilt-pdfs", "regenerated status")
    check(gmap["total_combined_pages"] == gmap["complete_pdf_pages"] == 692, "692 pp")
    check(gmap["frontmatter_pages"] == 5, "front matter 5")
    check(gmap["toc_discrepancies"] == [], "discrepancy register empty (T42.8)")
    chs = gmap["chapters"]
    check(len(chs) == 11 and [c["chapter"] for c in chs] == list(range(1, 12)), "11 chapters")
    expect = 6
    for c in chs:
        check(c["combined_start"] == expect, "contiguous combined ranges")
        check(c["combined_end"] == expect + c["pages"] - 1, "chapter end")
        expect += c["pages"]
        for s in c["sections"]:
            check(s["status"] == "located" and s["local_page"] is not None, "section located")
            check(s["combined_page"] == c["combined_start"] + s["local_page"] - 1, "combined page arithmetic")
    check(expect - 1 == 574, "chapter ranges close at 574")
    ap = gmap["appendix"]
    check(ap["combined_start"] == 575 and ap["combined_end"] == 692 and ap["pages"] == 118,
          "appendix range closes the volume at 692")
    honest = {"format": "wst-global-map-rev52-v1", "status": gmap["status"],
              "total_combined_pages": 692, "toc_discrepancies": 0}
    check(accepts(honest, gmap), "honest record accepted")
    for f in [dict(honest, status="staged-baseline-carried-pdfs"),
              dict(honest, toc_discrepancies=56), dict(honest, total_combined_pages=678),
              dict(honest, format="wst-global-map-rev51-v1"),
              {k: v for k, v in honest.items() if k != "status"}]:
        check(not accepts(f, gmap), "forged rejected")
    print(f"OK verify_page_map_rev52: {CHECKS} checks passed")
if __name__ == "__main__":
    main()
