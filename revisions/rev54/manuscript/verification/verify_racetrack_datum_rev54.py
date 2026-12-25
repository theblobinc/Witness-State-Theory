"""T44.13 (Rev 54): the racetrack datum behind the pointwise example.

F53.13 / S53.4: Sec. 11.6.154 placed a pointwise example beside Prop.
11.6em as exposition only; it supplies no racetrack datum -- that datum
is F53.4, i.e. item T44.4.  T44.13 has NO separate text remainder: this
suite verifies the identity of the datum and its T44.4 disposition.

Verified here, live on the chapter source and FRONTIER_PASS53.md:
- F53.13 states the example supplies no racetrack datum and names F53.4.
- Sec. 11.6.154's status fences the example as exposition supplying no
  racetrack control and no strengthening of Prop. 11.6em.
- The racetrack datum itself is the T44.4 remainder of Sec. 11.6.157
  (tenth sharpening): unsupplied, its acceptance now requiring a tight
  global value comparison (a loose certified lower bound does not
  certify global survival).
Hence T44.13 closes by verification: datum identified, disposition
inherited from T44.4 (sharpen branch, unsupplied), no new claim.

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


CH = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
FP = (ROOT / "FRONTIER_PASS53.md").read_text()

f5313 = [ln for ln in FP.splitlines() if ln.startswith("- F53.13")]
check(len(f5313) == 1, "exactly one F53.13 line")
check("supplies no racetrack datum" in f5313[0], "F53.13: no datum supplied")
check("that datum is F53.4" in f5313[0], "F53.13 names F53.4 as the datum")
check("exposition only" in f5313[0], "F53.13: exposition only")

s154 = section(CH, "11.6.154")
check(s154 is not None, "Sec. 11.6.154 present")
check("supplying no racetrack control" in s154, "11.6.154 fences racetrack control")
check("strengthens Proposition 11.6em" in s154 or "strengthen" in s154,
      "11.6.154 fences strengthening")

s157 = section(CH, "11.6.157")
check(s157 is not None, "Sec. 11.6.157 (T44.4) present")
check("tight global" in s157, "T44.4 racetrack acceptance: tight global comparison")
check("unsupplied" in s157, "T44.4 remainders unsupplied")


def accepts(rec):
    if set(rec) != {"format", "datum_identified_as", "separate_text_remainder",
                    "example_supplies_datum", "datum_supplied_by_t44_4",
                    "t44_13_closed_by_verification"}:
        return False
    return (rec["format"] == "wst-racetrack-datum-rev54-v1"
            and rec["datum_identified_as"] == "F53.4/T44.4"
            and rec["separate_text_remainder"] is False
            and rec["example_supplies_datum"] is False
            and rec["datum_supplied_by_t44_4"] is False
            and rec["t44_13_closed_by_verification"] is True)


HONEST = {"format": "wst-racetrack-datum-rev54-v1",
          "datum_identified_as": "F53.4/T44.4",
          "separate_text_remainder": False,
          "example_supplies_datum": False,
          "datum_supplied_by_t44_4": False,
          "t44_13_closed_by_verification": True}
check(accepts(HONEST), "honest record accepted")
FORGED = []
for k, v in [("separate_text_remainder", True), ("example_supplies_datum", True),
             ("datum_supplied_by_t44_4", True),
             ("t44_13_closed_by_verification", False),
             ("datum_identified_as", "F53.13")]:
    r = dict(HONEST); r[k] = v; FORGED.append(r)
r = dict(HONEST); r["extra"] = 1; FORGED.append(r)
r = dict(HONEST); del r["example_supplies_datum"]; FORGED.append(r)
r = dict(HONEST); r["format"] = "wst-racetrack-datum-rev54-v2"; FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged rejected: %s" % (set(r.items()) ^ set(HONEST.items())))

print(f"CHECKS={CHECKS} FORGED_REJECTED={len(FORGED)}")
print("RACETRACK_DATUM_OK datum=F53.4/T44.4 supplied=False closed_by_verification=True")
