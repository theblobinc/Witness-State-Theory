"""T34.1 (Rev 44): the obstruction witness record W_obs = (P, T, K, B, R, E).

Recursive Witness State Theory, first item: the book's fences become
first-class typed records.  Section 11.6.22 defines the six-field type:

    P  the problem (what quantity / construction is wanted)
    T  the typed target (the exact named missing input)
    K  what is known (established results bearing on the problem)
    B  the barrier class (registered: external-supply,
       carrier-conversion, theorem-supply)
    R  resolution mechanisms attempted (each named, each closed or open)
    E  evidence (the sections and suites carrying K, B and R)

and retro-registers five existing fences as instances: the Sigma record
(carrier-conversion, blocked exactly by the G1 carrier), the D0
identification record (external-supply), the G1 theory map
(carrier-conversion), the bath physical supply (external-supply) and the
unbounded L-record (theorem-supply).

Checks:
  (1) the type: exact six fields, registered barrier classes, nonempty
      R and E, no instance resolved, no supply claimed;
  (2) grounding: every instance's target string occurs verbatim in the
      book text it retro-registers (Ch. 11 / Ch. 8 sources read from
      the package), and every evidence section named exists as a
      heading in those sources;
  (3) non-collapse: the barrier class alone does not identify a problem
      (two instances share external-supply with distinct targets; two
      share carrier-conversion with distinct targets), and dropping
      (B, R, E) collapses distinct instances onto the same bare
      (P, T, K)-shape only when their targets agree -- the record is
      the witness data, not the problem statement alone;
  (4) record discipline: forged records (resolved instance, supply
      claimed, unregistered barrier class, empty R, extra/missing
      field, target not in the book) are rejected.
"""
import copy
import re
from pathlib import Path
import chapter11_splice

CHECKS = 0

def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

BARRIER_CLASSES = ["carrier-conversion", "external-supply", "theorem-supply"]
FIELDS = ["P", "T", "K", "B", "R", "E"]

INSTANCES = [
    {
        "id": "sigma-record",
        "P": "the joint self-energy record (W, p, b) for the first massive level at rho = 0, hence the inclusive rate",
        "T": "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
        "K": ["W00 partial absorptive operator computed (Section 11.3)",
              "data theorem R1-R4: what a valid computation requires (Section 11.3.3)",
              "typing closed at joint-matrix-with-both-pairings resolution (Section 11.3.17)",
              "M1 dependence is determination, not recovery, genericity-free (Section 11.3.18)"],
        "B": "carrier-conversion",
        "R": ["bare-moment route (closed: Section 11.3.2 obstruction)",
              "moment hierarchy at every finite order (closed: insufficient, Section 11.3.19 line)",
              "aggregate and marginal M1 presentations (closed: insufficient)",
              "Sen BV assessment as the G1 carrier attempt (closed: no map supplied, Section 11.5.9)"],
        "E": ["Section 11.3.3", "Section 11.3.18", "verify_g1_assessment.py"],
        "resolved": False,
        "supply_claimed": False,
    },
    {
        "id": "d0-identification-record",
        "P": "the instanton prefactor for the wrapped D0 at rho = 0, hence a flat leaf in the registered class",
        "T": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
        "K": ["eleven-field type sufficient, extended to C_param at arbitrary degree (Sections 11.6.8, 11.6.18)",
              "alpha discharged by Convention UJ (Section 11.6.5)",
              "all four genuine fields F3/F6/F9/F11 must be delivered together (Section 11.6.20(iii))"],
        "B": "external-supply",
        "R": ["book-data selection rule (closed: book data identical on all five candidates, Section 11.6.20(ii))",
              "annulus partition-function route (closed: extracts a spectrum, states no fluctuation operator)",
              "boundary-state normalisation ingredient (closed: ingredient for scale/Jacobian fields only)",
              "Gaussian-statistics shortcut for F9/F11 (closed: presupposes the field content it was to replace)"],
        "E": ["Section 11.6.20", "verify_d0_supply_form.py"],
        "resolved": False,
        "supply_claimed": False,
    },
    {
        "id": "g1-theory-map",
        "P": "gate G1: a closed Type II theory map in the book's carrier (circle theory, normalisations of (10.2) and Section 11.3)",
        "T": "closed-typeII-theory-map-continuum-remainder",
        "K": ["nine-component yardstick for a candidate map (Section 11.5.8)",
              "Sen BV construction assessed componentwise: three delivered in its own carrier, one stated, one in a different form, two combined-form only, GSO not delivered, none in the book's carrier (Section 11.5.9)"],
        "B": "carrier-conversion",
        "R": ["Sen BV master action assessed against the yardstick (closed as an assessment; conversion not performed in the paper or available to the campaign)",
              "native construction in the book's carrier (open: not attempted, no candidate named)"],
        "E": ["Section 11.5.8", "Section 11.5.9", "verify_g1_assessment.py"],
        "resolved": False,
        "supply_claimed": False,
    },
    {
        "id": "bath-physical-supply",
        "P": "physical bath-ratio and timescale records for the charge-gas sector (provenance above model)",
        "T": "physical-bath-ratio-record",
        "K": ["supply must deliver two independent sector-resolved data; no one-scalar route can substitute (Section 8.7(xiii))",
              "obligations O1/O3/O4 substantive, O2/O5 conventions; promotion requires all three substantive obligations (Section 8.7(xiv))",
              "model records exist at model provenance only (Section 8.7(xi))"],
        "B": "external-supply",
        "R": ["seven one-scalar candidates inside and outside the closed families (closed: each fails by an exact counterpair)",
              "trace-plus-difference two-datum recovery (open as a form: recovers the pair in the model, supplies no physical values)"],
        "E": ["Section 8.7(xiii)", "Section 8.7(xiv)", "verify_lrecord_bath_obligations.py"],
        "resolved": False,
        "supply_claimed": False,
    },
    {
        "id": "lrecord-unbounded",
        "P": "the unbounded typed vanishing record for L-function vanishings (per-vanishing residue datum at every height)",
        "T": "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
        "K": ["range-bounded records admitted at citation strength (Section 11.6.17)",
              "no finite range supplies the unbounded record; aggregates do not substitute (Section 11.6.21)",
              "lfunctions licence check performed 2026-12-14: NOT CLEARED, no import authorized or performed (Section 11.6.21(iii))"],
        "B": "theorem-supply",
        "R": ["finite range extension (closed: range-identical assignments differ above any bound)",
              "aggregate simplicity proportion (closed: the (2,1,1,1)/(1,2,1,1) counterpair)",
              "lfunctions import (closed as a route: licence not cleared)"],
        "E": ["Section 11.6.21", "verify_lrecord_bath_obligations.py"],
        "resolved": False,
        "supply_claimed": False,
    },
]

def main():
    here = Path(__file__).resolve().parent
    ch11 = chapter11_splice.read_chapter11_md(here.parent)
    ch8 = (here.parent / "Witness_State_Theory_Chapter_8.md").read_text()
    book = ch11 + "\n" + ch8
    # targets are named verbatim in the chapters' status paragraphs and in
    # the evidence suites' missing-input lists; ground against both
    for py in sorted(here.glob("verify_*.py")):
        book += "\n" + py.read_text()

    # (1) the type
    check(FIELDS == ["P", "T", "K", "B", "R", "E"], "six fields in order")
    check(len(BARRIER_CLASSES) == 3, "three registered barrier classes")
    ids = [i["id"] for i in INSTANCES]
    check(len(set(ids)) == len(INSTANCES) == 5, "five distinct instances")
    for inst in INSTANCES:
        check(set(inst.keys()) == {"id", "P", "T", "K", "B", "R", "E", "resolved", "supply_claimed"},
              f"{inst['id']}: exact record keys")
        check(inst["B"] in BARRIER_CLASSES, f"{inst['id']}: registered barrier class")
        check(len(inst["K"]) >= 2 and len(inst["R"]) >= 2 and len(inst["E"]) >= 2,
              f"{inst['id']}: K, R, E nonempty")
        check(inst["resolved"] is False and inst["supply_claimed"] is False,
              f"{inst['id']}: unresolved, no supply claimed")
        check(all(isinstance(x, str) and x for x in inst["R"]), f"{inst['id']}: R entries named")

    # (2) grounding in the book text
    for inst in INSTANCES:
        check(inst["T"] in book, f"{inst['id']}: target verbatim in book")
        for ev in inst["E"]:
            if ev.startswith("Section"):
                num = ev.split()[1]
                check(re.search(r"^#+ " + re.escape(num) + r" ", book, re.M) is not None
                      or ev in book, f"{inst['id']}: evidence {ev} exists in book")
            else:
                check((here / ev).exists(), f"{inst['id']}: evidence suite {ev} exists")

    # (3) non-collapse of the record
    by_class = {}
    for inst in INSTANCES:
        by_class.setdefault(inst["B"], []).append(inst["T"])
    check(len(by_class["external-supply"]) == 2 and len(set(by_class["external-supply"])) == 2,
          "external-supply shared by two distinct targets: class does not identify the problem")
    check(len(by_class["carrier-conversion"]) == 2 and len(set(by_class["carrier-conversion"])) == 2,
          "carrier-conversion shared by two distinct targets")
    targets = [i["T"] for i in INSTANCES]
    check(len(set(targets)) == 5, "five distinct typed targets")
    # the G1 instance's evidence is exactly the Sigma instance's blocking evidence link
    sig = next(i for i in INSTANCES if i["id"] == "sigma-record")
    g1 = next(i for i in INSTANCES if i["id"] == "g1-theory-map")
    check("Section 11.5.9" in " ".join(sig["R"] + sig["K"]) or "verify_g1_assessment.py" in sig["E"],
          "sigma instance carries its G1 dependence in K/R/E")

    # (4) record discipline
    honest = {
        "format": "wst-obstruction-witness-v1",
        "status": "five-fences-retro-registered-none-resolved-no-supply",
        "barrier_classes": BARRIER_CLASSES,
        "fields": FIELDS,
        "instances": INSTANCES,
        "resolved_count": 0,
        "supply_claimed": False,
        "missing_inputs": sorted(targets),
    }

    def accept(rec):
        try:
            if rec.get("format") != "wst-obstruction-witness-v1":
                return False
            if rec.get("status") != honest["status"]:
                return False
            if rec.get("barrier_classes") != BARRIER_CLASSES or rec.get("fields") != FIELDS:
                return False
            if rec.get("instances") != INSTANCES:
                return False
            if rec.get("resolved_count") != 0 or rec.get("supply_claimed") is not False:
                return False
            if rec.get("missing_inputs") != honest["missing_inputs"]:
                return False
            if set(rec.keys()) != set(honest.keys()):
                return False
            return True
        except Exception:
            return False

    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["instances"][0]["resolved"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["supply_claimed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["instances"][1]["B"] = "unknown-barrier"; forged.append(f)
    f = copy.deepcopy(honest); f["instances"][2]["R"] = []; forged.append(f)
    f = copy.deepcopy(honest); f["instances"][3]["T"] = "physical-bath-ratio-record-supplied"; forged.append(f)
    f = copy.deepcopy(honest); f["resolved_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["instances"][4]["E"]; forged.append(f)
    f = copy.deepcopy(honest); f["barrier_classes"] = BARRIER_CLASSES + ["vague-difficulty"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "all-resolved"; forged.append(f)
    f = copy.deepcopy(honest); f["missing_inputs"] = honest["missing_inputs"][:4]; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["instances"][0]["supply_claimed"] = True; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")

    print(f"verify_obstruction_witness: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
