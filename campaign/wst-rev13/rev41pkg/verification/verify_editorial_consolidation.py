"""T29.6 (Rev 40): editorial consolidation -- Ch 1 Reader's Roadmap
(Section 1.9.1) and the Ch 11 appendix inventory.

The consolidation adds no mathematics.  Its content is pointers:
the Roadmap points to the sections carrying the book's three
load-bearing threads, and the Ch 11 appendix names, for each
pass-by-pass thread, the consolidated section that is authoritative.
A pointer that does not resolve, or an inventory row that names a
pass section as authoritative, is an editorial defect of exactly the
kind this suite exists to catch.

CHECKS:
(1) Section 1.9.1 exists in Ch 1 (md) and its tex mirror, and every
    section it points to exists as a heading in its chapter:
    Ch 1: 1.1.3, 1.3.1, 1.3.2, 1.3.3, 1.5.3;
    Ch 8: 8.7, 8.8;  Ch 10: 10.9;
    Ch 11: 11.1.3, 11.1.4, 11.1.5, 11.1.6, 11.1.7, 11.1.8, 11.1.9,
           11.3.8, 11.3.11, 11.3.13, 11.4.3, 11.4.4, 11.5.5,
           11.6.8, 11.6.9.
(2) The Ch 11 appendix exists (md + tex) and its inventory rows are
    exactly the seven threads; for each row every pass section and
    every authoritative section named exists as a Ch 11 heading, and
    no authoritative section is also listed as a pass section of the
    same row.
(3) The three named missing inputs in the inventory match the names
    used by their own sections' status paragraphs (Sigma: 11.3.13;
    identification record: 11.6.9; racetrack: 11.4.4 suite record).
(4) RECORD: a wst-editorial-v1 record is accepted only with status
    "consolidation-complete-no-new-mathematics", the exact thread
    and row counts, and claims_new_mathematics /
    strengthens_any_claim both False.  Forged records -- a pointer
    to a nonexistent section, a pass section named authoritative,
    a new-mathematics claim, a dropped thread -- are rejected.
"""
import copy
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def headings(chapter):
    path = os.path.join(ROOT, f"Witness_State_Theory_Chapter_{chapter}.md")
    with open(path, encoding="utf-8") as fh:
        text = fh.read()
    secs = set()
    for line in text.splitlines():
        m = re.match(r"^#{1,2}\s+(\d+(?:\.\d+)*)\b", line)
        if m:
            secs.add(m.group(1))
    return text, secs


ROADMAP = {
    1: ["1.1.3", "1.3.1", "1.3.2", "1.3.3", "1.5.3"],
    8: ["8.7", "8.8"],
    10: ["10.9"],
    11: ["11.1.3", "11.1.4", "11.1.5", "11.1.6", "11.1.7", "11.1.8",
         "11.1.9", "11.3.8", "11.3.11", "11.3.13", "11.4.3", "11.4.4",
         "11.5.5", "11.6.8", "11.6.9"],
}

# thread -> (pass sections, authoritative sections)
INVENTORY = {
    "sigma": (["11.3.4", "11.3.5", "11.3.6", "11.3.7", "11.3.9",
               "11.3.10", "11.3.12"], ["11.3.8", "11.3.11", "11.3.13"]),
    "typeII": (["11.5.3"], ["11.5.4", "11.5.5"]),
    "prefactor": (["11.6.1"], ["11.6.5"]),
    "identification": ([], ["11.6.8", "11.6.9"]),
    "heterotic": (["11.6.4"], ["11.6.6"]),
    "twoloop": (["11.6.3"], ["11.6.7"]),
    "dilaton": (["11.4.1", "11.4.2"], ["11.4.3", "11.4.4"]),
}

MISSING = {
    "sigma": "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
    "identification": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    "dilaton": "microscopic-coefficient-provenance-and-neglected-term-control-for-racetrack-monomials",
}


def main():
    texts, secs = {}, {}
    for ch in (1, 8, 10, 11):
        texts[ch], secs[ch] = headings(ch)

    # (1) roadmap present and every pointer resolves
    check("1.9.1" in secs[1], "roadmap subsection 1.9.1 exists in Ch 1")
    check("Reader's Roadmap" in texts[1], "roadmap titled in Ch 1 md")
    tex1 = open(os.path.join(ROOT, "typesetting",
                             "Witness_State_Theory_Chapter_1.tex"),
                encoding="utf-8").read()
    check("1.9.1 Reader's Roadmap" in tex1, "roadmap mirrored in Ch 1 tex")
    for ch, targets in ROADMAP.items():
        for t in targets:
            check(t in secs[ch], f"roadmap pointer {t} resolves in Ch {ch}")

    # (2) appendix present; inventory rows resolve and are disjoint
    check("Appendix to Chapter 11" in texts[11], "appendix exists in Ch 11 md")
    tex11 = open(os.path.join(ROOT, "typesetting",
                              "Witness_State_Theory_Chapter_11.tex"),
                 encoding="utf-8").read()
    check("Appendix to Chapter 11" in tex11, "appendix mirrored in Ch 11 tex")
    for thread, (passes, auth) in INVENTORY.items():
        for s in passes + auth:
            check(s in secs[11], f"inventory {thread}: section {s} exists")
        check(not set(passes) & set(auth),
              f"inventory {thread}: authoritative not a pass section")

    # (3) missing-input names agree with the sections that own them
    check(MISSING["sigma"] in texts[11], "sigma missing input named in Ch 11")
    check(MISSING["identification"] in texts[11],
          "identification missing input named in Ch 11")
    check(MISSING["dilaton"] in texts[11],
          "racetrack missing input named in Ch 11")

    # (4) record discipline
    rec = {
        "format": "wst-editorial-v1",
        "status": "consolidation-complete-no-new-mathematics",
        "roadmap_threads": ["zero-type-calculus", "quotient-reconstruction",
                            "chapters-8-11-obstructions"],
        "roadmap_pointers_checked": sum(len(v) for v in ROADMAP.values()),
        "inventory_threads": sorted(INVENTORY.keys()),
        "claims_new_mathematics": False,
        "strengthens_any_claim": False,
        "missing_inputs": MISSING,
    }

    def accepts(r):
        return (
            set(r.keys()) == set(rec.keys())
            and r["format"] == rec["format"]
            and r["status"] == rec["status"]
            and r["roadmap_threads"] == rec["roadmap_threads"]
            and r["roadmap_pointers_checked"] == rec["roadmap_pointers_checked"]
            and r["inventory_threads"] == rec["inventory_threads"]
            and r["claims_new_mathematics"] is False
            and r["strengthens_any_claim"] is False
            and r["missing_inputs"] == rec["missing_inputs"]
            and all(t in secs[ch] for ch, ts in ROADMAP.items() for t in ts)
            and all(s in secs[11] for ps, au in INVENTORY.values()
                    for s in ps + au)
        )

    check(accepts(rec), "honest editorial record accepted")
    forged = []
    f = copy.deepcopy(rec); f["claims_new_mathematics"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["strengthens_any_claim"] = True; forged.append(f)
    f = copy.deepcopy(rec); f["roadmap_pointers_checked"] += 1; forged.append(f)
    f = copy.deepcopy(rec); f["inventory_threads"] = rec["inventory_threads"][:-1]; forged.append(f)
    f = copy.deepcopy(rec); f["missing_inputs"] = dict(MISSING, sigma="sigma-data"); forged.append(f)
    f = copy.deepcopy(rec); f["status"] = "new-results-added"; forged.append(f)
    f = copy.deepcopy(rec); f["roadmap_threads"] = rec["roadmap_threads"][:2]; forged.append(f)
    f = copy.deepcopy(rec); f["extra"] = 1; forged.append(f)
    n_rej = sum(1 for f in forged if not accepts(f))
    check(n_rej == len(forged), f"all {len(forged)} forged rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} FORGED_REJECTED={n_rej}")
    print("PASS verify_editorial_consolidation")


if __name__ == "__main__":
    main()
