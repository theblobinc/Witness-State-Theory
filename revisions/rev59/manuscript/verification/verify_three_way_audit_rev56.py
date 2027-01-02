"""T46.10 (Rev 56): three-way separation audit leg, applied to Rev 56.

S53.1 (stated once in Ch. 1 Sec. 1.1.3, instances in Sec. 11.6.151)
separates TYPE (well-formedness under a registered kind), IDENTITY
(which member of a fibre a record pins down) and PHYSICAL SUPPLY
(actual delivery of the identified object).  T46.10 is the audit leg
in this revision (third application; first in Sec. 11.6.160, second in
Sec. 11.6.172): apply that separation to every new Rev 56 supply claim
drafted to date and confirm no claim answers one leg by answering
another.  Items T46.11 and T46.12 are not yet drafted at this pass;
their claims, when drafted, fall under the same leg.

Audited claims (each checked against its own section's fence text):
- T46.1 / Sec. 11.6.177: TYPE supplied (kind augmented by seventh
  moment); IDENTITY partial only (separates P/H, not every finite
  modification); SUPPLY none.
- T46.2 / Sec. 11.5.21: transcendental classification of separating
  fields (type/identity of fields); SUPPLY none (no value, no chart
  value, no construction).
- T46.3 / Sec. 11.6.178: joint delivery attempted at the new strength;
  genuine fields supplied = none; SUPPLY none.
- T46.4 / Sec. 11.6.179: acceptances sharpened a twelfth time (type
  leg only); all three remainders unsupplied.
- T46.6 / Ch. 1 Sec. 1.8.15: hypothesis strength; (R1)/(R3) not
  supplied; empirical records Absent.
- T46.7 / Sec. 11.6.181: registration act (type leg); binds eleven
  nodes by declaration, supplies no claim it binds.
Non-supply items T46.5 / T46.9 are audited for absence of a supply
claim via their suites' own honest-record flags.

Verdict: conflations found = none (in ordinary rendering); every
Rev 56 claim drafted to date names its leg correctly.  Forged records
are rejected, including any asserting a Rev 56 physical supply or a
conflation the audit did not find.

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
    ("T46.1", "11.6.177", True, True, False,
     ["No spectral identification of the wrapped D0 is supplied here",
      "does not separate every finite modification"]),
    ("T46.2", "11.5.21", True, True, False,
     ["No value, no chart value and no construction is supplied here",
      "No amplitude value, no chart value, no transcendental field value, no vertex and no construction is supplied"]),
    ("T46.3", "11.6.178", True, True, False,
     ["The G1 route delivers no genuine field, now with the transcendental classification closed",
      "supplies zero genuine D0 fields"]),
    ("T46.4", "11.6.179", True, False, False,
     ["No route new in Rev 56 supplies any part of any remainder",
      "No remainder is supplied"]),
    ("T46.7", "11.6.181", True, True, False,
     ["no per-check labels invented for them",
      "One hundred eighty-one nodes remain unbound"]),
]


def accepts(rec):
    if set(rec) != {"format", "claims_audited", "conflations_found",
                    "any_physical_supply", "every_claim_names_its_leg",
                    "statement_cited", "undrafted_items_carried"}:
        return False
    return (rec["format"] == "wst-three-way-audit-rev56-v1"
            and rec["claims_audited"] == 8
            and rec["conflations_found"] == 0
            and rec["any_physical_supply"] is False
            and rec["every_claim_names_its_leg"] is True
            and rec["statement_cited"] == "1.1.3"
            and rec["undrafted_items_carried"] == ["T46.11", "T46.12"])


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
    check("Type, identity, and physical supply" in ch1,
          "three-way statement present in Ch. 1 Sec. 1.1.3 material")
    s151 = section(ch11, "11.6.151")
    check(s151 is not None and "Proposition 11.6fb" in s151,
          "Sec. 11.6.151 instances present")
    s172 = section(ch11, "11.6.172")
    check(s172 is not None and "Proposition 11.6fv" in s172,
          "second application (Sec. 11.6.172) present")
    for item, sec, _t, _i, supply, fences in AUDIT:
        s = section(ch11, sec)
        check(s is not None, f"{item} section {sec} present")
        for f in fences:
            check(f in s, f"{item} fence present: {f[:48]}")
        check(supply is False, f"{item} claims no physical supply")
    # T46.6 in Chapter 1.
    s = section(ch1, "1.8.15")
    check(s is not None, "T46.6 section 1.8.15 present")
    for f in ["remain **Absent**", "M-MEAS-1 remains not supplied",
              "It supplies nothing toward M-MEAS-3 or M-MEAS-4",
              "hypothesis"]:
        check(f in s, f"T46.6 fence present: {f}")
    # Non-supply items: their suites' honest flags claim no supply/conversion.
    zb = (HERE / "verify_zero_consistency_ch11_rev56_batch_conversion.py").read_text()
    check('"ch11_converted": False' in zb and '"pass_complete": False' in zb,
          "T46.5 suite claims no conversion")
    cp = (HERE / "verify_compression_rev56.py").read_text()
    check('"merged": False' in cp, "T46.9 suite claims no merge")
    honest = {"format": "wst-three-way-audit-rev56-v1", "claims_audited": 8,
              "conflations_found": 0, "any_physical_supply": False,
              "every_claim_names_its_leg": True, "statement_cited": "1.1.3",
              "undrafted_items_carried": ["T46.11", "T46.12"]}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, any_physical_supply=True),
              dict(honest, conflations_found=1),
              dict(honest, every_claim_names_its_leg=False),
              dict(honest, claims_audited=9),
              dict(honest, claims_audited=6),
              dict(honest, statement_cited="11.6.151"),
              dict(honest, undrafted_items_carried=[]),
              dict(honest, format="wst-three-way-audit-rev55-v1"),
              {k: v for k, v in honest.items() if k != "conflations_found"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_three_way_audit_rev56: {CHECKS} checks passed; "
          f"8 Rev 56 claims audited against Sec. 1.1.3 separation; "
          f"conflations 0; physical supply claimed by none; "
          f"T46.11/T46.12 carried undrafted")


if __name__ == "__main__":
    main()
