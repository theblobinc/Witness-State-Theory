import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_051_exclusion_growth", "date": "2026-12-20", "run": 50}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, analyze, trajectory

tot = {"trajectories": 0, "prefix_steps": 0, "crossing_steps": 0,
       "exclusion_at_crossing": 0, "exclusion_descent": 0,
       "survival_at_crossing": 0, "mono_R_checks": 0, "mono_R_violations": 0}
for n in range(3, 1000, 2):
    w = witness_of(n, 12)
    traj = trajectory(n, len(w))
    A = 0; S = 0; prevR = None
    tot["trajectories"] += 1
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        aj = analyze(tuple(w[:j]))
        Rj = aj["R_genuine"]
        tot["prefix_steps"] += 1
        if prevR is not None:
            tot["mono_R_checks"] += 1
            if Rj < prevR:
                tot["mono_R_violations"] += 1
        prevR = Rj
        if 2 ** A > 3 ** j:
            tot["crossing_steps"] += 1
            b = S // (2 ** A - 3 ** j)
            if b < Rj:
                tot["exclusion_at_crossing"] += 1
                # L0/L2 content: exclusion at a crossing forces descent at j
                assert traj[j] < n, (n, w, j, b, aj)
                tot["exclusion_descent"] += 1
            else:
                tot["survival_at_crossing"] += 1
assert tot["mono_R_violations"] == 0, tot
assert tot["exclusion_at_crossing"] == tot["exclusion_descent"], tot

out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 12", **tot},
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: R(W_k) stepwise monotone on every sampled prefix chain (0 violations); at every sampled crossing step, the exclusion case b_j < R always coincided with descent at step j"}
open(os.path.join(LAB, "data", "exclusion_growth_051_summary.json"), "w").write(json.dumps(out, indent=1))
summary["crossing_steps"] = tot["crossing_steps"]
summary["exclusion_at_crossing"] = tot["exclusion_at_crossing"]
summary["mono_R_checks"] = tot["mono_R_checks"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block051.txt", os.path.join(lean_dir, "block051.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "rnd_persistence050" in src, "050 missing"
assert "exclusion_growth051" not in src, "051 already present"
blocks = open(os.path.join(lean_dir, "block051.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work051.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work051.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_051_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_051_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 051 receipt (2026-12-20, run 50, campaign sections 5/8/9 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- Repeated crossing exclusion forces realizer growth (sections 5/8/9):")
    lines.append("  excluded_bound_below_rnd051 (L0: one excluded")
    lines.append("  bound is below every non-descending realizer),")
    lines.append("  exclusion_persists_forward051 (L1: monotone")
    lines.append("  transport of an exclusion bound to all later")
    lines.append("  prefixes), exclusion_growth051 (L2: unbounded")
    lines.append("  exclusion bounds force Rseq unbounded),")
    lines.append("  exclusion_growth_rnd051 (L3: unboundedness")
    lines.append("  transfers to any dominating Rnd sequence),")
    lines.append("  exclusion_growth_combined051 (L4: combined).")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/exclusion_growth_051_summary.json):")
    lines.append("  over odd n in [3,999] to length 12: crossing steps: " + str(tot["crossing_steps"]) + "; exclusion at a crossing step: " + str(tot["exclusion_at_crossing"]) + " (descent at that step in all of them); survival at a crossing step: " + str(tot["survival_at_crossing"]) + "; R stepwise-monotone checks: " + str(tot["mono_R_checks"]) + ", violations: " + str(tot["mono_R_violations"]) + ".")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: L2-L4 are conditional on the")
    lines.append("  exclusion bounds being unbounded along the")
    lines.append("  family; they do not show crossings keep")
    lines.append("  occurring or that exclusion bounds grow along")
    lines.append("  any concrete family. Section 10 tau hard")
    lines.append("  direction, 029 inverse existence, Stage 3")
    lines.append("  uniform bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_051_summary.json; block lean/block051.txt;")
    lines.append("  driver at math root collatz_lean47.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 50): Lean 051, repeated exclusion forces realizer growth\n")
            f.write("Lean 051 iterates the Lean 050 exclusion over a\n")
            f.write("family of prefixes. One excluded bound lies below\n")
            f.write("every non-descending realizer at that prefix (L0)\n")
            f.write("and, by stepwise monotonicity of R, below R at\n")
            f.write("every later prefix (L1). If exclusion bounds are\n")
            f.write("unbounded along the family, the lower-witness\n")
            f.write("sequence is unbounded (L2), and so is any\n")
            f.write("dominating R_nd sequence (L3); L4 combines both.\n")
            f.write("Sampled counts are in\n")
            f.write("data/exclusion_growth_051_summary.json. The\n")
            f.write("hypothesis -- unbounded exclusion bounds along a\n")
            f.write("concrete non-descending family -- is exactly the\n")
            f.write("open Stage 3 uniform bound; not a proof of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "crossing_steps": tot["crossing_steps"], "excl": tot["exclusion_at_crossing"], "excl_desc": tot["exclusion_descent"], "mono_checks": tot["mono_R_checks"], "tail": summary["compile_output_tail"][-900:]}))
