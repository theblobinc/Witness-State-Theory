import json, hashlib, os, subprocess, shutil, sys, math
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_055_collatz_coprime", "date": "2026-12-20", "run": 54}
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
    e = P - D
    rows = []
    for j in range(1, 7):
        total_cases += 1
        W = list(B) * j
        R, lifts, mode = genuine_direct(tuple(W))
        traj = trajectory(R, len(W))
        mend = traj[-1]
        assert witness_of(R, len(W)) == tuple(W), (B, j, R)
        corr = block_corr(P, D, S, j)
        closed = (D ** j) * mend == (P ** j) * R + corr
        corr_id = e * corr + S * (D ** j) == S * (P ** j)
        dvd = (e * R + S) % (D ** j) == 0
        le = (D ** j) <= e * R + S
        cop = math.gcd(D ** j, P ** j) == 1
        cop_form = math.gcd((2 ** sum(B)) ** j, (3 ** len(B)) ** j) == 1
        assert closed and corr_id and dvd and le and cop and cop_form, (B, j, R, closed, corr_id, dvd, le, cop)
        rows.append({"j": j, "R": R, "endpoint": mend, "closed_form": closed,
                     "corr_identity": corr_id, "dvd": dvd, "hdiv_bound": le, "coprime": cop, "coprime_collatz_form": cop_form})
    fams[str(B)] = {"P": P, "D": D, "S": S, "e": e, "rows": rows,
                    "R_sequence": [r["R"] for r in rows]}
out = {"expanding_blocks": fams, "total_cases": total_cases,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for expanding blocks (1),(1,2),(2,1),(1,1,2),(1,2,1),(2,1,1),(1,1,1,2) and repetitions j=1..6, the genuine minimum realizer R (direct modular lifting) satisfies the closed form D^j*endpoint = P^j*R + blockCorr, the correction identity e*blockCorr + S*D^j = S*P^j, the divisibility D^j | e*R + S, the discharged bound D^j <= e*R + S, gcd(D^j, P^j) = 1, and coprimality in the exact Collatz form gcd((2^A)^j, (3^p)^j) = 1 -- all checked exactly"}
open(os.path.join(LAB, "data", "collatz_coprime_055_summary.json"), "w").write(json.dumps(out, indent=1))
summary["total_cases"] = total_cases
summary["R_sequences"] = {k: v["R_sequence"] for k, v in fams.items()}

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block055.txt", os.path.join(lean_dir, "block055.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "expanding_block_growth052" in src, "052 missing"
assert "contracting_iter_fixed_bundle053" in src, "053 missing"
assert "coprime_pow_pow034" in src, "034 missing"
assert "dvd_transfer054" in src, "054 missing"
assert "collatz_expanding_bundle055" not in src, "055 already present"
blocks = open(os.path.join(lean_dir, "block055.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work055.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work055.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_055_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_055_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 055 receipt (2026-12-20, run 54, campaign section 7, '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- Expanding periodic blocks at the concrete Collatz values")
    lines.append("  P = 3^p, D = 2^A: Lean 054's coprimality hypothesis")
    lines.append("  DISCHARGED via Lean 034 coprime_pow_pow034.")
    lines.append("  coprime_collatz055 (L0), collatz_expanding_dvd055 (L1),")
    lines.append("  collatz_expanding_bound055 (L2),")
    lines.append("  collatz_expanding_growth055 (L3), bundle (L4).")
    lines.append("  Formally proved. Only hclosed (the closed form for")
    lines.append("  the genuine realizer sequence) remains explicit.")
    lines.append("- Computational (data/collatz_coprime_055_summary.json):")
    lines.append("  %d block/repetition cases (7 expanding blocks," % total_cases)
    lines.append("  j=1..6); closed form, correction identity,")
    lines.append("  divisibility, bound, and coprimality in the exact")
    lines.append("  Collatz form gcd((2^A)^j, (3^p)^j) = 1 all verified.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: hclosed remains an explicit hypothesis")
    lines.append("  (engine identity for genuine trajectories). Section 10")
    lines.append("  tau hard direction, 029 inverse existence, and the")
    lines.append("  Stage 3 uniform bound remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_055_summary.json; block lean/block055.txt;")
    lines.append("  driver at math root collatz_lean51.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 54): Lean 055, Collatz values -- coprimality discharged\n")
            f.write("Lean 054 derived expanding-block growth from the closed\n")
            f.write("form plus coprimality of D^j and P^j. Lean 055 removes\n")
            f.write("the coprimality hypothesis at the concrete Collatz\n")
            f.write("values P = 3^p, D = 2^A, using Lean 034's\n")
            f.write("coprime_pow_pow034: divisibility (L1), the bound (L2),\n")
            f.write("growth (L3) and the bundle (L4) now follow from the\n")
            f.write("closed form alone. The closed form itself remains an\n")
            f.write("explicit hypothesis (engine identity), verified\n")
            f.write("computationally for the sampled families in\n")
            f.write("data/collatz_coprime_055_summary.json (%d cases).\n" % total_cases)
            f.write("Not a proof of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "total_cases": total_cases, "R_sequences": summary["R_sequences"], "tail": summary["compile_output_tail"][-900:]}))
