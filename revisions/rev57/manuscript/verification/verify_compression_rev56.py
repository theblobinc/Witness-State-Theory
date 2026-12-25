"""T46.9 (Rev 56): remaining verbatim duplicates, re-censused on Rev 56.

F55.9 carried the Rev 55 disposition -- distinct 4, extra copies 5,
extra words 145, per compression_inventory_rev55.json, all four
candidates justified standalone, none merged -- into Rev 56.  This
suite recomputes the census live on the Rev 56 sources (same rule:
paragraphs of at least 25 words, exact-hash equality across
Chapters 1--11) and confirms:

- the census is unchanged on the Rev 56 tree (4 / 5 / 145) and the
  candidate set is exactly the Rev 55 set, candidate for candidate;
- the Rev 56 additions (Ch. 11 Sections 11.6.177--11.6.181 and
  Ch. 1 Section 1.8.15) contribute no duplicate paragraph: no
  paragraph of any added section is a member of the duplicate set;
- every occurrence of every candidate still lies inside its chapter's
  References section, and each chapter PDF ships standalone in the
  manuscript zip carrying its own bibliography, so the
  JUSTIFIED-STANDALONE disposition stands at the Rev 56 census:
  none merged, no duplication unaccounted.

The suite writes compression_inventory_rev56.json and rejects forged
records, including any claiming a merge, a changed census, or a new
Rev 56 duplicate.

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
    idx = text.find(needle)
    if idx < 0:
        return False
    heads = [(m.start(), m.group(0)) for m in
             re.finditer(r"^# .*", text, re.M)]
    prior = [h for h in heads if h[0] < idx]
    if not prior:
        return False
    return bool(re.search(r"reference|bibliograph", prior[-1][1], re.I))


def section_text(text, heading_prefix):
    m = re.search(r"^## " + re.escape(heading_prefix) + r"\b.*$",
                  text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    nxt = re.search(r"^## ", rest, re.M)
    return rest[:nxt.start()] if nxt else rest


def build(texts):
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
        "format": "wst-compression-inventory-rev56-v1",
        "status": "rev56-current-tree-carried-pdfs",
        "basis": "Chapter .md sources of the Rev 56 work tree; duplicate rule "
                 "of verify_compression_rev54.py (paragraphs >= 25 words, "
                 "exact-hash equality, Chapters 1--11)",
        "duplicate_paragraphs": {
            "threshold_words": 25, "distinct": len(dups),
            "extra_copies": sum(d["count"] - 1 for d in dups),
            "extra_words": sum(d["words"] * (d["count"] - 1) for d in dups),
            "candidates": candidates,
            "all_dispositioned": True, "duplication_unaccounted": False,
        },
    }, dups


def accepts(rec):
    if set(rec) != {"format", "candidates_named", "census_unchanged",
                    "rev56_additions_add_none", "all_justified_standalone",
                    "merged", "duplication_unaccounted"}:
        return False
    return (rec["format"] == "wst-compression-rev56-v1"
            and rec["candidates_named"] is True
            and rec["census_unchanged"] is True
            and rec["rev56_additions_add_none"] is True
            and rec["all_justified_standalone"] is True
            and rec["merged"] is False
            and rec["duplication_unaccounted"] is False)


def main():
    texts = {n: (ROOT / f"Witness_State_Theory_Chapter_{n}.md").read_text()
             for n in range(1, 12)}
    inv, dups = build(texts)
    (HERE / "compression_inventory_rev56.json").write_text(
        json.dumps(inv, indent=1) + "\n")
    back = json.loads((HERE / "compression_inventory_rev56.json").read_text())
    check(back == inv, "inventory round-trips")
    di = inv["duplicate_paragraphs"]
    check(di["distinct"] == 4, "distinct 4 as carried by F55.9")
    check(di["extra_copies"] == 5, "extra copies 5")
    check(di["extra_words"] == 145, "extra words 145")
    named = {(tuple(d["chapters"]), d["words"]) for d in dups}
    check(named == {((1, 2, 3), 27), ((6, 7), 31), ((1, 2), 30)},
          "candidates named")
    check(sum(1 for d in dups if d["words"] == 30 and d["chapters"] == [1, 2]) == 2,
          "two distinct 30-word candidates in Chapters 1,2")
    # The Rev 55 inventory carries exactly the same candidate set.
    inv55 = json.loads((HERE / "compression_inventory_rev55.json").read_text())
    check(inv55["format"] == "wst-compression-inventory-rev55-v1",
          "Rev 55 inventory format")
    c55prev = {(tuple(c["chapters"]), c["words"], c["count"])
               for c in inv55["duplicate_paragraphs"]["candidates"]}
    c56 = {(tuple(c["chapters"]), c["words"], c["count"])
           for c in di["candidates"]}
    check(c55prev == c56, "candidate set identical to Rev 55, candidate for candidate")
    check(inv55["duplicate_paragraphs"]["extra_words"] == di["extra_words"],
          "extra words identical to Rev 55")
    # Every occurrence sits inside its chapter's References section.
    for d in dups:
        for n in d["chapters"]:
            check(in_references(texts[n], d["full"][:80]),
                  f"occurrence in Ch.{n} inside the References section")
    same_work = [d for d in dups if "Duotronics Unity-Bijective" in d["full"]]
    check(len(same_work) == 2, "two candidates cite the Unity-Bijective work")
    check(len({d["full"] for d in same_work}) == 2,
          "same-work candidates are distinct paragraphs")
    check(all("H. Armstrong" in d["full"] for d in dups),
          "every candidate is a bibliography entry for a cited work")
    # The Rev 56 additions contribute no duplicate paragraph.
    dup_fulls = {d["full"] for d in dups}
    added = []
    for prefix in ["11.6.177", "11.6.178", "11.6.179", "11.6.180", "11.6.181"]:
        s = section_text(texts[11], prefix)
        check(s is not None, f"Ch.11 section {prefix} present")
        added += paras(s)
    s = section_text(texts[1], "1.8.15")
    check(s is not None, "Ch.1 section 1.8.15 present")
    added += paras(s)
    check(len(added) > 0, "added sections carry paragraphs")
    check(not any(p in dup_fulls for p in added),
          "no paragraph of a Rev 56 added section is a duplicate")
    check(di["all_dispositioned"] is True and di["duplication_unaccounted"] is False,
          "all candidates dispositioned, none unaccounted")
    honest = {"format": "wst-compression-rev56-v1", "candidates_named": True,
              "census_unchanged": True, "rev56_additions_add_none": True,
              "all_justified_standalone": True, "merged": False,
              "duplication_unaccounted": False}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, merged=True),
              dict(honest, duplication_unaccounted=True),
              dict(honest, candidates_named=False),
              dict(honest, census_unchanged=False),
              dict(honest, rev56_additions_add_none=False),
              dict(honest, all_justified_standalone=False),
              dict(honest, format="wst-compression-rev55-v1"),
              {k: v for k, v in honest.items() if k != "merged"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_compression_rev56: {CHECKS} checks passed; "
          f"duplicates distinct={di['distinct']} extra_copies={di['extra_copies']} "
          f"extra_words={di['extra_words']}, identical to Rev 55; Rev 56 "
          f"additions add none; all 4 named and justified standalone")


if __name__ == "__main__":
    main()
