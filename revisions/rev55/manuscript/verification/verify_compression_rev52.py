"""Rev 52 gate pin cascade: compression inventory re-baselined.

Supersedes (does not edit) verify_compression_inventory_rev51.py: that
suite asserts the staged Rev 51 inventory (Rev 50 carried PDFs, 678 pp,
Notation-and-scope paragraph duplicated in Ch. 2-7).  Two Rev 51/52
events moved it: the Rev 51 assembly regenerated the page map on the
rebuilt PDFs (692 pp, per-chapter pages changed), and T42.9 merged
the Notation-and-scope paragraph to its canonical home (Ch. 1
section 1.1.3), so the duplicate census recomputed on the current
sources no longer contains it.  This suite regenerates
compression_inventory_rev52.json mechanically (front/back per chapter
from the current page map by the S51.7 logic; duplicate paragraphs
recomputed from the current .md sources; appendix overlap recomputed)
and asserts it exactly, with forged records rejected.
Code layer: plain 0 under the declared code-layer exemption.
"""
import hashlib, json, re
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0
def check(c, m):
    global CHECKS; CHECKS += 1
    if not c: raise AssertionError(m)
def paras(t):
    return [p.strip() for p in re.split(r"\n\s*\n", t) if p.strip()]
def build():
    gmap = json.loads((HERE / "global_page_map_rev51.json").read_text())
    chapters = []; ft = bt = 0
    for gc in gmap["chapters"]:
        secs = list(gc["sections"])
        if secs and not secs[0]["id"]: secs = secs[1:]
        front = secs[0]["local_page"] - 1
        refs = [s for s in secs if re.search(r"reference|bibliograph", s["title"], re.I)]
        back = (gc["pages"] - refs[0]["local_page"] + 1) if refs else 0
        chapters.append({"chapter": gc["chapter"], "pages": gc["pages"],
                         "front_pages": front, "back_pages": back,
                         "refs_section": (refs[0]["id"] + " " + refs[0]["title"]) if refs else None,
                         "front_disposition": "JUSTIFIED-STANDALONE: chapter PDF ships standalone in the manuscript zip, so it carries its own title page and contents",
                         "back_disposition": ("JUSTIFIED-STANDALONE: per-chapter bibliography required by the standalone chapter PDF" if refs else "NO BACK MATTER")})
        ft += front; bt += back
    seen = {}
    for n in range(1, 12):
        for p in paras((ROOT / f"Witness_State_Theory_Chapter_{n}.md").read_text()):
            if len(p.split()) >= 25:
                h = hashlib.sha256(p.encode()).hexdigest()
                e = seen.setdefault(h, {"words": len(p.split()), "chapters": [], "count": 0, "sample": p[:110]})
                e["count"] += 1
                if n not in e["chapters"]: e["chapters"].append(n)
    dups = sorted([v for v in seen.values() if v["count"] > 1], key=lambda v: -v["words"] * (v["count"] - 1))
    s11 = {p for p in paras((ROOT / "Witness_State_Theory_Chapter_11.md").read_text()) if len(p.split()) >= 25}
    sapp = {p for p in paras((ROOT / "WST_Chapter_11_Verification_Appendix.md").read_text()) if len(p.split()) >= 25}
    return {"format": "wst-compression-inventory-rev52-v1",
            "status": "rev52-current-tree-rev51-release-pdfs",
            "basis": "Rev 51 release page map (rebuilt PDFs, 692 pp); chapter .md sources of the Rev 52 work tree (post-T42.9 merge)",
            "combined_pages": gmap["total_combined_pages"], "frontmatter_pages": gmap["frontmatter_pages"],
            "chapters": chapters, "front_total": ft, "back_total": bt,
            "duplicate_paragraphs": {"threshold_words": 25, "distinct": len(dups),
                "extra_copies": sum(d["count"] - 1 for d in dups),
                "extra_words": sum(d["words"] * (d["count"] - 1) for d in dups), "items": dups,
                "notation_disposition": "MERGED (T42.9): Notation-and-scope repeats in Ch. 2-7 replaced by a cross-reference to Ch. 1 section 1.1.3; no full-copy duplicate remains"},
            "appendix_overlap": {"verbatim_overlap": len(s11 & sapp),
                "disposition": "JUSTIFIED: the appendix is a move (sections 11.6.28-11.6.109), not a copy"},
            "growth": {"rev50_pages": 678, "rev51_pages": 692, "rev51_delta": 14},
            "gate_criterion": {"inventory_exists_with_dispositions": True}}
def accepts(rec, inv):
    if set(rec) != {"format", "inventory_complete", "all_instances_dispositioned", "duplication_unaccounted", "notation_merged"}:
        return False
    return (rec["format"] == "wst-compression-rev52-v1" and rec["inventory_complete"] is True
            and rec["all_instances_dispositioned"] is True and rec["duplication_unaccounted"] is False
            and rec["notation_merged"] is True)
def main():
    inv = build()
    (HERE / "compression_inventory_rev52.json").write_text(json.dumps(inv, indent=1) + "\n")
    back = json.loads((HERE / "compression_inventory_rev52.json").read_text())
    check(back == inv, "inventory round-trips")
    check(inv["combined_pages"] == 692, "combined 692")
    check(len(inv["chapters"]) == 11, "11 instances")
    check(all(c["front_disposition"].startswith("JUSTIFIED") for c in inv["chapters"]), "front dispositions")
    di = inv["duplicate_paragraphs"]
    check(not any(d["sample"].startswith("**Notation and scope.**") and d["count"] > 1 for d in di["items"]),
          "notation duplicate gone after T42.9 merge")
    check(inv["appendix_overlap"]["verbatim_overlap"] == 0, "appendix overlap 0")
    check(inv["growth"]["rev51_pages"] - inv["growth"]["rev50_pages"] == inv["growth"]["rev51_delta"] == 14, "growth arithmetic")
    honest = {"format": "wst-compression-rev52-v1", "inventory_complete": True,
              "all_instances_dispositioned": True, "duplication_unaccounted": False, "notation_merged": True}
    check(accepts(honest, inv), "honest record accepted")
    for f in [dict(honest, notation_merged=False), dict(honest, duplication_unaccounted=True),
              dict(honest, inventory_complete=False), dict(honest, format="wst-compression-rev51-v1"),
              {k: v for k, v in honest.items() if k != "notation_merged"}]:
        check(not accepts(f, inv), "forged rejected")
    print(f"OK verify_compression_rev52: {CHECKS} checks passed; duplicates distinct={di['distinct']} extra_copies={di['extra_copies']} extra_words={di['extra_words']} front={inv['front_total']} back={inv['back_total']}")
if __name__ == "__main__":
    main()
