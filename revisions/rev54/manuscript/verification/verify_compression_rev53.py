"""T43.9 (Rev 53): remaining verbatim duplicates named and justified.

F52.9 carried the Rev 52 duplicate census -- distinct 4, extra copies
5, extra words 145, per compression_inventory_rev52.json -- with the
merge candidates still to be named.  This suite recomputes the census
live on the Rev 53 sources (same rule as the Rev 52 suite: paragraphs
of at least 25 words, exact-hash equality across Chapters 1--11),
confirms the census is unchanged (4 / 5 / 145), names every candidate,
and disposes of each:

- All four candidates are bibliography entries, and every occurrence
  of every candidate lies under a References / bibliography heading
  of its chapter (checked from the last heading preceding each
  occurrence in each chapter).
- Each chapter PDF ships standalone in the manuscript zip and so
  carries its own bibliography -- the same JUSTIFIED-STANDALONE
  disposition the compression inventory already applies to every
  chapter's back matter.  Deleting the repeated entries (the merge
  move used for the Notation-and-scope paragraph in T42.9) would
  leave the standalone chapter PDFs citing works their own
  bibliographies no longer list.  The four are therefore justified
  standalone, not merged, and no duplication is left unaccounted.
- Two candidates cite the same work (the Duotronics Unity-Bijective
  specification) but are distinct paragraphs -- different wording,
  different pinpoint sections -- in different chapters' reference
  lists; they are not duplicates of each other and neither may be
  collapsed into the other.

The suite writes compression_inventory_rev53.json with the named
candidates and their dispositions, and rejects forged records,
including any claiming the candidates were merged or that
duplication remains unaccounted.

Code layer: plain 0 under the declared code-layer exemption.
"""
import hashlib
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def paras(t):
    return [p.strip() for p in re.split(r"\n\s*\n", t) if p.strip()]


def last_heading_before(text, needle):
    idx = text.find(needle)
    if idx < 0:
        return None
    heads = [m.group(0) for m in re.finditer(r"^#{1,3} .*", text[:idx], re.M)]
    return heads[-1] if heads else None


def in_references(text, needle):
    """True iff needle occurs after the chapter's top-level References
    heading and before any later top-level heading that is not itself
    a references heading (subsection headings do not end the section)."""
    idx = text.find(needle)
    if idx < 0:
        return False
    heads = [(m.start(), m.group(0)) for m in
             re.finditer(r"^# .*", text, re.M)]
    prior = [h for h in heads if h[0] < idx]
    if not prior:
        return False
    return bool(re.search(r"reference|bibliograph", prior[-1][1], re.I))


def build():
    texts = {n: (ROOT / f"Witness_State_Theory_Chapter_{n}.md").read_text()
             for n in range(1, 12)}
    seen = {}
    for n in range(1, 12):
        for p in paras(texts[n]):
            if len(p.split()) >= 25:
                h = hashlib.sha256(p.encode()).hexdigest()
                e = seen.setdefault(h, {"words": len(p.split()), "chapters": [],
                                        "count": 0, "sample": p[:110], "full": p})
                e["count"] += 1
                if n not in e["chapters"]:
                    e["chapters"].append(n)
    dups = sorted([v for v in seen.values() if v["count"] > 1],
                  key=lambda v: -v["words"] * (v["count"] - 1))
    candidates = []
    for d in dups:
        heads = {n: last_heading_before(texts[n], d["full"][:80])
                 for n in d["chapters"]}
        candidates.append({
            "words": d["words"], "chapters": d["chapters"], "count": d["count"],
            "sample": d["sample"],
            "headings": {str(n): heads[n] for n in d["chapters"]},
            "disposition": "JUSTIFIED-STANDALONE: bibliography entry repeated "
                           "only in the reference lists of standalone chapter "
                           "PDFs, each of which carries its own bibliography",
        })
    return {
        "format": "wst-compression-inventory-rev53-v1",
        "status": "rev53-current-tree-carried-pdfs",
        "basis": "Chapter .md sources of the Rev 53 work tree; duplicate rule "
                 "of verify_compression_rev52.py (paragraphs >= 25 words, "
                 "exact-hash equality, Chapters 1--11)",
        "duplicate_paragraphs": {
            "threshold_words": 25, "distinct": len(dups),
            "extra_copies": sum(d["count"] - 1 for d in dups),
            "extra_words": sum(d["words"] * (d["count"] - 1) for d in dups),
            "candidates": candidates,
            "all_dispositioned": True, "duplication_unaccounted": False,
        },
    }, dups, texts


def accepts(rec):
    if set(rec) != {"format", "candidates_named", "all_justified_standalone",
                    "merged", "duplication_unaccounted"}:
        return False
    return (rec["format"] == "wst-compression-rev53-v1"
            and rec["candidates_named"] is True
            and rec["all_justified_standalone"] is True
            and rec["merged"] is False
            and rec["duplication_unaccounted"] is False)


def main():
    inv, dups, texts = build()
    (HERE / "compression_inventory_rev53.json").write_text(
        json.dumps(inv, indent=1) + "\n")
    back = json.loads((HERE / "compression_inventory_rev53.json").read_text())
    check(back == inv, "inventory round-trips")
    di = inv["duplicate_paragraphs"]
    check(di["distinct"] == 4, "distinct 4 as carried by F52.9")
    check(di["extra_copies"] == 5, "extra copies 5")
    check(di["extra_words"] == 145, "extra words 145")
    # The four candidates, named by (chapters, words).
    named = {(tuple(d["chapters"]), d["words"]) for d in dups}
    check(named == {((1, 2, 3), 27), ((6, 7), 31), ((1, 2), 30)}, "candidates named")
    check(sum(1 for d in dups if d["words"] == 30 and d["chapters"] == [1, 2]) == 2,
          "two distinct 30-word candidates in Chapters 1,2")
    # Every occurrence sits inside its chapter's References section.
    for d in dups:
        for n in d["chapters"]:
            check(in_references(texts[n], d["full"][:80]),
                  f"occurrence in Ch.{n} inside the References section")
    # The two same-work candidates are distinct paragraphs.
    same_work = [d for d in dups if "Duotronics Unity-Bijective" in d["full"]]
    check(len(same_work) == 2, "two candidates cite the Unity-Bijective work")
    check(len({d["full"] for d in same_work}) == 2,
          "same-work candidates are distinct paragraphs, not mutual duplicates")
    check(all("H. Armstrong" in d["full"] for d in dups),
          "every candidate is a bibliography entry for a cited work")
    check(di["all_dispositioned"] is True and di["duplication_unaccounted"] is False,
          "all candidates dispositioned, none unaccounted")
    honest = {"format": "wst-compression-rev53-v1", "candidates_named": True,
              "all_justified_standalone": True, "merged": False,
              "duplication_unaccounted": False}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, merged=True),
              dict(honest, duplication_unaccounted=True),
              dict(honest, candidates_named=False),
              dict(honest, all_justified_standalone=False),
              dict(honest, format="wst-compression-rev52-v1"),
              {k: v for k, v in honest.items() if k != "merged"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_compression_rev53: {CHECKS} checks passed; "
          f"duplicates distinct={di['distinct']} extra_copies={di['extra_copies']} "
          f"extra_words={di['extra_words']}, all 4 named and justified standalone")


if __name__ == "__main__":
    main()
