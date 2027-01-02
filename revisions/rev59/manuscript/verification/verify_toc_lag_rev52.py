#!/usr/bin/env python3
"""Rev 52, item T42.8 (frontier F51.8): the chapter TOC lag, fixed in
the typesetting pass and guarded by recomputation.

THE DEFECT (Rev 51 staged baseline).  The S51.6 generator
(rev51/campaign/build_s516.py) cross-checked each chapter's printed
Contents against the body-heading locations in the carried Rev 50
PDFs and registered 56 discrepancies: the printed TOC page of a
section was less than the body's printed page (local PDF page minus
one; PDF page 1 is the unnumbered title page) by a lag constant
within each chapter -- Chapters 1, 2, 4, 5 lagged by one page and
Chapter 11 by three.  Cause: each chapter's Contents is an automatic
\\tableofcontents whose page numbers are read from the previous
build's .toc data; when a Contents outgrows the pagination its
numbers were set against and the build does not run to convergence,
every entry behind the growth inherits the stale offset.

THE FIX (typesetting pass, not hand-editing).  No TOC number is
edited anywhere: the chapter .tex sources carry exactly one
\\tableofcontents each (asserted below), and the Rev 51 release
typesetting rebuilt every chapter with XeLaTeX passes run to
convergence, so the .toc data the Contents prints is the current
build's own.  The assembly-regenerated page map
(global_page_map_rev51.json, status release-assembly-rebuilt-pdfs)
already registers toc_discrepancies == [].

THIS SUITE recomputes the cross-check from the chapter PDFs in this
tree (the Rev 51 release builds, carried into Rev 52) with the
S51.6 generator's own logic -- TOC pages identified by dot-leader
density, printed TOC pages parsed off the Contents pages, body
locations by first occurrence of the section heading after the
Contents pages, monotone in section order -- and asserts the lag
is zero in every chapter, every top-level section is located, and
the map's register is empty.  At the Rev 52 gate the same
recomputation runs on the Rev 52 rebuilt PDFs: a lag that returns
fails this suite, it cannot pass silently.  A record claiming the
fix was made by editing printed TOC numbers, or claiming the
current tree still carries the baseline lag, is rejected.

Requires pdfinfo/pdftotext (the typesetting toolchain's own tools).
Exact integer arithmetic throughout; no floating point.
Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import json
import re
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
TEX = WORK / "typesetting"
CHECKS = 0

CHAPTER_TITLES = {
    1: "Physical states and their witnesses",
    2: "The relativistic particle",
    3: "The free relativistic string",
    4: "Conformal field theory on the worldsheet",
    5: "String perturbation theory",
    6: "The superstring",
    7: "Introduction to string dualities",
    8: "A dynamical radius witness and a postulated effective extension",
    9: "Reconstruction convergence and formal foundations",
    10: "Physical cuts, zero modes, worldsheet renormalization and evidence",
    11: "Composed evidence, resonance decay and dynamical obstructions",
}
BASELINE_TOTAL = 56
BASELINE_LAGS = {1: 1, 2: 1, 4: 1, 5: 1, 11: 3}


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def pdf_page_texts(pdf):
    out = subprocess.run(["pdftotext", "-layout", str(pdf), "-"],
                         capture_output=True, text=True, check=True).stdout
    return out.split("\f")


def norm(s):
    return re.sub(r"\s+", " ", s).strip().lower()


def compact(s):
    return re.sub(r"[^a-z0-9]", "", s.lower())


def chapter_discrepancies(num):
    """S51.6 cross-check for one chapter: (discrepancies, located,
    headings).  A discrepancy is a section whose printed TOC page
    differs from the body printed page (local PDF page - 1)."""
    pdf = WORK / f"Witness_State_Theory_Chapter_{num}.pdf"
    md = (WORK / f"Witness_State_Theory_Chapter_{num}.md").read_text(
        encoding="utf-8")
    raw = pdf_page_texts(pdf)
    ctexts = [compact(norm(t)) for t in raw]
    toc_last = 0
    for i, t in enumerate(raw):
        if t.count(". . .") >= 5:
            toc_last = i + 1
    toc_printed = {}
    for t in raw[:toc_last]:
        for ln in t.splitlines():
            m = re.match(r"^\s*(\d+(?:\.\d+)*)\s+(.*?)\s{2,}(\d+)\s*$", ln)
            if m and ". . ." not in ln:
                toc_printed[m.group(1)] = int(m.group(3))
    heads, in_fence = [], False
    for line in md.splitlines():
        if line.startswith("```"):
            in_fence = not in_fence
        elif line.startswith("# ") and not in_fence:
            heads.append(line[2:].strip())
    disc, located, prev = [], 0, toc_last
    for hi, heading in enumerate(heads):
        sm = re.match(r"^(\d+(?:\.\d+)*)\s+(.*)$", heading)
        sec_id, sec_title = (sm.group(1), sm.group(2)) if sm else ("", heading)
        local = None
        if hi == 0 and compact(sec_title) == compact(CHAPTER_TITLES[num]):
            local = 1
        else:
            needle = compact(sec_id + " " + sec_title)[:80]
            for i in range(max(toc_last, prev - 1), len(ctexts)):
                if needle and needle in ctexts[i]:
                    local = i + 1
                    break
        if local is not None:
            located += 1
            prev = local
            if sec_id in toc_printed and local != toc_printed[sec_id] + 1:
                disc.append({"chapter": num, "id": sec_id,
                             "toc_printed_page": toc_printed[sec_id],
                             "body_local_page": local})
    return disc, located, len(heads), len(toc_printed)


def check_record(rec, total_disc, chapters_checked, sections_located,
                 map_empty):
    if set(rec.keys()) != {"format", "baseline_discrepancies",
                           "baseline_lag_chapters",
                           "current_discrepancies", "chapters_checked",
                           "sections_located", "map_register_empty",
                           "fix_mechanism"}:
        return False
    if rec["format"] != "wst-toc-lag-rev52-v1":
        return False
    if rec["baseline_discrepancies"] != BASELINE_TOTAL:
        return False
    if rec["baseline_lag_chapters"] != sorted(BASELINE_LAGS):
        return False
    if rec["current_discrepancies"] != total_disc or total_disc != 0:
        return False
    if rec["chapters_checked"] != chapters_checked or chapters_checked != 11:
        return False
    if rec["sections_located"] != sections_located:
        return False
    if rec["map_register_empty"] is not True or not map_empty:
        return False
    if rec["fix_mechanism"] != "typesetting-rebuild-to-convergence":
        return False
    return True


def main():
    # the baseline register, as recorded at Rev 51
    frontier = (WORK / "FRONTIER_PASS51.md").read_text(encoding="utf-8")
    check("56 discrepancies (Ch. 1/2/4/5 by one page, Ch. 11 by three)"
          in frontier, "F51.8 baseline register moved")
    check(sum(1 for _ in BASELINE_LAGS) == 5, "five lagging chapters")
    check(sorted(set(BASELINE_LAGS.values())) == [1, 3],
          "baseline lags are one page (four chapters) and three (Ch. 11)")

    # the mechanism: exactly one automatic \tableofcontents per chapter
    for num in range(1, 12):
        tex = (TEX / f"Witness_State_Theory_Chapter_{num}.tex").read_text(
            encoding="utf-8")
        check(tex.count("\\tableofcontents") == 1,
              f"Ch. {num}: exactly one automatic tableofcontents")

    # the assembly-regenerated map already registers the fix
    gmap = json.loads((HERE / "global_page_map_rev51.json").read_text(
        encoding="utf-8"))
    check(gmap["status"] == "release-assembly-rebuilt-pdfs",
          "map status is the rebuilt-PDF assembly map")
    check(gmap["toc_discrepancies"] == [],
          "assembly map registers zero TOC discrepancies")
    map_sections = sum(len(c["sections"]) for c in gmap["chapters"])

    # recomputation from the PDFs in this tree
    total_disc, total_located, total_heads = 0, 0, 0
    for num in range(1, 12):
        disc, located, heads, toc_n = chapter_discrepancies(num)
        check(toc_n >= 1, f"Ch. {num}: printed Contents entries parsed")
        check(located == heads,
              f"Ch. {num}: every top-level section located in the PDF")
        check(disc == [], f"Ch. {num}: TOC lag is zero (got {disc[:2]})")
        total_disc += len(disc)
        total_located += located
        total_heads += heads
    check(total_disc == 0, "current discrepancy total is zero")
    check(total_located == total_heads == map_sections,
          "located sections match the assembly map's section index")

    honest = {
        "format": "wst-toc-lag-rev52-v1",
        "baseline_discrepancies": BASELINE_TOTAL,
        "baseline_lag_chapters": sorted(BASELINE_LAGS),
        "current_discrepancies": total_disc,
        "chapters_checked": 11,
        "sections_located": total_located,
        "map_register_empty": True,
        "fix_mechanism": "typesetting-rebuild-to-convergence",
    }
    check(check_record(honest, total_disc, 11, total_located, True),
          "honest TOC-lag record accepted")
    forged = [
        dict(honest, current_discrepancies=56),
        dict(honest, baseline_discrepancies=0),
        dict(honest, baseline_lag_chapters=[1, 2, 4, 5]),
        dict(honest, chapters_checked=10),
        dict(honest, sections_located=total_located - 1),
        dict(honest, map_register_empty=False),
        dict(honest, fix_mechanism="hand-edited-toc-numbers"),
        dict(honest, fix_mechanism="toc-removed"),
        dict(honest, format="wst-toc-lag-rev51-v1"),
        {k: v for k, v in honest.items() if k != "fix_mechanism"},
        dict(honest, extra=1),
    ]
    for f in forged:
        check(not check_record(f, total_disc, 11, total_located, True),
              "forged record accepted: " + str(f))
    print(f"OK verify_toc_lag_rev52: {CHECKS} checks passed "
          f"(baseline 56, current {total_disc}, sections {total_located})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
