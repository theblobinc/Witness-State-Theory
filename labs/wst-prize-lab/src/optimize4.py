"""Portfolio optimizer (config E): per puzzle try solver3 and solver4
(base_max 12 and 20), keep the shortest VERIFIED program; replace incumbent
only on strict improvement. Usage:
python3 optimize4.py <data_dir> <incumbent_csv> <out_dir> [workers] [budget_s]
"""
import csv, json, os, sys, time
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from solver3 import solve_puzzle3
from solver4 import solve_puzzle4
from verifier import verify_program, Invalid

PUZZLES = {}
INCUMBENT = {}
BUDGET = 30

def work(pid):
    st, tg, lim = PUZZLES[pid]
    cur = INCUMBENT[pid]
    t0 = time.time()
    best, best_src = None, None
    import os as _os
    _cfgs = _os.environ.get("CONFIGS", "s3,s4b12,s4b20").split(",")
    _all = (("s3", lambda: solve_puzzle3(st, tg, lim, time_budget=BUDGET)),
                     ("s4b12", lambda: solve_puzzle4(st, tg, lim, time_budget=BUDGET, base_max=12)),
                     ("s4b20", lambda: solve_puzzle4(st, tg, lim, time_budget=BUDGET, base_max=20)))
    for name, fn in [c for c in _all if c[0] in _cfgs]:
        # only spend extra configs while they can plausibly beat the best so far
        if best is not None and name == "s4b20" and len(best) < 60:
            continue
        try:
            prog = fn()
        except Exception:
            prog = None
        if prog is None: continue
        try:
            r = verify_program(st, tg, lim, prog)
        except Invalid:
            continue
        if r["valid"] and (best is None or len(prog) < len(best)):
            best, best_src = prog, name
    dt = time.time() - t0
    if best is not None and len(best) < len(cur):
        return (pid, best, best_src, dt)
    return (pid, None, best_src, dt)

def main():
    global BUDGET
    data_dir, inc_csv, out_dir = sys.argv[1], sys.argv[2], sys.argv[3]
    workers = int(sys.argv[4]) if len(sys.argv) > 4 else 4
    if len(sys.argv) > 5: BUDGET = int(sys.argv[5])
    with open(os.path.join(data_dir, "puzzles.csv")) as f:
        for row in csv.DictReader(f):
            PUZZLES[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))
    order = []
    with open(inc_csv) as f:
        for row in csv.DictReader(f):
            INCUMBENT[row["id"]] = json.loads(row["program"]); order.append(row["id"])
    ids = sorted(order, key=lambda i: -len(INCUMBENT[i]))
    t0 = time.time()
    improved, src_count = {}, {}
    with Pool(workers) as pool:
        for pid, prog, src, dt in pool.imap_unordered(work, ids):
            if prog is not None:
                improved[pid] = prog; src_count[src] = src_count.get(src, 0) + 1
                print("IMPROVED", pid, len(INCUMBENT[pid]), "->", len(prog), src, flush=True)
    total_old = sum(len(INCUMBENT[i]) for i in order)
    total_new = total_old - sum(len(INCUMBENT[i]) - len(p) for i, p in improved.items())
    os.makedirs(out_dir, exist_ok=True)
    report = {"tried": len(ids), "improved": len(improved), "total_old": total_old,
              "total_new_if_merged": total_new, "wall_s": round(time.time() - t0, 1),
              "improved_by": src_count, "budget_s": BUDGET}
    with open(os.path.join(out_dir, "optimized_report.json"), "w") as f:
        json.dump(report, f, indent=1)
    if improved:
        with open(os.path.join(out_dir, "improved_programs.json"), "w") as f:
            json.dump(improved, f)
    print("DONE", json.dumps(report))

if __name__ == "__main__":
    main()
