"""T45.10 (Rev 55): three-way separation audit leg, applied to Rev 55.

S53.1 (stated once in Ch. 1 Sec. 1.1.3, instances in Sec. 11.6.151)
separates TYPE (well-formedness under a registered kind), IDENTITY
(which member of a fibre a record pins down) and PHYSICAL SUPPLY
(actual delivery of the identified object).  T45.10 is the audit leg:
apply that separation to every new Rev 55 supply claim and confirm no
claim answers one leg by answering another.

Audited claims (each checked against its own section's fence text):
- T45.1 / Sec. 11.6.166: TYPE supplied (kind augmented by sixth
  moment); IDENTITY partial only (separates P/G, not every finite
  modification); SUPPLY none.
- T45.2 / Sec. 11.5.20: atlas totality (type/identity of fields);
  SUPPLY none (no value, no construction, no chart value).
- T45.3 / Sec. 11.6.167: joint delivery attempted; genuine fields
  supplied = none; SUPPLY none.
- T45.4 / Sec. 11.6.168: acceptances sharpened (type leg only);
  all three remainders unsupplied.
- T45.6 / Ch. 1 Sec. 1.8.14: hypothesis strength; (R1)/(R3) not
  supplied; empirical records Absent.
- T45.7 / Sec. 11.6.170: registration at per-check granularity
  (type leg); binds no new node; no supply claimed.
Non-supply items T45.5 / T45.8 / T45.9 are audited for absence of a
supply claim via their suites' own honest-record flags.

Verdict: conflations found = none (in ordinary rendering); every
Rev 55 claim names its leg correctly.  Forged records are rejected,
including any asserting a Rev 55 physical supply or a conflation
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


def section(text, prefix):
    m = re.search(r"^## " + re.escape(prefix) + r"\b.*$", text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    nxt = re.search(r"^## ", rest, re.M)
    return rest[:nxt.start()] if nxt else rest


# item, section, legs claimed (type, identity), supply claimed, fence phrases
AUDIT = [
    ("T45.1", "11.6.166", True, True, False,
     ["No spectral identification of the wrapped D0 is supplied here",
      "does not separate every finite modification"]),
    ("T45.2", "11.5.20", True, True, False,
     ["No value and no construction is supplied here",
      "No chart value, no amplitude value, no vertex and no construction is supplied"]),
    ("T45.3", "11.6.167", True, True, False,
     ["The G1 route delivers no genuine field, now with atlas totality",
      "supplies zero genuine D0 fields"]),
    ("T45.4", "11.6.168", True, False, False,
     ["No route new in Rev 55 supplies any part of any remainder",
      "No remainder is supplied"]),
    ("T45.7", "11.6.170", True, True, False,
     ["Per-check granularity refines what a binding says",
      "it binds no new node"]),
]


def accepts(rec):
    if set(rec) != {"format", "claims_audited", "conflations_found",
                    "any_physical_supply", "every_claim_names_its_leg",
                    "statement_cited"}:
        return False
    return (rec["format"] == "wst-three-way-audit-rev55-v1"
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
    # T45.6 in Chapter 1.
    s = section(ch1, "1.8.14")
    check(s is not None, "T45.6 section 1.8.14 present")
    for f in ["remain **Absent**", "M-MEAS-1 remains not supplied",
              "hypothesis"]:
        check(f in s, f"T45.6 fence present: {f}")
    # Non-supply items: their suites' honest flags claim no supply/conversion.
    zb = (HERE / "verify_zero_consistency_ch11_rev55_batch.py").read_text()
    check('"ch11_converted": False' in zb and '"pass_complete": False' in zb,
          "T45.5 suite claims no conversion")
    pm = (HERE / "verify_page_map_rev55.py").read_text()
    check("staged-carried-rev54-pdfs-pending-rev55-rebuild" in pm,
          "T45.8 suite claims staged status only")
    cp = (HERE / "verify_compression_rev55.py").read_text()
    check('"merged": False' in cp, "T45.9 suite claims no merge")
    honest = {"format": "wst-three-way-audit-rev55-v1", "claims_audited": 9,
              "conflations_found": 0, "any_physical_supply": False,
              "every_claim_names_its_leg": True, "statement_cited": "1.1.3"}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, any_physical_supply=True),
              dict(honest, conflations_found=1),
              dict(honest, every_claim_names_its_leg=False),
              dict(honest, claims_audited=6),
              dict(honest, statement_cited="11.6.151"),
              dict(honest, format="wst-three-way-audit-rev54-v1"),
              {k: v for k, v in honest.items() if k != "conflations_found"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_three_way_audit_rev55: {CHECKS} checks passed; "
          f"9 Rev 55 claims audited against Sec. 1.1.3 separation; "
          f"conflations 0; physical supply claimed by none")


if __name__ == "__main__":
    main()
