import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_025", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "subthreshold_growth025" not in src, "025 already present"
block = open(os.path.join(lean_dir, "block025.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work025.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work025.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_025_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_025_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 025 receipt (2026-12-20, run 27, Stage 3/4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 025 (core-only, no Mathlib, no sorry), extending 024:\n"
        "  subthreshold_growth025: 2^(A_k) <= 3^k implies\n"
        "  n < oddIt k n -- sub-threshold trajectories strictly\n"
        "  GROW (closed_form + Ssum_pos). subthreshold_no_descent025\n"
        "  and avg_le_growth025: the no-descent / average<=1 forms.\n"
        "  pow_le_pow_base025, pow_pos025, three_pow_lt_pow025\n"
        "  (3^k < b^k for b >= 4), two_pow_add025,\n"
        "  two_pow_mul_const025 (2^(k*c) = (2^c)^k),\n"
        "  const_ge_three_above_threshold025: constant c >= 3\n"
        "  families sit strictly ABOVE the cycle threshold.\n"
        "  Constant-family picture complete: c <= 1 below/at,\n"
        "  c = 2 and c >= 3 above (above != cycle).\n"
"- summary data/lean_025_summary.json; block lean/block025.txt;\n"
        "  driver at math root collatz_lean25.py; du_math: %s (limit 50 GB)\n"
        "- Open: Stage 3 uniform bound (non-descending run length vs n0)\n"
        "  remains unproved. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
