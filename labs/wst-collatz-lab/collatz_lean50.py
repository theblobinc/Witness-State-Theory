import json, hashlib, os, subprocess, shutil, sys, math
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_054_hdiv_discharge", "date": "2026-12-20", "run": 53}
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
        assert closed and corr_id and dvd and le and cop, (B, j, R, closed, corr_id, dvd, le, cop)
        rows.append({"j": j, "R": R, "endpoint": mend, "closed_form": closed,
                     "corr_identity": corr_id, "dvd": dvd, "hdiv_bound": le, "coprime": cop})
    fams[str(B)] = {"P": P, "D": D, "S": S, "e": e, "rows": rows,
                    "R_sequence": [r["R"] for r in rows]}
out = {"expanding_blocks": fams, "total_cases": total_cases,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for expanding blocks (1),(1,2),(2,1),(1,1,2),(1,2,1),(2,1,1),(1,1,1,2) and repetitions j=1..6, the genuine minimum realizer R (direct modular lifting) satisfies the closed form D^j*endpoint = P^j*R + blockCorr, the correction identity e*blockCorr + S*D^j = S*P^j, the divisibility D^j | e*R + S, the discharged bound D^j <= e*R + S, and gcd(D^j, P^j) = 1 -- all checked exactly"}
open(os.path.join(LAB, "data", "hdiv_discharge_054_summary.json"), "w").write(json.dumps(out, indent=1))
summary["total_cases"] = total_cases
summary["R_sequences"] = {k: v["R_sequence"] for k, v in fams.items()}

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block054.txt", os.path.join(lean_dir, "block054.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "expanding_block_growth052" in src, "052 missing"
assert "contracting_iter_fixed_bundle053" in src, "053 missing"
assert "hdiv_discharge054" not in src, "054 already present"
blocks = open(os.path.join(lean_dir, "block054.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work054.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work054.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_054_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_054_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    lines = []
    lines.append("")
    lines.append("## Lean 054 receipt (2026-12-20, run 53, campaign section 7, '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- Expanding periodic blocks: Lean 052's hdiv hypothesis")
    lines.append("  DISCHARGED. corr_identity054 (L0: e*blockCorr053")
    lines.append("  + S*D^j = S*(D+e)^j, by induction),")
    lines.append("  dvd_transfer054 (L1: D^j | e*Rseq j + S, via the")
    lines.append("  closed form + coprimality, Lean 034 form),")
    lines.append("  hdiv_discharge054 (L2: D^j <= e*Rseq j + S),")
    lines.append("  expanding_block_growth_discharge054 (L3: growth via")
    lines.append("  Lean 052 fed by L2), bundle (L4). Formally proved.")
    lines.append("- Computational (data/hdiv_discharge_054_summary.json):")
    lines.append("  %d block/repetition cases (7 expanding blocks," % total_cases)
    lines.append("  j=1..6); closed form, correction identity,")
    lines.append("  divisibility, discharged bound and coprimality all")
    lines.append("  verified exactly for the genuine minimum realizers.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: the closed form and coprimality remain")
    lines.append("  explicit hypotheses at the Lean level (engine identity")
    lines.append("  resp. Lean 034 for Collatz values P=3^p, D=2^A).")
    lines.append("  Section 10 tau hard direction, 029 inverse existence,")
    lines.append("  Stage 3 uniform bound open. Not a proof of Collatz.")
    lines.append("- summary data/lean_054_summary.json; block lean/block054.txt;")
    lines.append("  driver at math root collatz_lean50.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 53): Lean 054, expanding blocks -- hdiv discharged\n")
            f.write("Lean 052 derived expanding-block realizer growth from\n")
            f.write("the divisibility hypothesis hdiv (D^j <= e*R_j + S).\n")
            f.write("Lean 054 discharges it: the correction identity\n")
            f.write("e*blockCorr053 + S*D^j = S*(D+e)^j (L0, induction),\n")
            f.write("the divisibility transfer D^j | e*R_j + S from the\n")
            f.write("closed form and coprimality (L1), the bound itself\n")
            f.write("(L2), and growth fed through Lean 052 (L3), bundled\n")
            f.write("in L4. The closed form and coprimality remain\n")
            f.write("explicit hypotheses (engine identity; Lean 034 for\n")
            f.write("P = 3^p, D = 2^A), verified computationally for the\n")
            f.write("sampled families in data/hdiv_discharge_054_summary.json\n")
            f.write("(%d cases). Not a proof of Collatz.\n" % total_cases)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "total_cases": total_cases, "R_sequences": summary["R_sequences"], "tail": summary["compile_output_tail"][-900:]}))
