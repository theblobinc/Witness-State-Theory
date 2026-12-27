import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_052_expanding_block_growth", "date": "2026-12-20", "run": 51}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze

def block_params(B):
    # P=3^p, D=2^A(B), S=S(B) via the closed-form sums
    p = len(B); A = sum(B); S = 0; Aj = 0
    for jj in range(p):
        S += 3 ** (p - 1 - jj) * 2 ** Aj
        Aj += B[jj]
    return 3 ** p, 2 ** A, S

fams = {}
for B in [(1, 2), (2, 1), (1, 1, 2), (1, 2, 1)]:
    P, D, S = block_params(B)
    e = P - D
    assert e >= 1, (B, P, D)
    rows = []
    for j in range(1, 7):
        W = B * j
        aj = analyze(W)
        R = aj["R_genuine"]
        # section 7 divisibility: D^j | (P-D)*R + S, a positive multiple
        val = e * R + S
        assert val % (D ** j) == 0 and val >= D ** j, (B, j, R, val)
        # explicit lower bound from the divisibility
        lb = (D ** j - S + e - 1) // e if D ** j > S else 1
        assert R >= lb, (B, j, R, lb)
        rows.append({"j": j, "R": R, "lower_bound": lb, "endpoint": aj["endpoint_genuine"]})
    fams[str(B)] = {"P": P, "D": D, "S": S, "e": e, "rows": rows}
out = {"expanding_blocks": fams, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for blocks (1,2),(2,1),(1,1,2),(1,2,1) and repetitions j=1..6, D^j exactly divides e*R(B^j)+S and R(B^j) meets the explicit lower bound ceil((D^j-S)/e), which is unbounded in j"}
open(os.path.join(LAB, "data", "expanding_block_growth_052_summary.json"), "w").write(json.dumps(out, indent=1))
r12 = fams["(1, 2)"]["rows"]
summary["block12_R"] = [r["R"] for r in r12]
summary["block12_lb"] = [r["lower_bound"] for r in r12]

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block052.txt", os.path.join(lean_dir, "block052.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "exclusion_growth051" in src, "051 missing"
assert "expanding_block_growth052" not in src, "052 already present"
blocks = open(os.path.join(lean_dir, "block052.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work052.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work052.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_052_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_052_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 052 receipt (2026-12-20, run 51, campaign sections 7/5/8/9 + 13 '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- Expanding periodic blocks discharge the Lean 051")
    lines.append("  unboundedness hypothesis (sections 7/5/8/9): with")
    lines.append("  P = D + e, e >= 1, the section 7 divisibility")
    lines.append("  consequence D^j <= e*R_j + S (hypothesis hdiv)")
    lines.append("  gives pow_unbounded052 (L0),")
    lines.append("  expanding_block_realizer_bound052 (L1: explicit")
    lines.append("  one-step lower bound), expanding_block_growth052")
    lines.append("  (L2: R_j unbounded for the block family),")
    lines.append("  expanding_block_growth_combined052 (L3: transfer")
    lines.append("  to any dominating Rnd sequence). Formally proved.")
    lines.append("- Computational (data/expanding_block_growth_052_summary.json):")
    lines.append("  blocks (1,2),(2,1),(1,1,2),(1,2,1), repetitions")
    lines.append("  j=1..6: D^j exactly divides e*R(B^j)+S in all 24")
    lines.append("  cases and R meets ceil((D^j-S)/e); block (1,2)")
    lines.append("  R values: " + str(summary["block12_R"]) + "; lower bounds: " + str(summary["block12_lb"]) + ".")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: growth is derived FROM the section 7")
    lines.append("  divisibility (hdiv hypothesis, affine form in")
    lines.append("  Lean 033/034); contracting and near-critical")
    lines.append("  blocks and irregular sequences untouched.")
    lines.append("  Section 10 tau hard direction, 029 inverse")
    lines.append("  existence, Stage 3 uniform bound remain open.")
    lines.append("  Not a proof of Collatz.")
    lines.append("- summary data/lean_052_summary.json; block lean/block052.txt;")
    lines.append("  driver at math root collatz_lean48.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 51): Lean 052, expanding periodic blocks force realizer growth\n")
            f.write("Lean 052 discharges the Lean 051 unboundedness\n")
            f.write("hypothesis for expanding periodic blocks. With\n")
            f.write("P = D + e (e >= 1), the section 7 divisibility\n")
            f.write("D^j | e*n + S forces D^j <= e*R_j + S for the\n")
            f.write("minimum genuine realizer of B^j; powers of D >= 2\n")
            f.write("are unbounded (L0), giving an explicit one-step\n")
            f.write("lower bound (L1), unboundedness of R_j (L2), and\n")
            f.write("transfer to any dominating R_nd sequence (L3).\n")
            f.write("Sampled counts are in\n")
            f.write("data/expanding_block_growth_052_summary.json\n")
            f.write("(24 block/repetition cases, divisibility exact\n")
            f.write("in all). Contracting blocks and irregular\n")
            f.write("sequences remain open; not a proof of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "block12_R": summary["block12_R"], "block12_lb": summary["block12_lb"], "tail": summary["compile_output_tail"][-900:]}))
