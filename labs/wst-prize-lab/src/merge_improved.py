"""Merge improved_programs.json into the incumbent: per-puzzle, accept a
candidate ONLY if it verifies AND is strictly shorter. Full submission
re-verified before atomic replacement of results/submission_best.csv.
Usage: python3 merge_improved.py <improved_programs.json> <label>
"""
import csv, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifier import verify_program, verify_submission, Invalid

BASE = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/lab")
DATA = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/kaggle-data")
RES = os.path.join(BASE, "results")

def main():
    imp_path, label = sys.argv[1], sys.argv[2]
    puzzles = {}
    with open(os.path.join(DATA, "puzzles.csv"), newline="") as f:
        for row in csv.DictReader(f):
            puzzles[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))
    rows = {}
    with open(os.path.join(RES, "submission_best.csv"), newline="") as f:
        for row in csv.DictReader(f):
            rows[row["id"]] = json.loads(row["program"])
    with open(imp_path) as f:
        improved = json.load(f)
    old_total = sum(len(p) for p in rows.values())
    accepted = 0
    for pid, prog in improved.items():
        if pid not in rows or len(prog) >= len(rows[pid]):
            continue
        s, t, lim = puzzles[pid]
        try:
            r = verify_program(s, t, lim, prog)
        except Invalid:
            continue
        if r["valid"]:
            rows[pid] = prog; accepted += 1
    new_total = sum(len(p) for p in rows.values())
    print(f"MERGE {label}: candidates {len(improved)} accepted {accepted}: {old_total} -> {new_total} (saved {old_total-new_total})")
    if new_total < old_total:
        res = verify_submission(puzzles, rows)
        assert res["valid"] and res["total_instructions"] == new_total, res.get("reason")
        tmp = os.path.join(RES, "submission_best.csv.tmp")
        with open(tmp, "w", newline="") as f:
            w = csv.writer(f); w.writerow(["id", "program"])
            for pid in sorted(rows):
                w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
        os.replace(tmp, os.path.join(RES, "submission_best.csv"))
        stamp = time.strftime("%Y%m%d-%H%M")
        with open(os.path.join(RES, f"submission_{stamp}.csv"), "w", newline="") as f:
            w = csv.writer(f); w.writerow(["id", "program"])
            for pid in sorted(rows):
                w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
        with open(os.path.join(RES, "incumbent.json"), "w") as f:
            json.dump({"total_instructions": new_total, "source": label,
                       "per_puzzle": {k: len(v) for k, v in rows.items()},
                       "verified": "python verifier verify_submission, 1000/1000"}, f)
        print("incumbent updated + verified, total", new_total)

if __name__ == "__main__":
    main()
