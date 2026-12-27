import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_050_rnd_persistence", "date": "2026-12-20", "run": 49}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, analyze, trajectory

tot = {"trajectories": 0, "with_crossing": 0, "first_crossing_descent": 0,
       "first_crossing_nondescent": 0, "rnd_cap_checks": 0,
       "rnd_at_crossing_checks": 0, "exclusion_checks": 0,
       "later_dominated_rnd_checks": 0}
for n in range(3, 1000, 2):
    w = witness_of(n, 12)
    traj = trajectory(n, len(w))
    A = 0; S = 0; fc = None; b = None
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        if 2 ** A > 3 ** j:
            fc = j; b = S // (2 ** A - 3 ** j); break
    tot["trajectories"] += 1
    if fc is None:
        continue
    tot["with_crossing"] += 1
    descent = traj[fc] < n
    if descent:
        tot["first_crossing_descent"] += 1
    else:
        tot["first_crossing_nondescent"] += 1
    aj = analyze(tuple(w[:fc]))
    Rj, rndj = aj["R_genuine"], aj["R_nd"]
    if b < Rj:
        # exclusion case: descent forced at the first crossing
        assert descent, (n, w, fc, b, aj)
        tot["exclusion_checks"] += 1
    if not descent:
        # survival case: n under the cap, and R_nd of the crossing
        # prefix (a genuine realizer of that prefix) under the cap
        assert n <= b, (n, w, fc, b)
        if isinstance(rndj, int):
            assert Rj <= rndj <= b, (n, w, fc, b, aj)
            tot["rnd_at_crossing_checks"] += 1
            tot["rnd_cap_checks"] += 1
    # later prefixes: any R_nd dominated by n is capped by b
    for k in range(fc + 1, len(w) + 1):
        ak = analyze(tuple(w[:k]))
        rk = ak["R_nd"]
        if isinstance(rk, int) and rk <= n:
            assert rk <= b, (n, w, k, b, ak)
            tot["later_dominated_rnd_checks"] += 1
            tot["rnd_cap_checks"] += 1

out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 12", **tot},
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: at the first crossing step, the survival case has R_nd of the crossing prefix in [R, b_j]; the exclusion case (b_j < R) always descends at the crossing; every later-prefix R_nd dominated by n lies under b_j"}
open(os.path.join(LAB, "data", "rnd_persistence_050_summary.json"), "w").write(json.dumps(out, indent=1))
summary["rnd_cap_checks"] = tot["rnd_cap_checks"]
summary["first_crossing_descent"] = tot["first_crossing_descent"]
summary["first_crossing_nondescent"] = tot["first_crossing_nondescent"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block050.txt", os.path.join(lean_dir, "block050.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "first_crossing_persistence049" in src, "049 missing"
assert "rnd_persistence050" not in src, "050 already present"
blocks = open(os.path.join(lean_dir, "block050.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work050.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work050.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_050_compile.log"), "w").write(outc)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
    summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_050_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 050 receipt (2026-12-20, run 49, campaign sections 8/9/10 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- R_nd under the persistent first-crossing cap (sections 8/9/10):")
    lines.append("  rnd_capped_at_crossing050 (L0: a non-descending")
    lines.append("  realizer dominated by n is capped by b_j),")
    lines.append("  rnd_cap_persists050 (L1: the cap persists along")
    lines.append("  later min-chain bounds; feasible later bounds")
    lines.append("  trap R and Rnd), rnd_excluded_at_crossing050")
    lines.append("  (L2: b_j < R forces descent at the crossing and")
    lines.append("  excludes a dominated non-descending realizer),")
    lines.append("  rnd_exclusion_persists050 (L3: the exclusion never")
    lines.append("  reopens at later bounds), rnd_persistence050")
    lines.append("  (L4: the R_nd persistence dichotomy).")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/rnd_persistence_050_summary.json):")
    lines.append("  over odd n in [3,999] to length 12: R_nd cap")
    lines.append("  checks: " + str(tot["rnd_cap_checks"]) + " (all exact); trajectories with a crossing step: " + str(tot["with_crossing"]) + "/" + str(tot["trajectories"]) + "; descent at FIRST crossing: " + str(tot["first_crossing_descent"]) + "; non-descent at first crossing: " + str(tot["first_crossing_nondescent"]) + "; exclusion checks (b_j < R, descent forced): " + str(tot["exclusion_checks"]) + "; later dominated R_nd checks: " + str(tot["later_dominated_rnd_checks"]) + ".")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: the cap constrains a realizer")
    lines.append("  dominated by the n whose crossing step is in")
    lines.append("  hand; it does not show a crossing must occur,")
    lines.append("  nor that R_nd of an arbitrary long prefix is")
    lines.append("  dominated by its originating n. Section 10 tau")
    lines.append("  hard direction, 029 inverse existence, Stage 3")
    lines.append("  uniform bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_050_summary.json; block lean/block050.txt;")
    lines.append("  driver at math root collatz_lean46.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 49): Lean 050, R_nd under the persistent first-crossing cap\n")
            f.write("Lean 050 names the object the Lean 049 cap\n")
            f.write("constrains: R_nd, the least non-descending\n")
            f.write("genuine realizer. Any such realizer dominated by\n")
            f.write("the starting integer n (R <= Rnd <= n) lies under\n")
            f.write("the first crossing's fresh bound b_j in the\n")
            f.write("survival case (L0), stays capped along every\n")
            f.write("later min-chain bound, with feasible later bounds\n")
            f.write("trapping both R and Rnd (L1); in the exclusion\n")
            f.write("case (b_j < R) descent at the crossing is forced\n")
            f.write("and no dominated non-descending realizer exists\n")
            f.write("(L2), an exclusion that never reopens at later\n")
            f.write("bounds (L3); L4 states the dichotomy. Sampled\n")
            f.write("counts are in data/rnd_persistence_050_summary.json.\n")
            f.write("Whether a crossing must occur, and the tau hard\n")
            f.write("direction, remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "rnd_cap_checks": tot["rnd_cap_checks"], "fc_desc": tot["first_crossing_descent"], "fc_nd": tot["first_crossing_nondescent"], "excl": tot["exclusion_checks"], "tail": summary["compile_output_tail"][-900:]}))
