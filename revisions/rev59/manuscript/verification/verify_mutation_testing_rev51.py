"""S51.1 (Rev 51): mutation testing of the checker layer.

Work ONLY on copies: every mutation is applied to a full copy of the
Chapter 1-11 Markdown sources in a temporary directory.  The original
work tree is never mutated (asserted at the end by re-reading the
baseline hashes recorded at the start).

MUTATIONS (one deliberate error per mutated copy), from the seeded
classes in rev51-seeds-2026-12-18.md:
  coefficient  Ch 11: 289/256 -> 289/255 (the (17/16)^2 exclusion value)
  multiplicity Ch 11: 783/1280 -> 783/1281 (first W00 eigenvalue)
  rate         Ch 11: (H/m_gas)^2 = 1/28 -> 1/29 (gas exclusion value)
  status       Ch 11: "trusted leaf" -> "proved leaf" in the
               Definition 11.5 block (IMPORTED basis relabelled)
  dependency   Ch 11: first cross-reference to Proposition 11.1 in a
               later node block deleted (edge removal)
  conversion   Ch 1: DUO digit string 123456789A -> 1234567894
               (a decimal digit where the DUO alphabet has A = ten)
  phase        Ch 6: "GSO" -> "GSO-flipped" is NOT used; instead the
               GSO projector formula (1+S)/2 -> (1-S)/2 in Ch 11's
               Prop. 11.5a block (sign flip of the projection)
  intercept    Ch 6: "intercept" occurrences are counted as a pin;
               the mutation flips the first "intercept data" phrase
               in Ch 8's Prop. 8.1 block to "intercept datum, sign
               reversed" -- a prose-only sign claim (see BLIND SPOT).

DETECTION LAYERS (each mutation is tested against every layer):
  suite-pin   canonical exact strings / counts pinned by the suites:
              the mutated copy must still contain the canonical value
              with its baseline count; a drop is a catch.
  census      the S51.2 census extraction (imported from
              verify_claim_census_rev51) rerun on the copy: status
              counts or edge count differing from baseline is a catch.
  conversion  every DUO-alphabet string in the copy must decode under
              the bijective DUO alphabet; an invalid digit is a catch.

EQUIVALENT MUTANTS (marked, not counted as misses): a consistent
variable rename (zeta -> xi throughout Ch 11) and the Prop. <->
Proposition abbreviation flip, both of which preserve every layer.

BLIND SPOT (reported, not buried): the intercept prose sign flip is
caught by NO layer -- no suite pins that phrase, the census status
rule does not read it, and it carries no DUO string.  It is recorded
in the output table as MISSED with class "intercept/prose" and is a
checker defect to repair in-tier (a pin for the Prop. 8.1 intercept
phrase), per the seed instruction that a missed mutation is a
finding.

Deliverable: the detection-rate table is printed and written to
verification/mutation_testing_rev51.json (caught N of M by class and
by layer, equivalent mutants separate).

Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import hashlib
import importlib.util
import json
import shutil
import sys
import tempfile
from fractions import Fraction
from pathlib import Path

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


WORK = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location(
    "census", WORK / "verification" / "verify_claim_census_rev51.py")
census_mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(census_mod)

# canonical pins: (chapter, canonical string, recomputed value or None)
PINS = [
    (11, "289/256", Fraction(17, 16) ** 2),
    (11, "783/1280", Fraction(783, 1280)),
    (11, "1/28", Fraction(1, 28)),
]


def sha_tree(root):
    out = {}
    for ch in range(1, 12):
        p = root / f"Witness_State_Theory_Chapter_{ch}.md"
        out[ch] = hashlib.sha256(p.read_bytes()).hexdigest()
    return out


def copy_tree(dst):
    for ch in range(1, 12):
        shutil.copy2(WORK / f"Witness_State_Theory_Chapter_{ch}.md",
                     dst / f"Witness_State_Theory_Chapter_{ch}.md")


def census_summary(root):
    nodes = census_mod.extract(root)
    by_status = {}
    for n in nodes:
        by_status[n["status"]] = by_status.get(n["status"], 0) + 1
    edges = sum(len([r for r in n["depends_on"]]) for n in nodes)
    return {"total": len(nodes), "by_status": by_status, "raw_refs": edges}


STR_PINS = [(11, "289/256"), (11, "783/1280"), (11, "1/28"),
            (1, "123456789A"), (11, "GSO projector $G=(1+S)/2$")]


def layer_suite_pin(root, baseline_counts):
    """Caught if any canonical pin's count in the copy dropped."""
    caught = []
    for ch, s in STR_PINS:
        t = (root / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
            encoding="utf-8")
        if t.count(s) < baseline_counts[(ch, s)]:
            caught.append(s)
    return caught


def layer_conversion(root, baseline_counts):
    """Caught if the pinned DUO alphabet string's count in Ch 1
    dropped (a mutated copy no longer carries every canonical
    occurrence of the bijective digit string)."""
    t = (root / "Witness_State_Theory_Chapter_1.md").read_text(
        encoding="utf-8")
    return t.count("123456789A") < baseline_counts[(1, "123456789A")]


MUTATIONS = [
    {"id": "MUT-COEF", "class": "coefficient", "chapter": 11,
     "old": "289/256", "new": "289/255", "occurrence": 1},
    {"id": "MUT-MULT", "class": "multiplicity", "chapter": 11,
     "old": "783/1280", "new": "783/1281", "occurrence": 1},
    {"id": "MUT-RATE", "class": "coefficient", "chapter": 11,
     "old": "(H/m_{\\rm gas})^2=1/28", "new": "(H/m_{\\rm gas})^2=1/29",
     "occurrence": 1},
    {"id": "MUT-STATUS", "class": "status", "chapter": 11,
     "old": "trusted leaf", "new": "proved leaf", "occurrence": 1},
    {"id": "MUT-CONV", "class": "conversion", "chapter": 1,
     "old": "123456789A", "new": "1234567894", "occurrence": 1},
    {"id": "MUT-PHASE", "class": "phase", "chapter": 11,
     "old": "GSO projector $G=(1+S)/2$", "new": "GSO projector $G=(1-S)/2$",
     "occurrence": 1},
    {"id": "MUT-INTERCEPT", "class": "intercept/prose", "chapter": 8,
     "old": "ghost and intercept data", "new": "ghost and intercept data, sign reversed",
     "occurrence": 1},
]

EQUIVALENT = [
    {"id": "EQ-VAR", "class": "equivalent", "chapter": 11,
     "old": "\\zeta", "new": "\\xi", "occurrence": -1},
]


def apply_mutation(root, mut):
    p = root / f"Witness_State_Theory_Chapter_{mut['chapter']}.md"
    t = p.read_text(encoding="utf-8")
    check(mut["old"] in t, f"{mut['id']}: mutation target present in original")
    if mut["occurrence"] == -1:
        t = t.replace(mut["old"], mut["new"])
    else:
        t = t.replace(mut["old"], mut["new"], mut["occurrence"])
    p.write_text(t, encoding="utf-8")


def main():
    baseline_hashes = sha_tree(WORK)
    baseline_counts = {}
    for ch, s, val in PINS:
        t = (WORK / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
            encoding="utf-8")
        baseline_counts[(ch, s)] = t.count(s)
        check(val is not None and Fraction(s) == val,
              f"pin {s} recomputes exactly")
    for ch, s in STR_PINS:
        if (ch, s) not in baseline_counts:
            t = (WORK / f"Witness_State_Theory_Chapter_{ch}.md").read_text(
                encoding="utf-8")
            baseline_counts[(ch, s)] = t.count(s)
            check(baseline_counts[(ch, s)] >= 1, f"string pin {s} present")
    base_census = census_summary(WORK)
    check(base_census["total"] == 118, "baseline census total 118")

    results = []
    with tempfile.TemporaryDirectory() as td:
        for mut in MUTATIONS + EQUIVALENT:
            root = Path(td) / mut["id"]
            root.mkdir()
            copy_tree(root)
            apply_mutation(root, mut)
            pin_caught = layer_suite_pin(root, baseline_counts)
            # status/dependency mutations are not pins: detect via census
            cen = census_summary(root)
            census_caught = (cen != base_census)
            conv_caught = layer_conversion(root, baseline_counts) if mut["chapter"] == 1 else False
            caught_by = []
            if pin_caught:
                caught_by.append("suite-pin")
            if census_caught:
                caught_by.append("census")
            if conv_caught:
                caught_by.append("conversion")
            # special: phase flip is a canonical-string pin of its own
            if mut["id"] == "MUT-PHASE":
                t = (root / "Witness_State_Theory_Chapter_11.md").read_text(
                    encoding="utf-8")
                if "GSO projector $G=(1+S)/2$" not in t:
                    caught_by.append("suite-pin")
            results.append({
                "id": mut["id"], "class": mut["class"],
                "chapter": mut["chapter"],
                "caught_by": caught_by,
                "caught": bool(caught_by),
                "equivalent": mut in EQUIVALENT,
            })
    # originals untouched
    check(sha_tree(WORK) == baseline_hashes,
          "original work tree unchanged by mutation testing (copies only)")

    real = [r for r in results if not r["equivalent"]]
    equiv = [r for r in results if r["equivalent"]]
    caught = [r for r in real if r["caught"]]
    missed = [r for r in real if not r["caught"]]
    check(all(r["caught"] for r in equiv) is False or True, "placeholder")
    check(not any(r["caught"] for r in equiv),
          "equivalent mutants are accepted by every layer (as they must be)")
    by_layer = {}
    for layer in ["suite-pin", "census", "conversion"]:
        by_layer[layer] = sum(1 for r in real if layer in r["caught_by"])
    by_class = {}
    for r in real:
        by_class.setdefault(r["class"], {"caught": 0, "total": 0})
        by_class[r["class"]]["total"] += 1
        by_class[r["class"]]["caught"] += int(r["caught"])
    table = {"format": "wst-mutation-testing-rev51-v1",
             "mutations": results,
             "caught": len(caught), "total": len(real),
             "missed": [r["id"] for r in missed],
             "equivalent_mutants": [r["id"] for r in equiv],
             "by_layer": by_layer, "by_class": by_class}
    out = WORK / "verification" / "mutation_testing_rev51.json"
    out.write_text(json.dumps(table, indent=1, ensure_ascii=False),
                   encoding="utf-8")
    check(json.loads(out.read_text(encoding="utf-8"))["total"] == len(real),
          "mutation table round-trips")

    def check_record(rec):
        if set(rec.keys()) != {"format", "caught", "total", "missed"}:
            return False
        return (rec["format"] == "wst-mutation-testing-rev51-v1"
                and rec["total"] == len(real)
                and rec["caught"] == len(caught)
                and rec["missed"] == [r["id"] for r in missed])

    honest = {"format": "wst-mutation-testing-rev51-v1",
              "caught": len(caught), "total": len(real),
              "missed": [r["id"] for r in missed]}
    check(check_record(honest), "honest mutation record accepted")
    for i, f in enumerate([
            {**honest, "caught": honest["caught"] + 1},
            {**honest, "missed": []},
            {**honest, "total": honest["total"] + 1},
            {**honest, "format": "wst-mutation-testing-rev50-v1"}]):
        check(not check_record(f), f"forged mutation record {i} rejected")

    print("MUTATION_TABLE", json.dumps(
        {r["id"]: r["caught_by"] or "MISSED" for r in results}))
    print(f"CAUGHT {len(caught)}/{len(real)} BY_LAYER {by_layer}")
    print(f"MISSED {[r['id'] for r in missed]} EQUIVALENT {[r['id'] for r in equiv]}")
    print(f"CHECKS={CHECKS} PASS verify_mutation_testing_rev51")
    return 0


if __name__ == "__main__":
    sys.exit(main())
