"""P0/P1: verify official sample_submission.csv against puzzles.csv with the exact verifier.
Writes baseline.json (per-puzzle counts, total) and copies sample as incumbent submission."""
import csv, json, sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifier import verify_program, verify_submission, Invalid

DATA = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/kaggle-data")
OUT = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/lab/results")
os.makedirs(OUT, exist_ok=True)

def parse_list(s):
    return json.loads(s)

puzzles = {}
with open(os.path.join(DATA, "puzzles.csv"), newline="") as f:
    for row in csv.DictReader(f):
        puzzles[row["id"]] = (parse_list(row["starting_values"]), parse_list(row["targets"]), int(row["value_limit"]))

rows = {}
with open(os.path.join(DATA, "sample_submission.csv"), newline="") as f:
    rdr = csv.DictReader(f)
    assert rdr.fieldnames == ["id", "program"], rdr.fieldnames
    for row in rdr:
        assert row["id"] not in rows, f"duplicate {row['id']}"
        rows[row["id"]] = json.loads(row["program"])

t0 = time.time()
res = verify_submission(puzzles, rows)
elapsed = time.time() - t0
print("verify_submission:", {k: v for k, v in res.items() if k != "per_puzzle"}, f"in {elapsed:.1f}s")
if res["valid"]:
    per = res["per_puzzle"]
    counts = sorted(per.values())
    import statistics
    summary = {
        "valid": True, "total_instructions": res["total_instructions"],
        "puzzles": len(per), "min": counts[0], "max": counts[-1],
        "mean": round(statistics.mean(counts), 2), "median": statistics.median(counts),
        "verify_seconds": round(elapsed, 1),
        "top10_longest": sorted(per.items(), key=lambda kv: -kv[1])[:10],
    }
    print(json.dumps(summary, indent=1))
    with open(os.path.join(OUT, "baseline.json"), "w") as f:
        json.dump({"summary": summary, "per_puzzle": per}, f, indent=1)
    # incumbent = the verified sample itself
    with open(os.path.join(DATA, "sample_submission.csv"), "rb") as src, \
         open(os.path.join(OUT, "submission_best.csv"), "wb") as dst:
        dst.write(src.read())
    print("incumbent written: results/submission_best.csv")
else:
    print("INVALID:", res["reason"])
    sys.exit(2)
