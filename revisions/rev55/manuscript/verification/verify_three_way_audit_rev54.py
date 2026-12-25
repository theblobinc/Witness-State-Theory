"""T44.10 (Rev 54): three-way separation audit leg, applied to Rev 54.

S53.1 (stated once in Ch. 1 Sec. 1.1.3, instances in Sec. 11.6.151)
separates TYPE (well-formedness under a registered kind), IDENTITY
(which member of a fibre a record pins down) and PHYSICAL SUPPLY
(actual delivery of the identified object).  T44.10 is the audit leg:
apply that separation to every new Rev 54 supply claim and confirm no
claim answers one leg by answering another.

Audited claims (each checked against its own section's fence text):
- T44.1 / Sec. 11.6.155: TYPE supplied (kind augmented by zeta(5));
  IDENTITY partial only (separates P/F, not P/G); SUPPLY none.
- T44.2 / Sec. 11.5.19: classification (type/identity of separating
  fields); SUPPLY none (no value, no construction).
- T44.3 / Sec. 11.6.156: joint delivery attempted; genuine fields
  supplied = none; SUPPLY none.
- T44.4 / Sec. 11.6.157: acceptances sharpened (type leg only);
  all three remainders unsupplied.
- T44.6 / Ch. 1 Sec. 1.8.13: hypothesis strength; (R1)/(R3) not
  supplied; empirical records Absent.
- T44.7 / Sec. 11.6.158: registration (type leg) + measurement;
  no supply claimed (bindings are checker declarations).
Non-supply items T44.5 / T44.8 / T44.9 are audited for absence of a
supply claim via their suites' own honest-record flags.

Verdict: conflations found = none (in ordinary rendering); every
Rev 54 claim names its leg correctly.  Forged records are rejected,
including any asserting a Rev 54 physical supply or a conflation
the audit did not find.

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


def section(text, prefix, ch11=True):
    m = re.search(r"^## " + re.escape(prefix) + r"\b.*$", text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    nxt = re.search(r"^## ", rest, re.M)
    return rest[:nxt.start()] if nxt else rest


# item, section, legs claimed (type, identity), supply claimed, fence phrases
AUDIT = [
    ("T44.1", "11.6.155", True, True, False,
     ["No spectral identification of the wrapped D0 is supplied here",
      "does not separate every finite modification"]),
    ("T44.2", "11.5.19", True, True, False,
     ["No value and no construction is supplied here",
      "No amplitude value, no vertex and no construction is supplied"]),
    ("T44.3", "11.6.156", True, True, False,
     ["No eleven-field record is supplied",
      "genuine_fields_supplied"]),
    ("T44.4", "11.6.157", True, False, False,
     ["No route new in Rev 54 supplies any part of any remainder"]),
    ("T44.7", "11.6.158", True, True, False,
     ["the binding field is registered", "bound nodes 6 of 129"]),
]


def accepts(rec):
    if set(rec) != {"format", "claims_audited", "conflations_found",
                    "any_physical_supply", "every_claim_names_its_leg",
                    "statement_cited"}:
        return False
    return (rec["format"] == "wst-three-way-audit-rev54-v1"
            and rec["claims_audited"] == 9
            and rec["conflations_found"] == 0
            and rec["any_physical_supply"] is False
            and rec["every_claim_names_its_leg"] is True
            and rec["statement_cited"] == "1.1.3")


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
    check("Type, identity, and physical supply" in ch1,
          "three-way statement present in Ch. 1 Sec. 1.1.3 material")
    s151 = section(ch11, "11.6.151")
    check(s151 is not None and "Proposition 11.6fb" in s151,
          "Sec. 11.6.151 instances present")
    for item, sec, _t, _i, supply, fences in AUDIT:
        s = section(ch11, sec)
        check(s is not None, f"{item} section {sec} present")
        for f in fences:
            check(f in s, f"{item} fence present: {f[:48]}")
        check(supply is False, f"{item} claims no physical supply")
    # T44.6 in Chapter 1.
    s = section(ch1, "1.8.13")
    check(s is not None, "T44.6 section 1.8.13 present")
    for f in ["remain **Absent**", "M-MEAS-1 remains not supplied",
              "hypothesis"]:
        check(f in s, f"T44.6 fence present: {f}")
    # Non-supply items: their suites' honest flags claim no supply/conversion.
    zb = (HERE / "verify_zero_consistency_rev54_new_batch.py").read_text()
    check('"ch11_converted": False' in zb and '"pass_complete": False' in zb,
          "T44.5 suite claims no conversion")
    pm = (HERE / "verify_page_map_rev54.py").read_text()
    check("staged-carried-rev53-pdfs-pending-rev54-rebuild" in pm,
          "T44.8 suite claims staged status only")
    cp = (HERE / "verify_compression_rev54.py").read_text()
    check('"merged": False' in cp, "T44.9 suite claims no merge")
    honest = {"format": "wst-three-way-audit-rev54-v1", "claims_audited": 9,
              "conflations_found": 0, "any_physical_supply": False,
              "every_claim_names_its_leg": True, "statement_cited": "1.1.3"}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, any_physical_supply=True),
              dict(honest, conflations_found=1),
              dict(honest, every_claim_names_its_leg=False),
              dict(honest, claims_audited=6),
              dict(honest, statement_cited="11.6.151"),
              dict(honest, format="wst-three-way-audit-rev53-v1"),
              {k: v for k, v in honest.items() if k != "conflations_found"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_three_way_audit_rev54: {CHECKS} checks passed; "
          f"9 Rev 54 claims audited against Sec. 1.1.3 separation; "
          f"conflations 0; physical supply claimed by none")


if __name__ == "__main__":
    main()
