import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_012_iter4", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
old_header = "/-- ===== Lean 012 additions (iteration 3, final): realizability\n    congruence (Nat form) and L2 over Int. ===== -/"
new_header = "/- ===== Lean 012 additions (iteration 4, final): realizability congruence (Nat form) and L2 over Int. ===== -/"
assert old_header in src, "iter3 header not found"
new_src = src.replace(old_header, new_header)
assert "(le_of_lt hX)" in new_src, "le_of_lt site not found"
new_src = new_src.replace("(le_of_lt hX)", "hX.le")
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
    open(os.path.join(LAB, "data", "lean_012_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found"
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_012_summary.json"), "w").write(json.dumps(summary, indent=1))
tail_clean = summary["compile_output_tail"][-400:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 012 receipt, iteration 4 (2026-12-20, run 11, Stage 4)\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s version: %s\n"
    "- compile output tail: %s\n"
    "- iteration 3 (job 20261220T103857Z-d7d2a3c988) compile_rc 1 with\n"
    "  exactly 2 errors: the 012 section header was a doc comment\n"
    "  immediately followed by another doc comment (parse error at\n"
    "  479:51), and le_of_lt is not a core name. Iteration 4 makes\n"
    "  the header a plain comment and uses hX.le. Theorems unchanged:\n"
    "  closed_form_dvd (realizability congruence, Nat form),\n"
    "  closed_form_int, descent_int_aux (generic L2 over Int),\n"
    "  descent_of_int (L2 over Int for the Collatz closed form).\n"
    "- summary data/lean_012_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 012 %s. Open: abstract-prefix\n"
    "  realizability (prefix as data, residue class mod 2^(A_k) with\n"
    "  3^k inverse); Stage 3 uniform bound open in parallel.\n"
    "  Not a proof of Collatz.\n"
    % (h, len(new_src), summary.get("compile_rc"), summary["lean_version"][:120],
       tail_clean, du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-600:]}))
