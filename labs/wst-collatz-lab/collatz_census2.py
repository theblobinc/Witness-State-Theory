#!/usr/bin/env python3
"""Census 002: odd n 3..99999. Dataset + summary; appends receipt to lab STATE.md."""
import sys, os, json, gzip, hashlib, math, collections, datetime, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
from collatz_witness import trajectory

LOG2_3 = math.log2(3)
LO, HI = 3, 99999
rows = []
hist = collections.Counter()
steps_list, fd_list, nondesc_list, final_avgs = [], [], [], []
all_terminal = True
below_final = 0
prefix_above = 0
max_prefix_avg, max_prefix_n = 0.0, None
steps_max, steps_max_n = 0, None
fd_max, fd_max_n = 0, None
nondesc_max, nondesc_max_n = 0, None

for n in range(LO, HI + 1, 2):
    tr = trajectory(n)
    wits = list(tr["witness_sequence"])
    vals = [s.n for s in tr["states"]]
    A = 0
    run_max_avg = 0.0
    nondesc = 0
    for i, a in enumerate(wits, 1):
        A += a
        hist[a] += 1
        avg = A / i
        if avg > run_max_avg:
            run_max_avg = avg
        if vals[i] >= n:
            nondesc = i
    steps = len(wits)
    fd_raw = tr["first_descent_step"]
    fd = fd_raw if isinstance(fd_raw, int) else None
    fa = (sum(wits) / steps) if steps else 0.0
    steps_list.append(steps); fd_list.append(fd if fd is not None else -1)
    nondesc_list.append(nondesc); final_avgs.append(fa)
    if steps > steps_max: steps_max, steps_max_n = steps, n
    if fd is not None and fd > fd_max: fd_max, fd_max_n = fd, n
    if nondesc > nondesc_max: nondesc_max, nondesc_max_n = nondesc, n
    if fa < LOG2_3: below_final += 1
    if run_max_avg > LOG2_3: prefix_above += 1
    if run_max_avg > max_prefix_avg: max_prefix_avg, max_prefix_n = run_max_avg, n
    if not tr["terminal"]: all_terminal = False
    rows.append({"n": n, "steps": steps, "first_descent": fd, "nondesc_prefix": nondesc,
                 "final_avg": round(fa, 6), "max_prefix_avg": round(run_max_avg, 6),
                 "witnesses": wits})

os.makedirs(os.path.join(LAB, "data"), exist_ok=True)
ds_path = os.path.join(LAB, "data", "census_002_odd_3_99999.jsonl.gz")
with gzip.open(ds_path, "wt") as f:
    for r in rows:
        f.write(json.dumps(r) + "\n")
sha = hashlib.sha256(open(ds_path, "rb").read()).hexdigest()[:16]
cnt = len(rows)
eng_sha = hashlib.sha256(open(os.path.join(LAB, "src", "collatz_witness.py"), "rb").read()).hexdigest()[:16]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=60).stdout.split()[0]
except Exception:
    du = "unknown"
summary = {
    "census": "002", "range": [LO, HI], "count": cnt, "all_terminal": all_terminal,
    "steps_mean": round(sum(steps_list) / cnt, 4), "steps_max": steps_max, "steps_max_n": steps_max_n,
    "first_descent_max": fd_max, "first_descent_max_n": fd_max_n,
    "nondesc_max": nondesc_max, "nondesc_max_n": nondesc_max_n,
    "final_avg_mean": round(sum(final_avgs) / cnt, 4), "final_avg_min": round(min(final_avgs), 4),
    "final_avg_max": round(max(final_avgs), 4), "final_avg_below_log2_3": below_final,
    "prefix_above_log2_3_count": prefix_above, "max_prefix_avg": round(max_prefix_avg, 4), "max_prefix_avg_n": max_prefix_n,
    "witness_hist": {str(k): hist[k] for k in sorted(hist)},
    "dataset": "data/census_002_odd_3_99999.jsonl.gz", "dataset_sha256_16": sha,
    "engine_sha256_16": eng_sha, "du_math_mb": du,
    "note": "Computational evidence only, not a proof.",
}
with open(os.path.join(LAB, "data", "census_002_summary.json"), "w") as f:
    json.dump(summary, f, indent=1)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write("\n## Census 002 receipt (2026-12-20, run 3)\n")
    f.write(f"- census_002 odd {LO}..{HI}: count={cnt} all_terminal={all_terminal}\n")
    f.write(f"- steps_mean={summary['steps_mean']} steps_max={steps_max} at n={steps_max_n}; first_descent_max={fd_max} at n={fd_max_n}\n")
    f.write(f"- longest_nondescending_prefix={nondesc_max} at n={nondesc_max_n}\n")
    f.write(f"- final_avg mean={summary['final_avg_mean']} min={summary['final_avg_min']} max={summary['final_avg_max']}; below log2(3): {below_final}/{cnt}\n")
    f.write(f"- any prefix avg above log2(3): {prefix_above}/{cnt}; max prefix avg {summary['max_prefix_avg']} at n={max_prefix_n}\n")
    f.write(f"- dataset data/census_002_odd_3_99999.jsonl.gz sha256_16={sha}; engine sha256_16={eng_sha}\n")
    f.write(f"- du_math: {du} MB (/datastore2/xavi-wg/math, limit 50 GB)\n")
    f.write("- Stage 1 census: SECOND RANGE COMPLETE; Stage 2 admissibility opens next run.\n")
    f.write("- duo_* usage: none this run; rotating-modulus assessment carries to Stage 2 (prefix residue classes are its natural fit).\n")
print(json.dumps(summary))
