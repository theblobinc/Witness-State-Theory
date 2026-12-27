import os, sys, json, hashlib, subprocess, math, gzip
from collections import Counter
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, LAB + "/src")
from collatz_witness import trajectory, LOG2_3
LO, HI = 3, 9999
os.makedirs(LAB + "/data", exist_ok=True)
rows = []
hist = Counter()
fd_max, fd_arg = -1, None
steps_max, steps_arg = -1, None
nondesc_max, nondesc_arg = -1, None
maxprefix_overall, maxprefix_arg = 0.0, None
any_prefix_above = 0
final_avgs = []
all_terminal = True
for n in range(LO, HI + 1, 2):
    tr = trajectory(n)
    if not tr["terminal"]:
        all_terminal = False
    w = tr["witness_sequence"]
    hist.update(w)
    fd = tr["first_descent_step"]
    fd = fd if isinstance(fd, int) else None
    if fd and fd > fd_max: fd_max, fd_arg = fd, n
    if tr["steps"] > steps_max: steps_max, steps_arg = tr["steps"], n
    nd = (fd - 1) if fd else tr["steps"]
    if nd > nondesc_max: nondesc_max, nondesc_arg = nd, n
    avgs = tr["averages"]
    mp = max(avgs) if avgs else 0.0
    if mp > maxprefix_overall: maxprefix_overall, maxprefix_arg = mp, n
    if mp > LOG2_3: any_prefix_above += 1
    fa = avgs[-1] if avgs else 0.0
    final_avgs.append(fa)
    rows.append({"n": n, "steps": tr["steps"], "A": tr["A_values"][-1] if tr["A_values"] else 0,
                 "avg_final": round(fa, 6), "first_descent": fd,
                 "max_prefix_avg": round(mp, 6), "witness": ",".join(map(str, w))})
ds_path = LAB + "/data/census_001_odd_3_9999.jsonl.gz"
with gzip.open(ds_path, "wt") as f:
    for r in rows: f.write(json.dumps(r) + "\n")
eng_hash = hashlib.sha256(open(LAB + "/src/collatz_witness.py", "rb").read()).hexdigest()[:16]
ds_hash = hashlib.sha256(open(ds_path, "rb").read()).hexdigest()[:16]
summary = {
  "census_id": "census_001", "range_odd": [LO, HI], "count": len(rows),
  "all_terminal": all_terminal, "log2_3": LOG2_3,
  "engine_sha256_16": eng_hash, "dataset": "data/census_001_odd_3_9999.jsonl.gz",
  "dataset_sha256_16": ds_hash,
  "steps_mean": round(sum(r["steps"] for r in rows) / len(rows), 4),
  "steps_max": steps_max, "steps_argmax": steps_arg,
  "first_descent_max": fd_max, "first_descent_argmax": fd_arg,
  "longest_nondescending_prefix": nondesc_max, "nondesc_argmax": nondesc_arg,
  "final_avg_mean": round(sum(final_avgs) / len(final_avgs), 4),
  "final_avg_min": round(min(final_avgs), 4), "final_avg_max": round(max(final_avgs), 4),
  "final_avg_below_threshold_count": sum(1 for a in final_avgs if a < LOG2_3),
  "any_prefix_avg_above_threshold_count": any_prefix_above,
  "max_prefix_avg_overall": round(maxprefix_overall, 4), "max_prefix_argmax": maxprefix_arg,
  "witness_value_histogram": {str(k): hist[k] for k in sorted(hist)},
  "note": "Computational evidence only; not a proof. Accelerated odd-only map.",
}
with open(LAB + "/data/census_001_summary.json", "w") as f:
    json.dump(summary, f, indent=1)
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip()
with open(LAB + "/STATE.md", "a") as f:
    f.write("\n## Census 001 receipt (2026-12-20, run 2)\n")
    f.write(f"- census_001 odd {LO}..{HI}: count={len(rows)} all_terminal={all_terminal}\n")
    f.write(f"- steps_max={steps_max} at n={steps_arg}; first_descent_max={fd_max} at n={fd_arg}\n")
    f.write(f"- longest_nondescending_prefix={nondesc_max} at n={nondesc_arg}\n")
    f.write(f"- final_avg mean={summary['final_avg_mean']} min={summary['final_avg_min']} max={summary['final_avg_max']}; below log2(3): {summary['final_avg_below_threshold_count']}/{len(rows)}\n")
    f.write(f"- any prefix avg above log2(3): {any_prefix_above}/{len(rows)}; max prefix avg {summary['max_prefix_avg_overall']} at n={maxprefix_arg}\n")
    f.write(f"- dataset {summary['dataset']} sha256_16={ds_hash}; engine sha256_16={eng_hash}\n")
    f.write(f"- du_math: {du}\n- Stage 1 census: FIRST RANGE COMPLETE; widening queued.\n")
print(json.dumps(summary))
print("DU_MATH_MB", du)
print("CENSUS_RC 0")
