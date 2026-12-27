import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_048_first_crossing_dichotomy", "date": "2026-12-20", "run": 47}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of

def scan(w, n0=None):
    A = 0; S = 0
    c = {"crossing_steps": 0, "dichotomy_checks": 0, "first_crossing": None,
         "first_crossing_descent": None, "first_crossing_bound": None}
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        D = 2 ** A; P = 3 ** j
        if D > P:
            c["crossing_steps"] += 1
            b = S // (D - P)
            if n0 is not None:
                nj = (P * n0 + S) // D
                assert D * nj == P * n0 + S
                # L0/L1/L2 dichotomy at this crossing step
                assert (nj < n0) == (S < n0 * (D - P)), (w, j, n0)
                assert (nj < n0) == (b < n0), (w, j, n0)
                assert (n0 <= nj) == (n0 <= b), (w, j, n0)
                c["dichotomy_checks"] += 1
                if c["first_crossing"] is None:
                    c["first_crossing"] = j
                    c["first_crossing_descent"] = bool(nj < n0)
                    c["first_crossing_bound"] = b
    return c

tot = {"trajectories": 0, "crossing_steps": 0, "dichotomy_checks": 0,
       "with_crossing": 0, "first_crossing_descent": 0,
       "first_crossing_nondescent": 0}
for n in range(3, 1000, 2):
    w = witness_of(n, 12)
    c = scan(w, n0=n)
    tot["trajectories"] += 1
    tot["crossing_steps"] += c["crossing_steps"]
    tot["dichotomy_checks"] += c["dichotomy_checks"]
    if c["first_crossing"] is not None:
        tot["with_crossing"] += 1
        if c["first_crossing_descent"]:
            tot["first_crossing_descent"] += 1
        else:
            tot["first_crossing_nondescent"] += 1

fams = {"ones": (1,), "1,2": (1, 2), "2,1": (2, 1), "1,1,2": (1, 1, 2),
        "1,2,1": (1, 2, 1), "1,1,1,2": (1, 1, 1, 2), "1,3": (1, 3), "1,1,3": (1, 1, 3)}
table = {}
for name, blk in fams.items():
    w = blk * 4
    c = scan(w)
    table[name] = {"k": len(w), "first_crossing": c["first_crossing"],
                   "crossing_steps": c["crossing_steps"]}

out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 12", **tot},
       "families_x4": table, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: at every crossing step of every sampled trajectory the L0/L1/L2 dichotomy (descent iff S < n*(D-P) iff fresh bound < n; non-descent iff n <= fresh bound) holds exactly; first-crossing descent/nondescent counts recorded separately"}
open(os.path.join(LAB, "data", "crossing_dichotomy_048_summary.json"), "w").write(json.dumps(out, indent=1))
summary["dichotomy_checks"] = tot["dichotomy_checks"]
summary["first_crossing_descent"] = tot["first_crossing_descent"]
summary["first_crossing_nondescent"] = tot["first_crossing_nondescent"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block048.txt", os.path.join(lean_dir, "block048.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "nd_bound047" in src, "047 missing"
assert "crossing_dichotomy048" not in src, "048 already present"
blocks = open(os.path.join(lean_dir, "block048.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work048.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work048.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_048_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_048_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 048 receipt (2026-12-20, run 47, campaign sections 8/9/10 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- First-crossing descent dichotomy (sections 8/9/10):")
    lines.append("  descent_iff048 (L0: at a crossing step, descent")
    lines.append("  iff S j < n*(D j - P j)), descent_iff_bound048")
    lines.append("  (L1: descent iff fresh bound b j < n),")
    lines.append("  nondescent_iff_bound048 (L2: non-descent iff")
    lines.append("  n <= b j), dual_survives048 (L3: lower witness")
    lines.append("  survives a dropping crossing step, U strictly")
    lines.append("  shrinks), dual_excludes048 (L4: b j < R <= n")
    lines.append("  forces descent at the step),")
    lines.append("  crossing_dichotomy048 (L5: exactly one case).")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/crossing_dichotomy_048_summary.json):")
    lines.append("  over odd n in [3,999] to length 12: dichotomy")
    lines.append("  checks at crossing steps: " + str(tot["dichotomy_checks"]) + " (all exact); trajectories with a crossing step: " + str(tot["with_crossing"]) + "/" + str(tot["trajectories"]) + "; descent at FIRST crossing: " + str(tot["first_crossing_descent"]) + "; non-descent at first crossing: " + str(tot["first_crossing_nondescent"]) + "; 8 periodic families at 4 repetitions.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: the dichotomy is exact AT a crossing")
    lines.append("  step; it does not show a crossing step must occur")
    lines.append("  along an arbitrary non-descending prefix, and the")
    lines.append("  sampled first-crossing behaviour is evidence, not")
    lines.append("  the tau_W = tau_D theorem. Section 10 tau hard")
    lines.append("  direction, 029 inverse existence, Stage 3 uniform")
    lines.append("  bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_048_summary.json; block lean/block048.txt;")
    lines.append("  driver at math root collatz_lean44.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 47): Lean 048, first-crossing dichotomy\n")
            f.write("Lean 048 makes the crossing step exact: given the\n")
            f.write("trajectory identity at a crossing step j, descent\n")
            f.write("at j holds iff S_j < n*(D_j - P_j) (L0), iff the\n")
            f.write("fresh bound b_j = S_j/(D_j - P_j) lies below n\n")
            f.write("(L1); non-descent holds iff n <= b_j (L2). In\n")
            f.write("dual-bound form: a non-descending realizer above\n")
            f.write("the lower witness R survives a dropping crossing\n")
            f.write("step with U strictly shrinking (L3), while\n")
            f.write("b_j < R forces descent for every realizer at or\n")
            f.write("above R (L4); L5 states the dichotomy. Sampled\n")
            f.write("first-crossing counts are recorded in\n")
            f.write("data/crossing_dichotomy_048_summary.json. Why the\n")
            f.write("first crossing should always land in the descent\n")
            f.write("case remains the open tau hard direction.\n")

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "dich": tot["dichotomy_checks"], "fc_desc": tot["first_crossing_descent"], "fc_nd": tot["first_crossing_nondescent"], "tail": summary["compile_output_tail"][-900:]}))
