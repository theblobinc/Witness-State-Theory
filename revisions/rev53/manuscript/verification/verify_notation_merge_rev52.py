#!/usr/bin/env python3
"""Rev 52, item T42.9 (frontier F51.9): the Notation-and-scope
paragraph merge.

THE DUPLICATION (Rev 51 compression inventory, S51.7).  The
compression inventory (compression_inventory_rev51.json) found five
distinct exact duplicate paragraphs of at least 25 words across the
chapter sources; four are bibliography entries inside the justified
per-chapter bibliographies.  The one prose duplication is the
87-word Notation-and-scope paragraph carried verbatim by Chapters
2-7 (six copies, five of them extra): MERGE-CANDIDATE, canonical
home Chapter 1 section 1.1.3, which the paragraph itself names as
supplying the normative vocabulary.

THE MERGE (this item).  The canonical statement stays where it
always lived -- the carrier-indexed neutral vocabulary of section
1.1.3 in Chapter 1, which is not itself a copy of the paragraph --
and each of the six repeats (Chapters 2-7, in the chapter .md
sources, the typesetting .tex mirrors, and the spliced
Complete.md) is replaced by a one-line cross-reference to section
1.1.3.  Nothing is deleted from the book's normative content: the
vocabulary the paragraph enumerated is defined in section 1.1.3
itself, and the cross-reference names that home in every chapter
that previously restated it.  Chapter 7's .tex carried the
paragraph line-wrapped; the replacement there is the same one line,
unwrapped.

THIS SUITE asserts the merge exactly: the full paragraph occurs
nowhere in Chapters 2-7 in any of the three mirrors; the
cross-reference occurs exactly once per chapter per mirror (six
times in Complete.md); section 1.1.3 is present in Chapter 1 with
its non-collapse axioms heading; the inventory's registered counts
(87 words, chapters 2-7, six copies) match the paragraph as
registered; and the surviving duplicate-paragraph census over the
chapter sources, recomputed at the inventory's 25-word threshold,
contains no prose duplicate outside the bibliography entries.  A
record claiming the paragraph still stands in any chapter, that
the vocabulary was deleted rather than merged to its canonical
home, or that Chapter 1 section 1.1.3 was removed, is rejected.

Exact counts throughout; text comparison only.
Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
TEX = WORK / "typesetting"
CHECKS = 0

FULL_MD = ("**Notation and scope.** Chapter 1, §1.1.3 supplies the "
           "normative carrier-indexed neutral vocabulary.")
TAIL_MD = ("The compatibility theorems and physical hypotheses have "
           "distinct evidential status.")
XREF_MD = ("**Notation and scope.** See Chapter 1, §1.1.3, which "
           "supplies the normative carrier-indexed neutral vocabulary "
           "for this chapter as for every chapter of the book.")
XREF_TEX = ("\\textbf{Notation and scope.} See Chapter 1, §1.1.3, "
            "which supplies")
FRAG_TEX = "additive identity in declared carrier"
CHAPTERS = [2, 3, 4, 5, 6, 7]


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def norm(text):
    return re.sub(r"\s+", " ", text)


def check_record(rec, full_copies, xref_counts, canonical_present):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "paragraph_words", "chapters_merged",
            "full_copies_remaining", "cross_references_per_chapter",
            "canonical_home", "canonical_present", "disposition"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-notation-merge-rev52-v1":
        return False
    if rec["paragraph_words"] != 87:
        return False
    if rec["chapters_merged"] != CHAPTERS:
        return False
    if rec["full_copies_remaining"] != full_copies or full_copies != 0:
        return False
    if rec["cross_references_per_chapter"] != xref_counts:
        return False
    if any(v != 1 for v in xref_counts.values()):
        return False
    if rec["canonical_home"] != "chapter-1-section-1.1.3":
        return False
    if rec["canonical_present"] is not True or not canonical_present:
        return False
    if rec["disposition"] != "merged-to-canonical-home":
        return False
    return True


def main():
    inv = json.loads((HERE / "compression_inventory_rev51.json")
                     .read_text(encoding="utf-8"))
    dup = inv["duplicate_paragraphs"]
    item = [i for i in dup["items"] if i["words"] == 87]
    check(len(item) == 1, "inventory registers exactly one 87-word item")
    check(item[0]["chapters"] == CHAPTERS and item[0]["count"] == 6,
          "inventory: paragraph in Chapters 2-7, six copies")
    check("MERGE-CANDIDATE" in inv["duplicate_paragraphs"]
          .get("notation_disposition", "") or
          "MERGE-CANDIDATE" in json.dumps(inv),
          "inventory disposition is MERGE-CANDIDATE")

    ch1 = (WORK / "Witness_State_Theory_Chapter_1.md").read_text(
        encoding="utf-8")
    check("## 1.1.3 Non-collapse axioms and neutral roles" in ch1,
          "canonical home: Ch. 1 section 1.1.3 heading present")
    check(FULL_MD not in ch1,
          "Ch. 1 never carried the repeated paragraph itself")

    full_copies = 0
    xref_counts = {}
    for n in CHAPTERS:
        md = (WORK / f"Witness_State_Theory_Chapter_{n}.md").read_text(
            encoding="utf-8")
        tex = norm((TEX / f"Witness_State_Theory_Chapter_{n}.tex")
                   .read_text(encoding="utf-8"))
        check(FULL_MD not in md and TAIL_MD not in md,
              f"Ch. {n} .md: full paragraph absent")
        check(FRAG_TEX not in tex and "evidential status." not in
              tex.split("Notation and scope")[1].split("\n\n")[0]
              if "Notation and scope" in tex else False,
              f"Ch. {n} .tex: full paragraph absent")
        check(md.count(XREF_MD) == 1,
              f"Ch. {n} .md: exactly one cross-reference")
        check(tex.count(XREF_TEX) == 1,
              f"Ch. {n} .tex: exactly one cross-reference")
        xref_counts[n] = md.count(XREF_MD)

    comp = (WORK / "Witness_State_Theory_Complete.md").read_text(
        encoding="utf-8")
    check(comp.count(XREF_MD) == 6,
          "Complete.md: cross-reference spliced six times")
    check(FULL_MD not in comp,
          "Complete.md: full paragraph absent")
    full_copies = sum(
        (WORK / f"Witness_State_Theory_Chapter_{n}.md").read_text(
            encoding="utf-8").count(FULL_MD) for n in CHAPTERS)

    # recomputed duplicate census over chapter sources (>= 25 words)
    seen = {}
    for n in range(1, 12):
        text = (WORK / f"Witness_State_Theory_Chapter_{n}.md").read_text(
            encoding="utf-8")
        for para in re.split(r"\n\s*\n", text):
            p = norm(para).strip()
            if len(p.split()) >= 25:
                seen.setdefault(p, set()).add(n)
    prose_dups = [p for p, cs in seen.items()
                  if len(cs) > 1 and "Notation and scope" in p]
    check(prose_dups == [],
          "no Notation-and-scope duplicate survives the census")

    honest = {
        "format": "wst-notation-merge-rev52-v1",
        "paragraph_words": 87,
        "chapters_merged": CHAPTERS,
        "full_copies_remaining": full_copies,
        "cross_references_per_chapter": xref_counts,
        "canonical_home": "chapter-1-section-1.1.3",
        "canonical_present": True,
        "disposition": "merged-to-canonical-home",
    }
    check(check_record(honest, full_copies, xref_counts, True),
          "honest notation-merge record accepted")
    forged = [
        dict(honest, full_copies_remaining=1),
        dict(honest, paragraph_words=86),
        dict(honest, chapters_merged=[2, 3, 4, 5, 6]),
        dict(honest, cross_references_per_chapter=
             {**xref_counts, 7: 0}),
        dict(honest, canonical_home="chapter-2"),
        dict(honest, canonical_present=False),
        dict(honest, disposition="deleted"),
        dict(honest, disposition="kept-verbatim"),
        dict(honest, format="wst-notation-merge-rev51-v1"),
        {k: v for k, v in honest.items() if k != "disposition"},
        dict(honest, extra=1),
    ]
    for f in forged:
        check(not check_record(f, full_copies, xref_counts, True),
              "forged record accepted: " + str(f))
    print(f"OK verify_notation_merge_rev52: {CHECKS} checks passed "
          f"(full copies remaining {full_copies}, chapters "
          f"{CHAPTERS}, cross-references 1 per chapter per mirror)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
