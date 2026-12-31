#!/usr/bin/env python3
"""Density-route probe 1 driver (prod3). Compiles qmin_kernel.c into a
node-local build dir (the recurrence share is mounted noexec), runs 20
shards of 5,000,000 odd starts in parallel (odd starts 1..199,999,999 =
100,000,000 starts), aggregates the counts, and writes results.json /
results.txt into the share work dir. Writes DONE marker at the end."""
import json, os, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor

SHARE = "/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/density-route-20261231"
BUILD = "/tmp/qmin-build-density-route"
os.makedirs(BUILD, exist_ok=True)
binpath = os.path.join(BUILD, "qmin_kernel")
src = os.path.join(SHARE, "qmin_kernel.c")
r = subprocess.run(["/usr/bin/gcc", "-O3", "-o", binpath, src, "-lm"],
                   capture_output=True, text=True)
if r.returncode != 0:
    open(os.path.join(SHARE, "driver.log"), "w").write("COMPILE FAIL\n" + r.stderr)
    sys.exit(1)

NSHARD = 20
PER = 5_000_000  # odd starts per shard

def run_shard(i):
    lo = 2 * (i * PER) + 1
    hi = lo + 2 * PER - 2
    out = subprocess.run([binpath, str(lo), str(hi)],
                         capture_output=True, text=True)
    if out.returncode != 0:
        raise RuntimeError("shard %d rc %d: %s" % (i, out.returncode, out.stderr[:300]))
    return json.loads(out.stdout.strip())

t0 = time.time()
with ThreadPoolExecutor(max_workers=NSHARD) as ex:
    parts = list(ex.map(run_shard, range(NSHARD)))
wall = time.time() - t0

LAD = [1, 10, 100, 1000, 10000, 100000, 1000000]
agg = {"lo": 1, "hi": 199_999_999, "starts": 0,
       "full_ge": [0] * 7, "trunc_ge": [0] * 7, "fast": 0,
       "not_converged": 0, "overflow_aborts": 0, "max_tau": 0,
       "wall_seconds": round(wall, 3), "shards": parts}
for p in parts:
    agg["starts"] += p["starts"]
    for i in range(7):
        agg["full_ge"][i] += p["full_ge"][i]
        agg["trunc_ge"][i] += p["trunc_ge"][i]
    agg["fast"] += p["fast"]
    agg["not_converged"] += p["not_converged"]
    agg["overflow_aborts"] += p["overflow_aborts"]
    agg["max_tau"] = max(agg["max_tau"], p["max_tau"])

with open(os.path.join(SHARE, "results.json"), "w") as f:
    json.dump(agg, f, indent=1)

N = agg["starts"]
lines = []
lines.append("Density-route probe 1 — empirical orbit-minimum densities (prod3, qmin_kernel)")
lines.append("Range: odd starts %d..%d step 2; starts counted: %d" % (agg["lo"], agg["hi"], N))
lines.append("All starts reached 1 within the step cap unless noted: not_converged=%d overflow_aborts=%d"
             % (agg["not_converged"], agg["overflow_aborts"]))
lines.append("max_tau (ordinary steps to 1) = %d" % agg["max_tau"])
lines.append("starts with tau <= (523/50) ln n: %d  fraction %.6f" % (agg["fast"], agg["fast"] / N))
lines.append("")
lines.append("M        full-min>=M count   fraction      trunc-min>=M count   fraction")
for i, M in enumerate(LAD):
    lines.append("%-8d %-19d %-13.6f %-19d %.6f" % (
        M, agg["full_ge"][i], agg["full_ge"][i] / N,
        agg["trunc_ge"][i], agg["trunc_ge"][i] / N))
lines.append("")
lines.append("full-min = min over the whole orbit; trunc-min = min over the first "
             "floor((523/50) ln n) ordinary steps (Mazur log-time window).")
lines.append("Wall time (20 shards parallel): %.3f s" % wall)
txt = "\n".join(lines) + "\n"
with open(os.path.join(SHARE, "results.txt"), "w") as f:
    f.write(txt)
open(os.path.join(SHARE, "DONE"), "w").write("done\n")
print(txt)
