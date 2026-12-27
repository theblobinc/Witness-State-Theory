import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_047_crossing_drop_characterization", "date": "2026-12-20", "run": 46}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of

def scan(w, n0=None):
    """Walk prefixes; track D,P,S,U. If n0 given, also track the exact
    trajectory value nj and check the L0/L1 bound at non-descending
    crossing steps, plus the L2 drop criterion at every crossing."""
    A = 0; S = 0; U = None
    c = {"crossing_steps": 0, "first_crossing": None, "drop_steps": 0,
         "criterion_checks": 0, "nd_crossing_instances": 0, "nd_bound_ok": 0,
         "descent_forced_instances": 0, "descent_forced_ok": 0}
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        D = 2 ** A; P = 3 ** j
        if D > P:
            c["crossing_steps"] += 1
            if c["first_crossing"] is None:
                c["first_crossing"] = j
            b = S // (D - P)
            if n0 is not None:
                nj = (P * n0 + S) // D
                assert D * nj == P * n0 + S
                if nj >= n0:
                    c["nd_crossing_instances"] += 1
                    assert n0 * (D - P) <= S, (w, j, n0)
                    assert n0 <= b, (w, j, n0)
                    c["nd_bound_ok"] += 1
                if n0 > b:
                    # Contrapositive of L1: a start above the fresh
                    # crossing bound must descend at this very step.
                    c["descent_forced_instances"] += 1
                    assert nj < n0, (w, j, n0, nj, b)
                    c["descent_forced_ok"] += 1
            if U is not None:
                c["criterion_checks"] += 1
                assert (b < U) == (S < U * (D - P)), (w, j, b, U, S, D, P)
                if b < U:
                    c["drop_steps"] += 1
                    U = b
            else:
                U = b
    c["U_final"] = U
    return c

tot = {"trajectories": 0, "crossing_steps": 0, "drop_steps": 0,
       "criterion_checks": 0, "nd_crossing_instances": 0, "nd_bound_ok": 0,
       "descent_forced_instances": 0, "descent_forced_ok": 0,
       "ever_finite_U": 0}
first_hist = {}
for n in range(3, 1000, 2):
    w = witness_of(n, 12)
    c = scan(w, n0=n)
    tot["trajectories"] += 1
    for k in ("crossing_steps", "drop_steps", "criterion_checks",
              "nd_crossing_instances", "nd_bound_ok",
              "descent_forced_instances", "descent_forced_ok"):
        tot[k] += c[k]
    if c["U_final"] is not None:
        tot["ever_finite_U"] += 1
    fc = c["first_crossing"]
    first_hist[str(fc)] = first_hist.get(str(fc), 0) + 1
assert tot["nd_crossing_instances"] == tot["nd_bound_ok"]
assert tot["descent_forced_instances"] == tot["descent_forced_ok"]

fams = {"ones": (1,), "1,2": (1, 2), "2,1": (2, 1), "1,1,2": (1, 1, 2),
        "1,2,1": (1, 2, 1), "1,1,1,2": (1, 1, 1, 2), "1,3": (1, 3), "1,1,3": (1, 1, 3)}
table = {}
for name, blk in fams.items():
    w = blk * 4
    c = scan(w)
    table[name] = {"k": len(w), "first_crossing": c["first_crossing"],
                   "crossing_steps": c["crossing_steps"],
                   "drop_steps": c["drop_steps"], "U_final": c["U_final"]}

out = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 12",
                            "first_crossing_hist": first_hist, **tot},
       "families_x4": table, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: at every non-descending crossing step of every sampled trajectory the L0/L1 bound n*(D-P) <= S and n <= S//(D-P) holds (instance counts recorded), and the L2 drop criterion (fresh bound undercuts U iff S < U*(D-P)) holds at every crossing step with finite prior U; crossing/drop counts and first-crossing histogram recorded"}
open(os.path.join(LAB, "data", "crossing_drop_047_summary.json"), "w").write(json.dumps(out, indent=1))
summary["crossing_drop_checks"] = True
summary["nd_instances"] = tot["nd_bound_ok"]
summary["descent_forced_instances"] = tot["descent_forced_ok"]
summary["drop_steps"] = tot["drop_steps"]
summary["criterion_checks"] = tot["criterion_checks"]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block047.txt", os.path.join(lean_dir, "block047.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "stable_run_length_bound046" in src, "046 missing"
assert "nd_bound047" not in src, "047 already present"
blocks = open(os.path.join(lean_dir, "block047.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work047.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work047.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_047_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_047_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 047 receipt (2026-12-20, run 46, campaign sections 8/9 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- When does the upper bound U drop? (sections 8/9):")
    lines.append("  nd_bound047 (L0: at a crossing step D j > P j,")
    lines.append("  non-descent forces n*(D j - P j) <= S j),")
    lines.append("  nd_le_bound047 (L1: n <= S j / (D j - P j)),")
    lines.append("  u_drop_iff047 (L2: fresh bound s/d undercuts u iff")
    lines.append("  s < u*d), u_new_bound047 (L3: undercut -> min takes")
    lines.append("  the fresh bound, strictly smaller),")
    lines.append("  u_no_new_bound047 (L4: no undercut -> U unchanged),")
    lines.append("  first_drop_bounds047 (L5: combined). Formally proved.")
    lines.append("- Computational (data/crossing_drop_047_summary.json):")
    lines.append("  over odd n in [3,999] to length 12: non-descending")
    lines.append("  crossing instances checked: " + str(tot["nd_bound_ok"]) + " (all satisfy L0/L1); L1-contrapositive descent-forced instances: " + str(tot["descent_forced_ok"]) + " (all descend at that step); drop-criterion checks: " + str(tot["criterion_checks"]) + " (all hold); U drop steps: " + str(tot["drop_steps"]) + "; trajectories with finite U: " + str(tot["ever_finite_U"]) + "/" + str(tot["trajectories"]) + "; 8 periodic families at 4 repetitions.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: this characterizes WHEN U drops; it")
    lines.append("  does NOT show a dropping crossing step must occur")
    lines.append("  along an arbitrary non-descending prefix. Section 10")
    lines.append("  tau hard direction, 029 inverse existence, Stage 3")
    lines.append("  uniform bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_047_summary.json; block lean/block047.txt;")
    lines.append("  driver at math root collatz_lean43.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 46): Lean 047, when U drops\n")
            f.write("Lean 046's length bound was conditional on U\n")
            f.write("dropping per step. Lean 047 characterizes the drop\n")
            f.write("exactly: U can only change at a crossing step\n")
            f.write("(2^(A_j) > 3^j), where non-descent forces\n")
            f.write("n*(D_j - P_j) <= S_j and hence n <= the fresh bound\n")
            f.write("b_j = S_j/(D_j - P_j) (L0/L1); the fresh bound\n")
            f.write("undercuts the running U iff S_j < U*(D_j - P_j)\n")
            f.write("(L2), in which case U takes b_j and strictly\n")
            f.write("decreases (L3); otherwise U is unchanged (L4);\n")
            f.write("L5 combines these at a dropping crossing step.\n")
            f.write("Whether a dropping crossing step must occur along\n")
            f.write("an arbitrary non-descending prefix remains open --\n")
            f.write("a form of the descent problem.\n")

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "nd": tot["nd_bound_ok"], "forced": tot["descent_forced_ok"], "drops": tot["drop_steps"], "crit": tot["criterion_checks"], "tail": summary["compile_output_tail"][-900:]}))
