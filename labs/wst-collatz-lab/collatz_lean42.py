import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_046_stable_run_upper_bound", "date": "2026-12-20", "run": 45}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze, witness_of

def prefix_data(w):
    """Rs (genuine, R_0=1), Ms, qs, Us (None = UnboundedAbove) per prefix."""
    Rs = [1]; Ms = []; A = 0
    for k in range(1, len(w) + 1):
        Ms.append(2 ** (A + 1))
        Rs.append(analyze(tuple(w[:k]))["R_genuine"])
        A += w[k - 1]
    qs = []
    for i in range(len(w)):
        diff = Rs[i + 1] - Rs[i]
        assert diff >= 0 and diff % Ms[i] == 0, (w, i, Rs, Ms)
        qs.append(diff // Ms[i])
    Us = [None]; A = 0; S = 0; U = None
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        D = 2 ** A; P = 3 ** j
        if D > P:
            b = S // (D - P)
            U = b if U is None else min(U, b)
        Us.append(U)
    return Rs, Ms, qs, Us

def check_seq(w):
    """Verify monotonicity, antitonicity, and the L1/L2 implications on
    every stable run of this witness sequence. Returns counters."""
    Rs, Ms, qs, Us = prefix_data(w)
    c = {"steps": len(w), "stable_runs": 0, "l1_hyp": 0, "l1_ok": 0,
         "l2_hyp": 0, "l2_ok": 0, "empty_during_stable": 0}
    for i in range(len(w)):
        assert Rs[i + 1] >= Rs[i]
        if Us[i] is not None and Us[i + 1] is not None:
            assert Us[i + 1] <= Us[i], (w, i, Us)
    i = 0
    while i < len(w):
        if qs[i] != 0:
            i += 1; continue
        j = i
        while j < len(w) and qs[j] == 0:
            j += 1
        L = j - i; c["stable_runs"] += 1
        if Us[i] is not None and Us[j] is not None:
            drops = all(Us[t] is not None and Us[t + 1] is not None
                        and Us[t + 1] + 1 <= Us[t] for t in range(i, j))
            if drops:
                if Rs[j] <= Us[j]:
                    c["l1_hyp"] += 1
                    assert L + Rs[i] <= Us[i], (w, i, L, Rs, Us)
                    c["l1_ok"] += 1
                if Us[i] < L + Rs[i]:
                    c["l2_hyp"] += 1
                    assert Us[j] < Rs[j], (w, i, L, Rs, Us)
                    c["l2_ok"] += 1
            if Us[j] < Rs[j]:
                c["empty_during_stable"] += 1
        i = j
    return c

tot = {"steps": 0, "stable_runs": 0, "l1_hyp": 0, "l1_ok": 0,
       "l2_hyp": 0, "l2_ok": 0, "empty_during_stable": 0}
for n in range(3, 1000, 2):
    c = check_seq(witness_of(n, 10))
    for k in tot: tot[k] += c[k]
assert tot["l1_hyp"] == tot["l1_ok"] and tot["l2_hyp"] == tot["l2_ok"]

fams = {"ones": (1,), "1,2": (1, 2), "2,1": (2, 1), "1,1,2": (1, 1, 2),
        "1,2,1": (1, 2, 1), "1,1,1,2": (1, 1, 1, 2), "1,3": (1, 3), "1,1,3": (1, 1, 3)}
table = {}
for name, blk in fams.items():
    w = blk * 4
    Rs, Ms, qs, Us = prefix_data(w)
    c = check_seq(w)
    table[name] = {"k": len(w), "R_final": Rs[-1],
                   "U_final": Us[-1], "stable_steps": qs.count(0),
                   "runs": c["stable_runs"]}

out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 10", **tot},
       "families_x4": table, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: R nondecreasing and U antitone (where defined) on every prefix; the Lean 046 L1 length-bound and L2 too-long-empty implications hold on every stable run in the sample whose per-step U-drop hypothesis is met (counts recorded); stable-run and empty-interval counts per periodic family at 4 repetitions"}
open(os.path.join(LAB, "data", "stable_upper_046_summary.json"), "w").write(json.dumps(out, indent=1))
summary["stable_upper_checks"] = True
summary["l1_instances"] = tot["l1_hyp"]
summary["l2_instances"] = tot["l2_hyp"]
summary["stable_runs"] = tot["stable_runs"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block046.txt", os.path.join(lean_dir, "block046.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "stable_run045" in src, "045 missing"
assert "stable_run_length_bound046" not in src, "046 already present"
blocks = open(os.path.join(lean_dir, "block046.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work046.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work046.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_046_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_046_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 046 receipt (2026-12-20, run 45, campaign sections 8/9 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- Stable runs meet the non-descent upper bound (sections 8/9):")
    lines.append("  u_run_le046 (L0), stable_run_length_bound046 (L1: a")
    lines.append("  stable run of length L with U dropping by >= 1 per step")
    lines.append("  and feasibility at the end forces L + R k <= U k),")
    lines.append("  stable_run_too_long_empty046 (L2: a longer run ends in")
    lines.append("  an empty interval), stable_run_U_drop_empty046 (L3),")
    lines.append("  stable_run_empty_persists046 (L4, via Lean 043).")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/stable_upper_046_summary.json): R")
    lines.append("  nondecreasing and U antitone on all prefixes over odd")
    lines.append("  n in [3,999] to length 10; L1 implication instances: " + str(tot["l1_hyp"]) + " (all hold); L2 instances: " + str(tot["l2_hyp"]) + " (all hold); stable runs seen: " + str(tot["stable_runs"]) + "; 8 periodic families at 4 repetitions.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: L1-L3 are conditional on the observed")
    lines.append("  per-step drop of U; they do NOT show U drops along an")
    lines.append("  arbitrary non-descending prefix. Section 10 tau hard")
    lines.append("  direction, 029 inverse existence, Stage 3 uniform")
    lines.append("  bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_046_summary.json; block lean/block046.txt;")
    lines.append("  driver at math root collatz_lean42.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 45): Lean 046, stable runs vs the upper bound\n")
            f.write("Lean 045's open question -- how long a stable run\n")
            f.write("(q_i = 0, R frozen) can persist along a non-descending\n")
            f.write("prefix -- gets its conditional dual-bound answer: if\n")
            f.write("the non-descent upper bound U drops by at least 1 at\n")
            f.write("every step of the run and the interval is still\n")
            f.write("feasible at the end, then the run length L satisfies\n")
            f.write("L + R k <= U k (L1); a longer run ends in an empty\n")
            f.write("interval (L2, forced descent for the residue class);\n")
            f.write("U falling below the frozen realizer anywhere in the\n")
            f.write("run empties the interval by the run's end (L3), and\n")
            f.write("that emptiness persists (L4). Whether U actually\n")
            f.write("drops per-step along arbitrary non-descending\n")
            f.write("prefixes remains open -- it is a form of the descent\n")
            f.write("problem.\n")

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "l1": tot["l1_hyp"], "l2": tot["l2_hyp"], "runs": tot["stable_runs"], "tail": summary["compile_output_tail"][-900:]}))
