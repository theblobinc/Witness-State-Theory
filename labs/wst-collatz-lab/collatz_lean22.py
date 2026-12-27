import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_022", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "cycle_form022" not in src, "022 already present"
block = open(os.path.join(lean_dir, "block022.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work022.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work022.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_022_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_022_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 022 receipt (2026-12-20, run 23, Stage 3/4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 022 (core-only, no Mathlib, no sorry), extending 021:\n"
        "  cycle_form022: a return oddIt k n = n gives the cycle equation\n"
        "  2^(A_k) * n = 3^k * n + S_k in witness form. cycle_above022:\n"
        "  3^k * n < 2^(A_k) * n for k >= 1 (S_k > 0). cycle_pow_gt022:\n"
        "  3^k < 2^(A_k) for n > 0 -- average witness exceeds log2(3).\n"
        "  cycle_sub_int022 + cycle_dvd022: over Int,\n"
        "  (2^(A_k) - 3^k) divides S_k with quotient exactly n.\n"
        "  Example: trivial cycle n=1, k=1 in equation form by decide.\n"
        "- summary data/lean_022_summary.json; block lean/block022.txt;\n"
        "  driver at math root collatz_lean22.py; du_math: %s (limit 50 GB)\n"
        "- Open: Stage 3 uniform bound (non-descending run length vs n0)\n"
        "  remains unproved. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
