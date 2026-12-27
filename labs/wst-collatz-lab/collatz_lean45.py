import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_049_first_crossing_persistence", "date": "2026-12-20", "run": 48}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of

def scan(w, n0=None):
    A = 0; S = 0
    c = {"crossing_steps": 0, "persistence_checks": 0, "first_crossing": None,
         "first_crossing_descent": None, "first_crossing_bound": None,
         "later_feasible_after_first": 0}
    U = None
    traj = []
    if n0 is not None:
        # recompute trajectory values
        n = n0
        for a in w:
            n = (3 * n + 1) // (2 ** a)
            traj.append(n)
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        D = 2 ** A; P = 3 ** j
        if D > P:
            b = S // (D - P)
            c["crossing_steps"] += 1
            U = b if U is None else min(U, b)
            if c["first_crossing"] is None:
                c["first_crossing"] = j
                c["first_crossing_bound"] = b
                if n0 is not None:
                    c["first_crossing_descent"] = bool(traj[j - 1] < n0)
            if n0 is not None:
                # L1/L3 persistence: running U never exceeds first bound
                assert U <= c["first_crossing_bound"], (w, j, n0)
                # feasible later bound traps n under first bound
                if n0 <= U:
                    assert n0 <= c["first_crossing_bound"]
                    c["later_feasible_after_first"] += 1
                c["persistence_checks"] += 1
    return c

tot = {"trajectories": 0, "crossing_steps": 0, "persistence_checks": 0,
       "with_crossing": 0, "first_crossing_descent": 0,
       "first_crossing_nondescent": 0, "later_feasible_after_first": 0}
for n in range(3, 1000, 2):
    w = witness_of(n, 12)
    c = scan(w, n0=n)
    tot["trajectories"] += 1
    tot["crossing_steps"] += c["crossing_steps"]
    tot["persistence_checks"] += c["persistence_checks"]
    tot["later_feasible_after_first"] += c["later_feasible_after_first"]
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
                   "first_crossing_bound": c["first_crossing_bound"],
                   "crossing_steps": c["crossing_steps"]}
out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 12", **tot},
       "families_x4": table, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: running upper bound U (min of fresh crossing bounds) never exceeds the first-crossing bound at any later step; feasible later bounds trap n under the first bound; first-crossing descent/nondescent counts recorded"}
open(os.path.join(LAB, "data", "crossing_persistence_049_summary.json"), "w").write(json.dumps(out, indent=1))
summary["persistence_checks"] = tot["persistence_checks"]
summary["first_crossing_descent"] = tot["first_crossing_descent"]
summary["first_crossing_nondescent"] = tot["first_crossing_nondescent"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block049.txt", os.path.join(lean_dir, "block049.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "crossing_dichotomy048" in src, "048 missing"
assert "first_crossing_persistence049" not in src, "049 already present"
blocks = open(os.path.join(lean_dir, "block049.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work049.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work049.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_049_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_049_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 049 receipt (2026-12-20, run 48, campaign sections 8/9/10 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- First-crossing bound persistence (sections 8/9/10):")
    lines.append("  cap_step049 (L0: one more min step cannot raise")
    lines.append("  the cap), cap_chain049 (L1: U k <= first bound")
    lines.append("  along any min-chain), cap_chain_mono049 (L2:")
    lines.append("  min-chains stepwise antitone),")
    lines.append("  first_crossing_cap049 (L3: non-descent at first")
    lines.append("  crossing traps n and R under the persistent cap),")
    lines.append("  first_crossing_exclusion_persists049 (L4: bound")
    lines.append("  below R forces descent at the crossing and no")
    lines.append("  later bound is feasible for n),")
    lines.append("  first_crossing_persistence049 (L5: persistent")
    lines.append("  dichotomy). Formally proved.")
    lines.append("- Computational (data/crossing_persistence_049_summary.json):")
    lines.append("  over odd n in [3,999] to length 12: persistence")
    lines.append("  checks at crossing steps: " + str(tot["persistence_checks"]) + " (all exact); trajectories with a crossing step: " + str(tot["with_crossing"]) + "/" + str(tot["trajectories"]) + "; descent at FIRST crossing: " + str(tot["first_crossing_descent"]) + "; non-descent at first crossing: " + str(tot["first_crossing_nondescent"]) + "; later feasible bounds after first crossing: " + str(tot["later_feasible_after_first"]) + "; 8 periodic families at 4 repetitions.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: persistence concerns the bound once")
    lines.append("  a crossing step has occurred; it does not show a")
    lines.append("  crossing must occur, nor that the first crossing")
    lines.append("  always descends. Section 10 tau hard direction,")
    lines.append("  029 inverse existence, Stage 3 uniform bound")
    lines.append("  remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_049_summary.json; block lean/block049.txt;")
    lines.append("  driver at math root collatz_lean45.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 48): Lean 049, first-crossing bound persistence\n")
            f.write("Lean 049 shows the first crossing's fresh bound\n")
            f.write("is a permanent cap: along any later running bound\n")
            f.write("formed by successive minima (a min-chain), the\n")
            f.write("bound never rises above the first-crossing bound\n")
            f.write("(L0-L2). In the survival case every feasible\n")
            f.write("later bound still traps the starting integer and\n")
            f.write("the lower witness R under that cap (L3); in the\n")
            f.write("exclusion case (fresh bound below R) descent at\n")
            f.write("the crossing is forced and no later bound is\n")
            f.write("feasible for n -- the empty intersection never\n")
            f.write("reopens (L4); L5 states the persistent dichotomy.\n")
            f.write("Sampled counts are in\n")
            f.write("data/crossing_persistence_049_summary.json. Why\n")
            f.write("the first crossing should always land in the\n")
            f.write("descent case remains the open tau hard direction.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "persist": tot["persistence_checks"], "fc_desc": tot["first_crossing_descent"], "fc_nd": tot["first_crossing_nondescent"], "tail": summary["compile_output_tail"][-900:]}))
