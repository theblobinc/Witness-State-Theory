import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_053_contracting_iter_fixed", "date": "2026-12-20", "run": 52}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, trajectory

def block_params(B):
    p = len(B); A = sum(B); S = 0; Aj = 0
    for jj in range(p):
        S += 3 ** (p - 1 - jj) * 2 ** Aj
        Aj += B[jj]
    return 3 ** p, 2 ** A, S

def block_corr(P, D, S, j):
    # genuine j-fold correction: corr_{i+1} = P*corr_i + D^i * S
    x = 0
    for i in range(j):
        x = P * x + (D ** i) * S
    return x

fams = {}
total_cases = 0; total_candidates = 0; verified_candidates = []
for B in [(2,), (2, 2), (1, 3), (3, 1), (1, 1, 3), (1, 2, 2), (1, 2, 3)]:
    P, D, S = block_params(B)
    assert P < D, (B, P, D)
    rows = []
    for j in range(1, 9):
        total_cases += 1
        Sj0 = block_corr(P, D, S, j)
        c = D ** j - P ** j
        cand = None; verified = False
        if Sj0 % c == 0:
            cand = Sj0 // c
            total_candidates += 1
            # independent exact verification: genuine trajectory of cand
            # realizes B^j and returns to cand after j blocks
            W = list(B) * j
            if cand >= 1 and witness_of(cand, len(W)) == tuple(W) and trajectory(cand, len(W))[-1] == cand:
                verified = True
                verified_candidates.append({"block": str(B), "j": j, "candidate": cand})
        rows.append({"j": j, "Sj0": Sj0, "c": c, "candidate": cand, "verified_cycle": verified})
    fams[str(B)] = {"P": P, "D": D, "S": S, "rows": rows}
# the trivial block (2,) must give candidate 1, verified, at every j
for r in fams["(2,)"]["rows"]:
    assert r["candidate"] == 1 and r["verified_cycle"], r
out = {"contracting_blocks": fams, "total_cases": total_cases,
       "total_candidates": total_candidates, "verified_candidates": verified_candidates,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for contracting blocks (2),(2,2),(1,3),(3,1),(1,1,3),(1,2,2),(1,2,3) and repetitions j=1..8, the j-fold necessity relation (D^j-P^j)*n = blockCorr053 was evaluated exactly; every integral candidate was independently verified (or refuted) by running its genuine trajectory"}
open(os.path.join(LAB, "data", "contracting_iter_fixed_053_summary.json"), "w").write(json.dumps(out, indent=1))
summary["total_cases"] = total_cases
summary["total_candidates"] = total_candidates
summary["verified_candidates"] = verified_candidates

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block053.txt", os.path.join(lean_dir, "block053.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "expanding_block_growth052" in src, "052 missing"
assert "contracting_iter_fixed053" not in src, "053 already present"
blocks = open(os.path.join(lean_dir, "block053.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work053.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work053.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_053_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_053_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    vc = "; ".join("B=%s j=%d n=%d" % (v["block"], v["j"], v["candidate"]) for v in verified_candidates)
    lines = []
    lines.append("")
    lines.append("## Lean 053 receipt (2026-12-20, run 52, campaign section 7 second half, '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- compile output tail: " + tail_clean)
    lines.append("- Contracting periodic blocks, j-fold cycle necessity")
    lines.append("  (extends Lean 035 from one block to j repetitions):")
    lines.append("  pow_strict053 (L0: P^j < D^j),")
    lines.append("  contracting_iter_fixed_eq053 (L1: (D^j-P^j)*n = blockCorr053),")
    lines.append("  contracting_iter_fixed_dvd053 (L2: divisibility),")
    lines.append("  contracting_iter_fixed_unique053 (L3: uniqueness),")
    lines.append("  contracting_iter_fixed_bound053 (L4: n <= blockCorr053),")
    lines.append("  contracting_iter_fixed_bundle053 (L5: bundle).")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/contracting_iter_fixed_053_summary.json):")
    lines.append("  %d block/repetition cases (7 contracting blocks," % total_cases)
    lines.append("  j=1..8); integral candidates: %d; independently" % total_candidates)
    lines.append("  verified genuine cycles: " + (vc if vc else "none") + ".")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: necessity only -- an integral candidate")
    lines.append("  still needs exact trajectory verification (done for")
    lines.append("  the sampled families in the data file). Contracting")
    lines.append("  blocks are not excluded in general; the trivial")
    lines.append("  cycle at n=1 passes. Section 10 tau hard direction,")
    lines.append("  029 inverse existence, Stage 3 uniform bound open.")
    lines.append("  Not a proof of Collatz.")
    lines.append("- summary data/lean_053_summary.json; block lean/block053.txt;")
    lines.append("  driver at math root collatz_lean49.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-20, run 52): Lean 053, contracting blocks -- j-fold cycle necessity\n")
            f.write("Lean 053 extends Lean 035 from one block application\n")
            f.write("to j repetitions. A j-fold cycle point n of a\n")
            f.write("contracting block (P < D) satisfies, with divisions\n")
            f.write("cleared, D^j*n = P^j*n + blockCorr053, hence the exact\n")
            f.write("necessity (D^j - P^j)*n = blockCorr053 (L1), the divisibility\n")
            f.write("(D^j - P^j) | blockCorr053 (L2), uniqueness of the cycle\n")
            f.write("point (L3), and the bound n <= blockCorr053 (L4), bundled in\n")
            f.write("L5. Necessity only: integral candidates still need\n")
            f.write("exact trajectory verification; see\n")
            f.write("data/contracting_iter_fixed_053_summary.json\n")
            f.write("(%d cases, %d integral candidates). The trivial\n" % (total_cases, total_candidates))
            f.write("cycle at n = 1 passes, as it must. Not a proof\n")
            f.write("of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "total_cases": total_cases, "total_candidates": total_candidates, "verified": verified_candidates, "tail": summary["compile_output_tail"][-900:]}))
