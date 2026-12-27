"""Program-level CSE: simulate the incumbent; when an instruction's result
value is already held in another register at that point, drop the instruction
and remap later reads of its destination to that register (until the dest is
overwritten). Targets must still be credited: a dropped instruction's value
is by construction already produced earlier, so coverage is preserved.
Every candidate is fully re-verified; acceptance only if valid + shorter.
Run via merge discipline in __main__ over results/submission_best.csv.
"""
import csv, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifier import verify_program, verify_submission, Invalid

BASE = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/lab")
DATA = os.path.expanduser("~/workspace/goals/santa-2026-elf-calculator-arithmetic-optimization-lab/hidden_files/kaggle-data")
RES = os.path.join(BASE, "results")

def cse(starting, prog):
    regs = [None] * 48
    for i, v in enumerate(starting): regs[i] = v
    remap = {}  # dest reg -> substitute reg for subsequent reads
    out = []
    for op, a, b, d in prog:
        a2 = remap.get(a, a); b2 = remap.get(b, b)
        va, vb = regs[a], regs[b]  # values are tracked on original regs; remap only redirects reads of dropped dests
        # value that the (possibly remapped) instruction would produce:
        va2, vb2 = regs[a2], regs[b2]
        r = va2 + vb2 if op == "+" else va2 - vb2 if op == "-" else va2 * vb2 if op == "*" else va2 // vb2
        # is r already in some register (other than d)?
        holder = None
        for i, v in enumerate(regs):
            if v == r and i != d: holder = i; break
        if holder is not None:
            remap[d] = holder
            regs[d] = r  # keep value model consistent
            continue
        remap.pop(d, None)
        out.append([op, a2, b2, d])
        regs[d] = r
    return out

def main():
    puzzles = {}
    with open(os.path.join(DATA, "puzzles.csv"), newline="") as f:
        for row in csv.DictReader(f):
            puzzles[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))
    rows = {}
    with open(os.path.join(RES, "submission_best.csv"), newline="") as f:
        for row in csv.DictReader(f):
            rows[row["id"]] = json.loads(row["program"])
    old_total = sum(len(p) for p in rows.values())
    improved = 0
    for pid in sorted(rows):
        s, t, lim = puzzles[pid]
        red = cse(s, rows[pid])
        if len(red) < len(rows[pid]):
            try: r = verify_program(s, t, lim, red)
            except Invalid: continue
            if r["valid"]:
                rows[pid] = red; improved += 1
    new_total = sum(len(p) for p in rows.values())
    print(f"CSE: {old_total} -> {new_total} saved {old_total-new_total} puzzles {improved}")
    if new_total < old_total:
        res = verify_submission(puzzles, rows)
        assert res["valid"] and res["total_instructions"] == new_total, res.get("reason")
        tmp = os.path.join(RES, "submission_best.csv.tmp")
        with open(tmp, "w", newline="") as f:
            w = csv.writer(f); w.writerow(["id", "program"])
            for pid in sorted(rows): w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
        os.replace(tmp, os.path.join(RES, "submission_best.csv"))
        stamp = time.strftime("%Y%m%d-%H%M")
        with open(os.path.join(RES, f"submission_{stamp}.csv"), "w", newline="") as f:
            w = csv.writer(f); w.writerow(["id", "program"])
            for pid in sorted(rows): w.writerow([pid, json.dumps(rows[pid], separators=(",", ":"))])
        with open(os.path.join(RES, "incumbent.json"), "w") as f:
            json.dump({"total_instructions": new_total, "source": "cse_pass over 541836",
                       "per_puzzle": {k: len(v) for k, v in rows.items()},
                       "verified": "python verifier verify_submission, 1000/1000"}, f)
        print("incumbent updated + verified, total", new_total)

if __name__ == "__main__":
    main()
