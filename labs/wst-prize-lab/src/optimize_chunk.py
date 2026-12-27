"""Chunked incremental portfolio optimizer (config E).

Unlike optimize4.py (writes output only at the very end, so a killed session
loses every improvement), this writes improved_programs.json ATOMICALLY after
EVERY improved puzzle and appends each finished id to done.txt, so any
interruption keeps all progress and a rerun resumes where it stopped.

Usage: python3 optimize_chunk.py <data_dir> <incumbent_csv> <out_dir>
       <ids_file> [workers] [budget_s]
Env CONFIGS: comma list of s3,s4b12,s4b20 (default s4b12,s4b20).
"""
import csv, json, os, sys, time
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from solver3 import solve_puzzle3
from solver4 import solve_puzzle4
from solver5 import solve_puzzle5
from verifier import verify_program, Invalid

PUZZLES = {}
INCUMBENT = {}
BUDGET = 25

def work(pid):
    st, tg, lim = PUZZLES[pid]
    cur = INCUMBENT[pid]
    best, best_src = None, None
    cfgs = os.environ.get("CONFIGS", "s4b12,s4b20").split(",")
    allc = (("s3", lambda: solve_puzzle3(st, tg, lim, time_budget=BUDGET)),
            ("s4b12", lambda: solve_puzzle4(st, tg, lim, time_budget=BUDGET, base_max=12)),
            ("s4b20", lambda: solve_puzzle4(st, tg, lim, time_budget=BUDGET, base_max=20)),
            ("s5", lambda: solve_puzzle5(st, tg, lim, time_budget=BUDGET,
                                         seed=int(pid[-4:]))))
    for name, fn in [c for c in allc if c[0] in cfgs]:
        if best is not None and name == "s4b20" and len(best) < 60:
            continue
        try:
            prog = fn()
        except Exception:
            prog = None
        if prog is None:
            continue
        try:
            r = verify_program(st, tg, lim, prog)
        except Invalid:
            continue
        if r["valid"] and (best is None or len(prog) < len(best)):
            best, best_src = prog, name
    if best is not None and len(best) < len(cur):
        return (pid, best, best_src)
    return (pid, None, best_src)

def main():
    global BUDGET
    data_dir, inc_csv, out_dir, ids_file = sys.argv[1:5]
    workers = int(sys.argv[5]) if len(sys.argv) > 5 else 3
    if len(sys.argv) > 6:
        BUDGET = int(sys.argv[6])
    with open(os.path.join(data_dir, "puzzles.csv")) as f:
        for row in csv.DictReader(f):
            PUZZLES[row["id"]] = (json.loads(row["starting_values"]),
                                  json.loads(row["targets"]), int(row["value_limit"]))
    with open(inc_csv) as f:
        for row in csv.DictReader(f):
            INCUMBENT[row["id"]] = json.loads(row["program"])
    os.makedirs(out_dir, exist_ok=True)
    imp_path = os.path.join(out_dir, "improved_programs.json")
    done_path = os.path.join(out_dir, "done.txt")
    improved = {}
    if os.path.exists(imp_path):
        with open(imp_path) as f:
            improved = json.load(f)
    done = set()
    if os.path.exists(done_path):
        done = set(open(done_path).read().split())
    ids = [i for i in open(ids_file).read().split() if i not in done]
    ids.sort(key=lambda i: -len(INCUMBENT[i]))
    print(f"CHUNK start: {len(ids)} to do, {len(done)} done, {len(improved)} improved so far", flush=True)
    t0 = time.time()
    saved0 = sum(len(INCUMBENT[i]) - len(p) for i, p in improved.items())
    with Pool(workers) as pool:
        for pid, prog, src in pool.imap_unordered(work, ids):
            if prog is not None and (pid not in improved or len(prog) < len(improved[pid])):
                improved[pid] = prog
                tmp = imp_path + ".tmp"
                with open(tmp, "w") as f:
                    json.dump(improved, f)
                os.replace(tmp, imp_path)
                print("IMPROVED", pid, len(INCUMBENT[pid]), "->", len(prog), src, flush=True)
            with open(done_path, "a") as f:
                f.write(pid + "\n")
    saved = sum(len(INCUMBENT[i]) - len(p) for i, p in improved.items())
    print(f"CHUNK DONE tried={len(ids)} improved_total={len(improved)} saved_total={saved} saved_this_chunk={saved-saved0} wall={round(time.time()-t0,1)}s", flush=True)

if __name__ == "__main__":
    main()
