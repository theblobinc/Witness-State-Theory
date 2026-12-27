"""Orchestrated optimizer: try solver2 reconstruction on every scored puzzle in
parallel; replace an incumbent program ONLY with a verified shorter one.
Usage: python3 optimize_all.py <data_dir> <incumbent_csv> <out_dir> [workers] [depth] [only_ids_file]
Writes out_dir/optimized_report.json and (on any improvement) out_dir/submission_new.csv.
"""
import csv, json, os, sys, time
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from solver2 import solve_puzzle2
from verifier import verify_program, Invalid

PUZZLES = {}
INCUMBENT = {}

def work(pid):
    st, tg, lim = PUZZLES[pid]
    cur = INCUMBENT[pid]
    t0 = time.time()
    try:
        prog = solve_puzzle2(st, tg, lim, depth=3, do_dce=False, time_budget=90)
    except Exception as e:
        return (pid, None, "exc:" + repr(e)[:80], time.time() - t0)
    if prog is None:
        return (pid, None, "no_solution", time.time() - t0)
    try:
        r = verify_program(st, tg, lim, prog)
    except Invalid as e:
        return (pid, None, "invalid:" + str(e)[:80], time.time() - t0)
    if not r["valid"]:
        return (pid, None, "not_valid", time.time() - t0)
    if len(prog) < len(cur):
        return (pid, prog, "improved", time.time() - t0)
    return (pid, None, "not_shorter:%d>=%d" % (len(prog), len(cur)), time.time() - t0)

def main():
    data_dir, inc_csv, out_dir = sys.argv[1], sys.argv[2], sys.argv[3]
    workers = int(sys.argv[4]) if len(sys.argv) > 4 else 8
    only = None
    if len(sys.argv) > 5:
        only = set(open(sys.argv[5]).read().split())
    with open(os.path.join(data_dir, "puzzles.csv")) as f:
        for row in csv.DictReader(f):
            PUZZLES[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))
    order = []
    with open(inc_csv) as f:
        for row in csv.DictReader(f):
            INCUMBENT[row["id"]] = json.loads(row["program"]); order.append(row["id"])
    ids = [i for i in order if only is None or i in only]
    # biggest incumbents first: most headroom, results stream in early
    ids.sort(key=lambda i: -len(INCUMBENT[i]))
    t0 = time.time()
    improved = {}
    outcomes = {}
    with Pool(workers) as pool:
        for pid, prog, status, dt in pool.imap_unordered(work, ids):
            outcomes[pid] = status
            if prog is not None:
                improved[pid] = prog
                print("IMPROVED", pid, len(INCUMBENT[pid]), "->", len(prog), flush=True)
    total_old = sum(len(INCUMBENT[i]) for i in order)
    total_new = total_old - sum(len(INCUMBENT[i]) - len(p) for i, p in improved.items())
    os.makedirs(out_dir, exist_ok=True)
    report = {"tried": len(ids), "improved": len(improved), "total_old": total_old,
              "total_new_if_merged": total_new, "wall_s": round(time.time() - t0, 1),
              "outcomes_sample": dict(list(outcomes.items())[:20])}
    with open(os.path.join(out_dir, "optimized_report.json"), "w") as f:
        json.dump(report, f, indent=1)
    if improved:
        with open(os.path.join(out_dir, "submission_new.csv"), "w", newline="") as f:
            w = csv.writer(f); w.writerow(["id", "program"])
            for pid in order:
                w.writerow([pid, json.dumps(improved.get(pid, INCUMBENT[pid]))])
        with open(os.path.join(out_dir, "improved_programs.json"), "w") as f:
            json.dump(improved, f)
    print("DONE", json.dumps(report))

if __name__ == "__main__":
    main()
