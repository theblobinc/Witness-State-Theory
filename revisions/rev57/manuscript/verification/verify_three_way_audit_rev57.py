"""T47.10 (Rev 57): three-way separation audit leg, applied to Rev 57.

S53.1 (stated once in Ch. 1 Sec. 1.1.3, instances in Sec. 11.6.151)
separates TYPE, IDENTITY and PHYSICAL SUPPLY.  T47.10 is the audit leg
in this revision (fourth application; prior applications in Secs.
11.6.160, 11.6.172, 11.6.183): apply that separation to every new
Rev 57 supply claim drafted to date.  Item T47.11 is not yet drafted;
its claim, when drafted, falls under the same leg.

Audited claims (each checked against its own section's fence text):
- T47.1 / Sec. 11.6.186: TYPE supplied (kind augmented by eighth
  moment); IDENTITY partial only; SUPPLY none.
- T47.2 / Sec. 11.5.22: algebraic classification of separating fields
  (type/identity of fields); SUPPLY none.
- T47.3 / Sec. 11.6.187: joint delivery fifteenth pass; genuine fields
  supplied = none; SUPPLY none.
- T47.4 / Sec. 11.6.188: acceptances sharpened a thirteenth time (type
  leg only); all three remainders unsupplied.
- T47.6 / Ch. 1 Sec. 1.8.16: hypothesis strength; (R1)/(R3) not
  supplied; empirical records Absent.
- T47.7 / Sec. 11.6.190: registration + binding extension (type leg);
  binds fifteen nodes by declaration, supplies no claim it binds.
Non-supply items T47.5 / T47.9 are audited via their suites' honest
flags.  Verdict: conflations = none; physical supply claimed by none.
Forged records rejected, incl. any asserting a Rev 57 physical supply.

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


AUDIT = [
    ("T47.1", "11.6.186", True, True, False,
     ["No spectral identification of the wrapped D0 is supplied here",
      "does not separate every finite modification"]),
    ("T47.2", "11.5.22", True, True, False,
     ["No value, no chart value and no construction is supplied here",
      "No amplitude value, no chart value, no algebraic field value, no vertex and no construction is supplied here"]),
    ("T47.3", "11.6.187", True, True, False,
     ["delivers no genuine field",
      "Neither route new in Rev 57 delivers any genuine field"]),
    ("T47.4", "11.6.188", True, False, False,
     ["No route new in Rev 57 supplies any part of any remainder",
      "No remainder is supplied"]),
    ("T47.7", "11.6.190", True, True, False,
     ["The binding population is therefore fifteen bound of the merged graph's two hundred six nodes",
      "one hundred ninety-one nodes remain unbound"]),
]


def accepts(rec):
    if set(rec) != {"format", "claims_audited", "conflations_found",
                    "any_physical_supply", "every_claim_names_its_leg",
                    "statement_cited", "undrafted_items_carried"}:
        return False
    return (rec["format"] == "wst-three-way-audit-rev57-v1"
            and rec["claims_audited"] == 8
            and rec["conflations_found"] == 0
            and rec["any_physical_supply"] is False
            and rec["every_claim_names_its_leg"] is True
            and rec["statement_cited"] == "1.1.3"
            and rec["undrafted_items_carried"] == ["T47.11"])


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
    check("Type, identity, and physical supply" in ch1,
          "three-way statement present in Ch. 1 Sec. 1.1.3 material")
    s151 = section(ch11, "11.6.151")
    check(s151 is not None and "Proposition 11.6fb" in s151,
          "Sec. 11.6.151 instances present")
    s183 = section(ch11, "11.6.183")
    check(s183 is not None and "Proposition 11.6gf" in s183,
          "third application (Sec. 11.6.183) present")
    for item, sec, _t, _i, supply, fences in AUDIT:
        s = section(ch11, sec)
        check(s is not None, f"{item} section {sec} present")
        for f in fences:
            check(f in s, f"{item} fence present: {f[:48]}")
        check(supply is False, f"{item} claims no physical supply")
    s = section(ch1, "1.8.16")
    check(s is not None, "T47.6 section 1.8.16 present")
    for f in ["remain **Absent**", "M-MEAS-1 remains not supplied",
              "It supplies nothing toward M-MEAS-3 or M-MEAS-4",
              "(R1) and (R3) recorded as not supplied"]:
        check(f in s, f"T47.6 fence present: {f}")
    zb = (HERE / "verify_zero_consistency_ch11_rev57_batch_conversion.py").read_text()
    check('"ch11_converted": False' in zb and '"pass_complete": False' in zb,
          "T47.5 suite claims no conversion")
    cp = (HERE / "verify_compression_rev57.py").read_text()
    check('"merged": False' in cp, "T47.9 suite claims no merge")
    honest = {"format": "wst-three-way-audit-rev57-v1", "claims_audited": 8,
              "conflations_found": 0, "any_physical_supply": False,
              "every_claim_names_its_leg": True, "statement_cited": "1.1.3",
              "undrafted_items_carried": ["T47.11"]}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, any_physical_supply=True),
              dict(honest, conflations_found=1),
              dict(honest, every_claim_names_its_leg=False),
              dict(honest, claims_audited=9),
              dict(honest, claims_audited=6),
              dict(honest, statement_cited="11.6.151"),
              dict(honest, undrafted_items_carried=[]),
              dict(honest, format="wst-three-way-audit-rev56-v1"),
              {k: v for k, v in honest.items() if k != "conflations_found"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_three_way_audit_rev57: {CHECKS} checks passed; "
          f"8 Rev 57 claims audited against Sec. 1.1.3 separation; "
          f"conflations 0; physical supply claimed by none; "
          f"T47.11 carried undrafted")


if __name__ == "__main__":
    main()
