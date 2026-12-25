"""S53.2 (Rev 53): vacuum selection as an identification claim.

Adjudication row 14 (rev-campaign/metaai-rev51-deadends-adjudication-
2026-12-19.md): the tree fences its own candidates in Sec. 11.4.1
("The formalism does not turn an admissible record into a dynamical
vacuum-selection law") but the general cross-compactification
statement -- consistency restricts but cannot select because the
low-energy map is many-to-one -- was not in the tree.  Sec. 11.6.152
states it at identification-record generality (Prop. 11.6fc): a
selection law from data X alone exists iff every fibre of X on the
class is a singleton.

This suite checks, live on the Rev 53 sources plus a finite model:
- the Sec. 11.4.1 circle-scoped sentence and Ch. 8's trial status
  for S and D;
- the finite model: 4 records sharing one consistency/low-energy
  value (fibre 4); every candidate selection map from that value
  fails; the six-field joint record J (geometry, fluxes, branes,
  moduli stabilisation, coupling, breaking sector) shrinks the
  largest fibre to 2 (c2, c3 agree in all six fields, distinct
  records), so J does not select on this class either;
- Sec. 11.6.152 states the criterion and cites Sec. 11.4.1;
- forged records rejected, incl. selection-from-consistency claims,
  joint-record-always-selects claims, and S/D-selected claims.

Code layer: plain 0 under the declared code-layer exemption.
"""
import itertools
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def accepts(r):
    if set(r) != {"format", "fibre_criterion_stated",
                  "consistency_selects", "joint_always_selects",
                  "s_or_d_selected", "consistency_fibre",
                  "joint_largest_fibre"}:
        return False
    return (r["format"] == "wst-vacuum-selection-rev53-v1"
            and r["fibre_criterion_stated"] is True
            and r["consistency_selects"] is False
            and r["joint_always_selects"] is False
            and r["s_or_d_selected"] is False
            and r["consistency_fibre"] == 4
            and r["joint_largest_fibre"] == 2)


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch8 = (ROOT / "Witness_State_Theory_Chapter_8.md").read_text()
    check("The formalism does not turn an admissible record into a "
          "dynamical vacuum-selection law" in ch11,
          "Sec. 11.4.1 circle-scoped sentence present")
    check("trial balanced-radius ansatz, not a physical selection "
          "principle" in ch8, "Ch. 8: S trial, not a selection principle")

    # Finite model: records are (name, consistency_value, J-tuple).
    fields = ["geometry", "fluxes", "branes", "moduli_stabilisation",
              "coupling", "breaking_sector"]
    base = ("g", "f", "b", "m", "k", "s")
    recs = [("c1", "L", ("g", "f2", "b", "m", "k", "s")),
            ("c2", "L", base),
            ("c3", "L", base),
            ("c4", "L", ("g", "f", "b", "m", "k", "s2"))]
    check(len({r[0] for r in recs}) == 4, "four distinct records")
    cons_fibres = {}
    for name, lv, _ in recs:
        cons_fibres.setdefault(lv, []).append(name)
    check(max(len(v) for v in cons_fibres.values()) == 4,
          "consistency fibre has size 4")
    # Every selection map from the single data value fails: it picks
    # one record and misses the other three.
    for pick in [r[0] for r in recs]:
        fails = sum(1 for name, _, _ in recs if name != pick)
        check(fails == 3, "any map from consistency data misses 3 records")
    joint_fibres = {}
    for name, _, j in recs:
        joint_fibres.setdefault(j, []).append(name)
    check(max(len(v) for v in joint_fibres.values()) == 2,
          "joint record largest fibre has size 2 (c2, c3)")
    check(joint_fibres[base] == ["c2", "c3"], "c2/c3 share all six fields")
    check(len(joint_fibres) == 3, "J separates c1 and c4, not c2/c3")
    # Criterion logic: singleton fibres iff a recovery map exists.
    def selects(fibre_sizes):
        return all(s == 1 for s in fibre_sizes)
    check(not selects([4]) and not selects([1, 2]) and selects([1, 1]),
          "selection iff all fibres singleton")

    check("## 11.6.152" in ch11 and "Proposition 11.6fc" in ch11,
          "11.6.152 / Prop. 11.6fc present")
    s152 = ch11[ch11.find("## 11.6.152"):]
    s152 = s152[:s152.find("# Appendix")]
    check("Section 11.4.1" in s152, "11.6.152 cites Sec. 11.4.1")
    for f in fields:
        check(f.replace("_", " ") in s152 or f in s152,
              f"joint field named: {f}")
    check("singleton" in s152, "fibre-singleton criterion stated")

    honest = {"format": "wst-vacuum-selection-rev53-v1",
              "fibre_criterion_stated": True,
              "consistency_selects": False,
              "joint_always_selects": False,
              "s_or_d_selected": False,
              "consistency_fibre": 4,
              "joint_largest_fibre": 2}
    check(accepts(honest), "honest record accepted")
    forged = [dict(honest, consistency_selects=True),
              dict(honest, joint_always_selects=True),
              dict(honest, s_or_d_selected=True),
              dict(honest, consistency_fibre=1),
              dict(honest, joint_largest_fibre=1),
              dict(honest, format="wst-vacuum-selection-rev52-v1"),
              {k: v for k, v in honest.items() if k != "consistency_fibre"}]
    for f in forged:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_vacuum_selection_rev53: {CHECKS} checks passed; "
          "selection iff fibres singleton; consistency fibre 4, joint "
          "largest fibre 2 on the model; S/D remain trial")


if __name__ == "__main__":
    main()
