#!/usr/bin/env python3
"""T44.12 (Rev 54): census fibre field completed (Sec. 11.6.162, Prop. 11.6fm).

Audit: fibre computations in Ch. 11 occur exactly in Secs. 11.6.152
(consistency 4, joint largest 2), 11.6.155 (P/G fibre exhibited, size
not computed), 11.6.156 (D0 fibre 8) and 11.6.161 (2, 4, 8), plus the
eight registered D0 passes at 8.  Registration: 10 new nodes
(11.5p, 11.6fc, 11.6fd, 11.6ff-11.6fl); census 139 nodes, 11 with a
computed fibre size; multi-fibre rule: fibre_size = largest computed,
fibre_basis names all; remainder 35 two-letter ids unregistered.

Code layer: plain 0 under the declared code-layer exemption.
"""
import copy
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


NEW = {"Proposition 11.5p": None, "Proposition 11.6fc": 4,
       "Proposition 11.6fd": None, "Proposition 11.6ff": None,
       "Proposition 11.6fg": 8, "Proposition 11.6fh": None,
       "Proposition 11.6fi": None, "Proposition 11.6fj": None,
       "Proposition 11.6fk": None, "Proposition 11.6fl": 8}
D0 = ["11.6ef", "11.6ec", "11.6ei", "11.6el", "11.6eo", "11.6er",
      "11.6et", "11.6ex"]


def main():
    census = json.loads((HERE / "claim_census_rev54_v2.json").read_text())
    nodes = {n["key"]: n for n in census["nodes"]}
    text = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()

    check(census["counts"]["total_nodes"] == 139, "census at 139 nodes")
    check(len(census["nodes"]) == 139, "node list at 139")
    check(census["counts"]["status_FINITE-CHECKED"] == 61,
          "FINTE-CHECKED count superseded to 61")
    for key, fs in NEW.items():
        check(key in nodes, f"new node registered: {key}")
        n = nodes[key]
        check(n["fibre_size"] == fs, f"{key} fibre_size == {fs}")
        check(bool(n.get("fibre_basis")), f"{key} carries a fibre_basis")
        check(n["status"] == "FINITE-CHECKED", f"{key} FINITE-CHECKED")
    withf = {k: n["fibre_size"] for k, n in nodes.items()
             if n["fibre_size"] is not None}
    check(len(withf) == 11, "eleven nodes with computed fibre size")
    for pid in D0:
        check(withf.get("Proposition " + pid) == 8, f"D0 pass {pid} at 8")
    check(all(n["fibre_size"] is None or isinstance(n["fibre_size"], int)
              for n in nodes.values()), "fibre_size integer or null everywhere")
    check(all("fibre_basis" in n for n in nodes.values()),
          "every node carries fibre_basis")
    check(census["fibre_counts"]["nodes_with_computed_fibre_size"] == 11,
          "fibre_counts superseded to 11")
    rem = census["registration_remainder"]
    check(rem["unregistered_two_letter_proposition_ids_ch11"] == 35,
          "registration remainder at 35")
    # text audit: the fibre-computing sections exist and state their sizes
    for sec, phrases in [("11.6.152", ["consistency fibre has size four",
                                       "largest fibre has size two"]),
                         ("11.6.156", ["candidate set stays at eight"]),
                         ("11.6.161", ["consistency fibre of size four",
                                       "fibre over the finite-zeta pipeline records has size eight"])]:
        i = text.find("\n## " + sec + " ")
        check(i >= 0, f"section {sec} present")
        seg = text[i:i + 9000]
        for ph in phrases:
            check(ph in seg, f"{sec} states: {ph}")
    check("## 11.6.162 " in text, "Sec. 11.6.162 present")
    check("Proposition 11.6fm" in text, "Prop. 11.6fm present")

    honest = {"format": "wst-census-fibre-rev54-v1", "total_nodes": 139,
              "computed_fibre_nodes": 11, "new_nodes": sorted(NEW),
              "registration_remainder": 35, "registration_universal": False}
    sc = {"total_nodes": len(census["nodes"]),
          "computed_fibre_nodes": len(withf),
          "new_nodes": sorted(NEW),
          "registration_remainder":
              rem["unregistered_two_letter_proposition_ids_ch11"],
          "registration_universal": False}
    check(sc == {k: honest[k] for k in sc}, "honest record matches census")

    def accepts(rec):
        if set(rec) != set(honest):
            return False
        return all(rec[k] == sc[k] for k in sc)

    check(accepts(honest), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["computed_fibre_nodes"] = 12; forged.append(r)
    r = copy.deepcopy(honest); r["total_nodes"] = 129; forged.append(r)
    r = copy.deepcopy(honest); r["registration_universal"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["registration_remainder"] = 0; forged.append(r)
    r = copy.deepcopy(honest); r["new_nodes"] = sorted(NEW)[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["new_nodes"]; forged.append(r)
    r = copy.deepcopy(honest)
    r["new_nodes"] = sorted(NEW) + ["Proposition 11.6fm"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    print(f"OK verify_census_fibre_rev54: {CHECKS} checks passed; "
          f"census 139 nodes, 11 computed-fibre nodes, remainder 35")
    (HERE / "verify_census_fibre_rev54.log").write_text(
        f"OK {CHECKS} checks\n")
    (HERE / "verify_census_fibre_rev54.exit").write_text("0\n")


if __name__ == "__main__":
    main()
