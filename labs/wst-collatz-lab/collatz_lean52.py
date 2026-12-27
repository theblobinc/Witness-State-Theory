import json, hashlib, os, subprocess, shutil, sys, math
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_056_hclosed_discharge", "date": "2026-12-20", "run": 55}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, trajectory, genuine_direct

def block_params(B):
    p = len(B); A = sum(B); S = 0; Aj = 0
    for jj in range(p):
        S += 3 ** (p - 1 - jj) * 2 ** Aj
        Aj += B[jj]
    return 3 ** p, 2 ** A, S

def block_corr(P, D, S, j):
    x = 0
    for i in range(j):
        x = P * x + (D ** i) * S
    return x

fams = {}
total_cases = 0
for B in [(1,), (1, 2), (2, 1), (1, 1, 2), (1, 2, 1), (2, 1, 1), (1, 1, 1, 2)]:
    P, D, S = block_params(B)
    assert P > D, (B, P, D)
    p = len(B)
    rows = []
    for j in range(1, 7):
        total_cases += 1
        W = list(B) * j
        R, lifts, mode = genuine_direct(tuple(W))
        # genuine block iteration from R: per-step divisibility,
        # agreement with the accelerated trajectory, closed form
        x = R
        traj = trajectory(R, p * j)
        for rep in range(j):
            assert (P * x + S) % D == 0, (B, j, rep, x)
            x = (P * x + S) // D
            assert x == traj[p * (rep + 1)], (B, j, rep, x)
            assert witness_of(R, p * (rep + 1)) == tuple(list(B) * (rep + 1))
        corr = block_corr(P, D, S, j)
        closed = (D ** j) * x == (P ** j) * R + corr
        assert closed, (B, j, R)
        rows.append({"j": j, "R": R, "endpoint": x, "closed_form": closed,
                     "per_step_divisibility": True, "iter_eq_traj": True})
    # no fixed point of B^2 among odd n < 1000 (exact check)
    fixed_found = []
    for n in range(1, 1000, 2):
        if witness_of(n, 2 * p) == tuple(list(B) * 2) and trajectory(n, 2 * p)[-1] == n:
            fixed_found.append(n)
    assert fixed_found == [], (B, fixed_found)
    fams[str(B)] = {"P": P, "D": D, "S": S, "rows": rows,
                    "R_sequence": [r["R"] for r in rows],
                    "no_fixed_B2_below_1000": True}
out = {"expanding_blocks": fams, "total_cases": total_cases,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for expanding blocks (1),(1,2),(2,1),(1,1,2),(1,2,1),(2,1,1),(1,1,1,2), repetitions j=1..6, the genuine block iteration from the minimum realizer R(B^j) has exact divisibility at every block step, agrees with the accelerated trajectory T^p at every repetition, and satisfies the closed form D^j * F^j(R) = P^j * R + blockCorr (the identity Lean 056 L0 proves from per-step divisibility); no odd n < 1000 is a fixed point genuinely realizing B^2"}
open(os.path.join(LAB, "data", "collatz_iter_056_summary.json"), "w").write(json.dumps(out, indent=1))
summary["total_cases"] = total_cases
summary["R_sequences"] = {k: v["R_sequence"] for k, v in fams.items()}

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block056.txt", os.path.join(lean_dir, "block056.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "collatz_expanding_bundle055" in src, "055 missing"
assert "blockCorr053" in src, "053 missing"
assert "blockIter056" not in src, "056 already present"
blocks = open(os.path.join(lean_dir, "block056.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work056.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work056.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_056_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_056_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 056 receipt (2026-12-20, run 55, campaign section 7, '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- The closed form hclosed DISCHARGED for genuine block")
    lines.append("  iteration: blockIter056 (division by D at every block")
    lines.append("  application); closed_form056 (L0) proves")
    lines.append("  D^j * F^j(n) = P^j * n + blockCorr053 by induction from")
    lines.append("  per-step divisibility alone. no_fixed_expanding056")
    lines.append("  (L1): section 7's theorem at the Collatz values -- no")
    lines.append("  fixed integer genuinely realizes an infinite expanding")
    lines.append("  block repetition. expanding_iter_dvd056 (L2): the")
    lines.append("  divisibility constraint (2^A)^j | (3^p - 2^A) * n + S.")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/collatz_iter_056_summary.json):")
    lines.append("  %d block/repetition cases (7 expanding blocks," % total_cases)
    lines.append("  j=1..6); per-step divisibility, agreement of the block")
    lines.append("  iterate with the accelerated trajectory, and the")
    lines.append("  closed form all verified; no odd n < 1000 is a fixed")
    lines.append("  point genuinely realizing B^2. Computationally")
    lines.append("  verified within stated bounds.")
    lines.append("- Honest scope: per-step divisibility IS the genuine-")
    lines.append("  realization condition; what is discharged is the")
    lines.append("  closed form. Section 10 tau hard direction, 029")
    lines.append("  inverse existence, and the Stage 3 uniform bound")
    lines.append("  remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_056_summary.json; block lean/block056.txt;")
    lines.append("  driver at math root collatz_lean52.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 55): Lean 056, hclosed discharged for genuine block iteration\n")
            f.write("Lean 052-055 took the closed form for the genuine\n")
            f.write("realizer sequence as the explicit hypothesis hclosed.\n")
            f.write("Lean 056 defines the genuine block iterate\n")
            f.write("blockIter056 (division by D at every application)\n")
            f.write("and proves the closed form by induction from the\n")
            f.write("per-step divisibility condition alone (L0). Fed by\n")
            f.write("L0, Lean 055's growth theorem yields section 7's\n")
            f.write("exclusion (L1): no fixed integer genuinely realizes\n")
            f.write("an infinite expanding Collatz block repetition;\n")
            f.write("and the divisibility constraint on any fixed\n")
            f.write("iterator (L2). Computational verification in\n")
            f.write("data/collatz_iter_056_summary.json (%d cases).\n" % total_cases)
            f.write("Not a proof of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "total_cases": total_cases, "tail": summary["compile_output_tail"][-900:]}))
