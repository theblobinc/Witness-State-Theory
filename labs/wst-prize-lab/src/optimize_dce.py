"""Optimizer pass 1: sound backward-liveness DCE on incumbent programs.
Keep an instruction iff (reverse scan) its dest register is live (read by a later kept
instruction before overwrite) OR it is the last kept production of a still-uncovered target.
Every reduced program is re-verified with verifier.verify_program before acceptance;
acceptance only if valid AND strictly shorter. Atomic incumbent replacement."""
import csv, json, sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifier import verify_program, Invalid

BASE = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/lab")
DATA = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/kaggle-data")
RES = os.path.join(BASE, "results")

def simulate_values(starting, prog):
    regs = [None] * 48
    for i, v in enumerate(starting):
        regs[i] = v
    vals = []
    for op, a, b, d in prog:
        va, vb = regs[a], regs[b]
        r = va + vb if op == "+" else va - vb if op == "-" else va * vb if op == "*" else va // vb
        vals.append(r)
        regs[d] = r
    return vals

def liveness_dce(starting, targets, prog):
    vals = simulate_values(starting, prog)
    target_set = set(targets)
    uncovered = set(target_set) - set(starting)  # targets needing a production
    live = set()
    keep = [False] * len(prog)
    for i in range(len(prog) - 1, -1, -1):
        op, a, b, d = prog[i]
        v = vals[i]
        if d in live or v in uncovered:
            keep[i] = True
            live.discard(d)
            live.add(a); live.add(b)
            uncovered.discard(v)
    return [ins for ins, k in zip(prog, keep) if k]

puzzles = {}
with open(os.path.join(DATA, "puzzles.csv"), newline="") as f:
    for row in csv.DictReader(f):
        puzzles[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))

inc_path = os.path.join(RES, "submission_best.csv")
rows = {}
with open(inc_path, newline="") as f:
    for row in csv.DictReader(f):
        rows[row["id"]] = json.loads(row["program"])

t0 = time.time()
old_total = sum(len(p) for p in rows.values())
improved = 0
for pid in sorted(rows):
    s, t, lim = puzzles[pid]
    prog = rows[pid]
    red = liveness_dce(s, t, prog)
    if len(red) < len(prog):
        try:
            r = verify_program(s, t, lim, red)
        except Invalid:
            continue
        if r["valid"]:
            rows[pid] = red
            improved += 1
new_total = sum(len(p) for p in rows.values())
print(f"DCE: {old_total} -> {new_total}  saved {old_total-new_total} ({100*(old_total-new_total)/old_total:.2f}%)  puzzles improved {improved}/1000  in {time.time()-t0:.1f}s")

if new_total < old_total:
    # full re-verify before writing incumbent
    from verifier import verify_submission
    res = verify_submission(puzzles, rows)
    assert res["valid"] and res["total_instructions"] == new_total, res.get("reason")
    tmp = os.path.join(RES, "submission_best.csv.tmp")
    with open(tmp, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["id", "program"])
        for pid in sorted(rows):
            w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
    os.replace(tmp, inc_path)
    stamp = time.strftime("%Y%m%d-%H%M%S")
    with open(os.path.join(RES, f"submission_{stamp}.csv"), "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["id", "program"])
        for pid in sorted(rows):
            w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
    with open(os.path.join(RES, "incumbent.json"), "w") as f:
        json.dump({"total_instructions": new_total, "pass": "liveness_dce", "per_puzzle": {k: len(v) for k, v in rows.items()}}, f)
    print("incumbent updated + verified, total", new_total)
