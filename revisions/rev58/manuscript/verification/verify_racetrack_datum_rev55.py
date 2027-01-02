"""T45.13 (Rev 55): the racetrack datum behind the pointwise example.

F54.13 / T44.13: Sec. 11.6.163 closed the Rev 54 form by verification --
the pointwise example of Sec. 11.6.154 supplies no racetrack datum;
that datum is F54.4, i.e. item T45.4.  T45.13 has NO separate text
remainder: this suite verifies the identity of the datum and its
T45.4 disposition (Sec. 11.6.168, eleventh sharpening).

Verified here, live on the chapter source and FRONTIER_PASS54.md:
- F54.13 states the datum is verified identical to F53.4/T44.4, has no
  separate remainder, and its disposition is F54.4.
- Sec. 11.6.154's scope fences the example as exposition supplying no
  racetrack datum and no strengthening of Prop. 11.6em.
- Sec. 11.6.163 (the Rev 54 closure) is present and identifies the
  datum as the F53.4/T44.4 remainder.
- The racetrack datum itself is the T45.4 remainder of Sec. 11.6.168
  (eleventh sharpening): unsupplied, its acceptance now requiring the
  tight global value comparison on the full joint domain.
Hence T45.13 closes by verification: datum identified, disposition
inherited from T45.4 (sharpen branch, unsupplied), no new claim.

Code layer: plain 0 under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6fn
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


CH = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
FP = (ROOT / "FRONTIER_PASS54.md").read_text()

f5413 = [ln for ln in FP.splitlines() if ln.startswith("- F54.13")]
check(len(f5413) == 1, "exactly one F54.13 line")
check("verified identical to F53.4/T44.4" in f5413[0], "F54.13: datum identical to F53.4/T44.4")
check("no separate remainder" in f5413[0], "F54.13: no separate remainder")
check("its disposition is F54.4" in f5413[0], "F54.13: disposition is F54.4")

s154 = section(CH, "11.6.154")
check(s154 is not None, "Sec. 11.6.154 present")
check("supplies no racetrack datum" in s154, "11.6.154 fences racetrack datum")
check("no strengthening of Proposition 11.6em" in s154, "11.6.154 fences strengthening")

s163 = section(CH, "11.6.163")
check(s163 is not None, "Sec. 11.6.163 (Rev 54 closure) present")
check("F53.4/T44.4 remainder" in s163, "11.6.163 identifies datum as F53.4/T44.4")
check("no separate text remainder" in s163, "11.6.163: no separate text remainder")

s168 = section(CH, "11.6.168")
check(s168 is not None, "Sec. 11.6.168 (T45.4) present")
check("full joint domain" in s168, "T45.4 racetrack acceptance: full joint domain")
check("No remainder is supplied" in s168, "T45.4 remainders unsupplied")


def accepts(rec):
    if set(rec) != {"format", "datum_identified_as", "separate_text_remainder",
                    "example_supplies_datum", "datum_supplied_by_t45_4",
                    "t45_13_closed_by_verification"}:
        return False
    return (rec["format"] == "wst-racetrack-datum-rev55-v1"
            and rec["datum_identified_as"] == "F54.4/T45.4"
            and rec["separate_text_remainder"] is False
            and rec["example_supplies_datum"] is False
            and rec["datum_supplied_by_t45_4"] is False
            and rec["t45_13_closed_by_verification"] is True)


HONEST = {"format": "wst-racetrack-datum-rev55-v1",
          "datum_identified_as": "F54.4/T45.4",
          "separate_text_remainder": False,
          "example_supplies_datum": False,
          "datum_supplied_by_t45_4": False,
          "t45_13_closed_by_verification": True}
check(accepts(HONEST), "honest record accepted")
FORGED = []
for k, v in [("separate_text_remainder", True), ("example_supplies_datum", True),
             ("datum_supplied_by_t45_4", True),
             ("t45_13_closed_by_verification", False),
             ("datum_identified_as", "F54.13")]:
    r = dict(HONEST); r[k] = v; FORGED.append(r)
r = dict(HONEST); r["extra"] = 1; FORGED.append(r)
r = dict(HONEST); del r["example_supplies_datum"]; FORGED.append(r)
r = dict(HONEST); r["format"] = "wst-racetrack-datum-rev55-v2"; FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged rejected: %s" % (set(r.items()) ^ set(HONEST.items())))

print(f"CHECKS={CHECKS} FORGED_REJECTED={len(FORGED)}")
print("RACETRACK_DATUM_REV55_OK datum=F54.4/T45.4 supplied=False closed_by_verification=True")
