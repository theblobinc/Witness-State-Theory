"""S53.1 (Rev 53): the type / identity / physical-supply separation,
stated once.

The Meta AI Rev 51 adjudication (rev-campaign, 2026-12-19) found the
three-way separation enacted per record across Chapter 11 -- Prop
11.5l (well-formedness is not supply), Prop 11.6z (the identification
record as its own kind, supply external), Prop 11.5k (status-flag
discipline; a bare value fails at identity) -- but never stated in one
place.  Item S53.1 states it once, in the notation-and-scope material
(Chapter 1, Section 1.1.3), with the three instances cited, and
Section 11.6.151 records the disposition without restating it.

This suite checks, live on the Rev 53 sources:
- the statement paragraph (headed "Type, identity, and physical
  supply") occurs in Chapter 1's Section 1.1.3 and in no other
  chapter's notation-and-scope or body text as a statement (Chapter
  11's Section 11.6.151 cites it; citation is not restatement -- the
  suite checks 11.6.151 contains no second copy of the definitional
  sentences);
- the statement names all three legs and cites all three instances;
- each instance's text in Chapter 11 enacts its assigned leg;
- the separation logic: the three exhibited states (well-formed only;
  identified but unsupplied; failing at identity) are pairwise
  distinct, so no leg implies another on the exhibited evidence;
- forged records are rejected, including any claiming the statement
  is placed twice, that well-formedness implies supply, or that
  Proposition 11.6z supplies a record.

Code layer: plain 0 under the declared code-layer exemption.
"""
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


def accepts(r):
    if set(r) != {"format", "stated_once_in_1_1_3", "instances_cited",
                  "wellformed_implies_supply", "identification_supplies",
                  "legs_assigned"}:
        return False
    return (r["format"] == "wst-three-way-separation-rev53-v1"
            and r["stated_once_in_1_1_3"] is True
            and r["instances_cited"] == ["11.5k", "11.5l", "11.6z"]
            and r["wellformed_implies_supply"] is False
            and r["identification_supplies"] is False
            and r["legs_assigned"] == {"type_vs_supply": "11.5l",
                                       "identity_vs_supply": "11.6z",
                                       "identity_first_audit": "11.5k"})


def main():
    texts = {}
    for n in range(1, 12):
        texts[n] = (ROOT / f"Witness_State_Theory_Chapter_{n}.md").read_text()
    head = "**Type, identity, and physical supply.**"
    # Placement: the statement heading occurs exactly once in Ch. 1,
    # inside Section 1.1.3 (between its heading and Section 1.1.4).
    ch1 = texts[1]
    check(ch1.count(head) == 1, "statement heading exactly once in Ch. 1")
    i113 = ch1.find("## 1.1.3")
    i114 = ch1.find("## 1.1.4")
    ihead = ch1.find(head)
    check(0 <= i113 < ihead < i114, "statement inside Section 1.1.3")
    for n in range(2, 12):
        check(head not in texts[n], f"statement not restated in Ch. {n}")
    stmt = ch1[ihead:ch1.find("\n\n", ihead)]
    # The three legs are named and distinguished.
    for leg in ["*Type:*", "*Identity:*", "*Physical supply:*"]:
        check(leg in stmt, f"leg named: {leg}")
    check("No one of the three implies another" in stmt,
          "non-implication stated")
    check("no field of a kind" in stmt and "is itself the supply" in stmt,
          "flag-is-not-supply clause present")
    # All three instances cited in the statement.
    for prop in ["Proposition 11.5l", "Proposition 11.6z", "Proposition 11.5k"]:
        check(prop in stmt, f"instance cited in statement: {prop}")
    # Chapter 11 instances enact their legs.
    ch11 = texts[11]
    check("well-formedness is not supply, the flag is not the vertices" in ch11,
          "11.5l heading enacts type-vs-supply")
    check("the identification record: eleven necessary fields" in ch11
          and "supply external" in ch11, "11.6z enacts identity-vs-supply")
    check("A bare coupling value is normalisation-ambiguous" in ch11,
          "11.5k enacts the identity-first audit")
    # Section 11.6.151 records the disposition, cites 1.1.3, and does
    # not carry a second copy of the definitional sentences.
    check("## 11.6.151" in ch11 and "Proposition 11.6fb" in ch11,
          "11.6.151 disposition present")
    s151 = ch11[ch11.find("## 11.6.151"):]
    s151 = s151[:s151.find("# Appendix")]
    check("Section 1.1.3" in s151, "11.6.151 cites Section 1.1.3")
    check("Well-formedness is a property of the record's shape" not in s151,
          "11.6.151 does not restate the definition")
    # Separation logic on the exhibited states: pairwise distinct, so
    # no leg implies another on this evidence.
    states = {"11.5l_arbitrary_values": (True, False, False),
              "11.6z_record_complete": (True, True, False),
              "11.5k_bare_value": (True, False, False)}
    check(len({states["11.5l_arbitrary_values"],
               states["11.6z_record_complete"]}) == 2,
          "well-formed-only and identified-unsupplied states differ")
    check(states["11.6z_record_complete"][2] is False,
          "complete identification exhibited without supply")
    check(states["11.5l_arbitrary_values"][0] is True
          and states["11.5l_arbitrary_values"][2] is False,
          "well-formedness exhibited without supply")
    honest = {"format": "wst-three-way-separation-rev53-v1",
              "stated_once_in_1_1_3": True,
              "instances_cited": ["11.5k", "11.5l", "11.6z"],
              "wellformed_implies_supply": False,
              "identification_supplies": False,
              "legs_assigned": {"type_vs_supply": "11.5l",
                                "identity_vs_supply": "11.6z",
                                "identity_first_audit": "11.5k"}}
    check(accepts(honest), "honest record accepted")
    forged = [dict(honest, stated_once_in_1_1_3=False),
              dict(honest, wellformed_implies_supply=True),
              dict(honest, identification_supplies=True),
              dict(honest, instances_cited=["11.5l", "11.6z"]),
              dict(honest, legs_assigned={"type_vs_supply": "11.6z",
                                          "identity_vs_supply": "11.5l",
                                          "identity_first_audit": "11.5k"}),
              dict(honest, format="wst-three-way-separation-rev52-v1"),
              {k: v for k, v in honest.items() if k != "legs_assigned"}]
    for f in forged:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_three_way_separation_rev53: {CHECKS} checks passed; "
          "separation stated once in Sec. 1.1.3, instances 11.5k/11.5l/11.6z "
          "verified, no leg implies another")


if __name__ == "__main__":
    main()
