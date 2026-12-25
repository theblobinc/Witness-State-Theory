"""S53.3 (Rev 53): six-step adjudication protocol + fibre-size census field.

Adjudication Sec. 2.9 / seed S53.3 (rev-campaign/metaai-rev51-deadends-
adjudication-2026-12-19.md): adopt Text 2's six-step protocol as the
standing external-review checklist, and extend the census with a
per-claim fibre-size field wherever a fibre has actually been computed
-- prototype: D0 candidate fibre of size eight, Prop 11.6ef.

This suite checks, live on the Rev 53 sources:
- Sec. 11.6.153 states all six steps and adopts the checklist;
- rev-campaign/EXTERNAL_REVIEW_CHECKLIST.md carries the six steps and
  the two adjudication-only verdicts, kept out of the census taxonomy;
- claim_census_rev53.json: 129 nodes (gate-assembly supersession,
  verify_claim_census_rev53.py: 121 live-extracted incl. Prop 11.5o,
  + the 8 registered D0 passes), fibre_size/fibre_basis present on
  every node, exactly eight computed integer sizes (the D0-pass
  series, each == 8), three non-finite fibre bases recorded
  (11.3q formula, 11.5m vertex line, 11.5n separating field), all other
  fibre_size null, no census status outside the five-value taxonomy;
- forged records rejected, incl. a fibre size for an uncomputed node
  and a census status of refuted-as-stated / ill-typed.

Code layer: plain 0 under the declared code-layer exemption.
"""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
# Location-independent checklist resolution (Rev 53 gate repair,
# 2026-12-19): the shard runner executes suites from an isolated copy
# of verification/, where the rev-campaign/ sibling path does not
# exist. Prefer the bundled copy in verification/ itself; fall back to
# the campaign-tree layout used by local runs.
import os
_CANDIDATES = [
    Path(os.environ["WST_EXTERNAL_REVIEW_CHECKLIST"])
    if os.environ.get("WST_EXTERNAL_REVIEW_CHECKLIST") else None,
    HERE / "EXTERNAL_REVIEW_CHECKLIST.md",
    ROOT.parent.parent / "rev-campaign" / "EXTERNAL_REVIEW_CHECKLIST.md",
    ROOT / "rev-campaign" / "EXTERNAL_REVIEW_CHECKLIST.md",
]
CHECKLIST = next((p for p in _CANDIDATES if p is not None and p.exists()),
                 _CANDIDATES[1])
CHECKS = 0
STEPS = ["Extract the claim", "Type the inputs", "Compute the fibre",
         "Check status", "Demand the receipt", "Name the revival input"]
TAXONOMY = {"PROVED", "FINITE-CHECKED", "CONDITIONAL", "IMPORTED", "OPEN"}
COMPUTED = {"Proposition 11.6ef": 8, "Proposition 11.6ec": 8,
            "Proposition 11.6ei": 8, "Proposition 11.6el": 8,
            "Proposition 11.6eo": 8, "Proposition 11.6er": 8,
            "Proposition 11.6et": 8, "Proposition 11.6ex": 8}
BASIS_ONLY = {"Proposition 11.3q", "Proposition 11.5m", "Proposition 11.5n"}


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def census_ok(cen):
    if cen.get("format") != "wst-claim-census-rev53-v1":
        return False
    nodes = cen.get("nodes", [])
    if len(nodes) != 129:
        return False
    sized = {}
    for n in nodes:
        if "fibre_size" not in n or "fibre_basis" not in n:
            return False
        if n["status"] not in TAXONOMY:
            return False
        if n["fibre_size"] is not None:
            sized[n["key"]] = n["fibre_size"]
        elif n["key"] in BASIS_ONLY and not n["fibre_basis"]:
            return False
    return sized == COMPUTED


def accepts(r):
    if set(r) != {"format", "steps_stated", "checklist_adopted",
                  "census_nodes", "computed_sizes", "verdicts_in_census"}:
        return False
    return (r["format"] == "wst-adjudication-protocol-rev53-v1"
            and r["steps_stated"] == 6
            and r["checklist_adopted"] is True
            and r["census_nodes"] == 129
            and r["computed_sizes"] == 8
            and r["verdicts_in_census"] is False)


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    sec = ch11[ch11.index("## 11.6.153"):]
    sec = sec[:sec.index("# Appendix to Chapter 11")]
    for s in STEPS:
        check(s in sec, f"step missing in 11.6.153: {s}")
    check("EXTERNAL_REVIEW_CHECKLIST.md" in sec, "checklist not cited")
    check("refuted as stated" in sec and "ill-typed" in sec,
          "adjudication verdicts not named")
    check("Proposition 11.6fd" in sec, "Prop 11.6fd missing")
    cl = CHECKLIST.read_text()
    for i, s in enumerate(STEPS, 1):
        check(s in cl, f"checklist step {i} missing")
    check("refuted as stated" in cl and "ill-typed" in cl,
          "checklist verdicts missing")
    cen = json.loads((HERE / "claim_census_rev53.json").read_text())
    check(census_ok(cen), "census extension failed")
    sized = {n["key"]: n["fibre_size"] for n in cen["nodes"]
             if n["fibre_size"] is not None}
    check(sized == COMPUTED, f"computed sizes wrong: {sized}")
    honest = {"format": "wst-adjudication-protocol-rev53-v1",
              "steps_stated": 6, "checklist_adopted": True,
              "census_nodes": 129, "computed_sizes": 8,
              "verdicts_in_census": False}
    check(accepts(honest), "honest record rejected")
    forged = []
    f = dict(honest); f["steps_stated"] = 5; forged.append(f)
    f = dict(honest); f["checklist_adopted"] = False; forged.append(f)
    f = dict(honest); f["census_nodes"] = 120; forged.append(f)
    f = dict(honest); f["computed_sizes"] = 1; forged.append(f)
    f = dict(honest); f["verdicts_in_census"] = True; forged.append(f)
    f = dict(honest); f["format"] = "wst-adjudication-protocol-rev52-v1"
    forged.append(f)
    f = dict(honest); f["extra"] = 1; forged.append(f)
    for r in forged:
        check(not accepts(r), f"forged accepted: {r}")
    bad = json.loads((HERE / "claim_census_rev53.json").read_text())
    for n in bad["nodes"]:
        if n["key"] == "Proposition 11.6z":
            n["fibre_size"] = 11  # typed, never computed as a size
    check(not census_ok(bad), "uncomputed fibre size accepted")
    bad2 = json.loads((HERE / "claim_census_rev53.json").read_text())
    bad2["nodes"][0]["status"] = "REFUTED"
    check(not census_ok(bad2), "adjudication verdict entered as status")
    print(f"OK verify_adjudication_protocol_rev53: {CHECKS} checks")


if __name__ == "__main__":
    main()
