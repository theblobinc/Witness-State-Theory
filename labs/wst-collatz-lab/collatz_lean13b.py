import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_013_iter2", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "prefix_dvd" in src, "013 section missing"
siteA = """  rw [hA1, hS1] at e1
  rw [hA2, hS2, <- hend] at e2
  omega
"""
assert siteA in src, "site A not found"
newA = """  rw [hA1, hS1] at e1
  rw [hA2, hS2, <- hend] at e2
  have hmul : 3 ^ k * n = 3 ^ k * n' := by omega
  have hQ : forall j, 0 < 3 ^ j := by
    intro j
    induction j with
    | zero => omega
    | succ j ih => show 0 < 3 ^ j * 3; omega
  exact Nat.eq_of_mul_eq_mul_left (hQ k) hmul
"""
new_src = src.replace(siteA, newA)
siteB = "exact Nat.dvd_add hdvd (dvd_refl _)"
assert siteB in new_src, "site B not found"
new_src = new_src.replace(siteB, "exact Nat.dvd_add hdvd (Nat.dvd_refl _)")
open(dst, "w").write(new_src)
open(SRC, "w").write(new_src)
h = hashlib.sha256(new_src.encode()).hexdigest()[:16]
summary["lean_file_sha256_16"] = h
summary["lean_file_bytes"] = len(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
if lean_bin:
    rc, out = sh("%s CollatzWitness.lean" % lean_bin, timeout=900, cwd=lean_dir)
    summary["compile_rc"] = rc
    summary["compile_output_tail"] = out[-1800:]
    open(os.path.join(LAB, "data", "lean_013_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found"
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_013_summary.json"), "w").write(json.dumps(summary, indent=1))
tail_clean = summary["compile_output_tail"][-400:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 013 receipt, iteration 2 (2026-12-20, run 12, Stage 4)\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s version: %s\n"
    "- compile output tail: %s\n"
    "- Iteration 1 (job 20261220T110211Z-ed2d092d83) compile_rc 1,\n"
    "  exactly 2 errors: prefix_unique_endpoint final omega could\n"
    "  not cancel the common factor 3^k (omega abstracts 3^k*n and\n"
    "  3^k*n' as independent atoms), and dvd_refl is not a core\n"
    "  name. Probe job 20261220T110633Z-4fce752a59 established the\n"
    "  core names Nat.eq_of_mul_eq_mul_left and Nat.dvd_refl\n"
    "  (pow_pos and norm_num absent). Iteration 2 derives\n"
    "  hmul : 3^k*n = 3^k*n' by omega (linear in the monomial\n"
    "  atoms), positivity of 3^j by a fresh-variable induction,\n"
    "  cancels with Nat.eq_of_mul_eq_mul_left, and uses\n"
    "  Nat.dvd_refl. Theorems proved in 013: cumAOf, SsumOf,\n"
    "  cumAOf_congr, SsumOf_congr, cumA_traj, Ssum_traj,\n"
    "  cumAOf_ge, prefix_dvd, prefix_unique_endpoint,\n"
    "  cumAOf_ones, SsumOf_ones, ones_prefix_dvd.\n"
    "- summary data/lean_013_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 013 %s. Open: existence half of\n"
    "  realizability (every abstract prefix with a_i >= 1 has a\n"
    "  realizer -- CRT/Hensel lift, needs a core-Lean inverse of\n"
    "  3^k modulo 2^(A_k)); Stage 3 uniform bound open in parallel.\n"
    "  Not a proof of Collatz.\n"
    % (h, len(new_src), summary.get("compile_rc"), summary["lean_version"][:120],
       tail_clean, du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-700:]}))
