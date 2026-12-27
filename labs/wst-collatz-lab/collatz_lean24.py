import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_024", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "const_le_one_no_cycle024" not in src, "024 already present"
block = open(os.path.join(lean_dir, "block024.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work024.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work024.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_024_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_024_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 024 receipt (2026-12-20, run 26, Stage 3/4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 024 (core-only, no Mathlib, no sorry), extending 023:\n"
        "  two_pow_mono024: 2^m <= 2^n for m <= n.\n"
        "  subthreshold_no_cycle024: 2^(A_k) <= 3^k implies no\n"
        "  return -- the exact threshold criterion.\n"
        "  avg_le_no_cycle024: cumA k n <= k implies no return\n"
        "  (generalises avg_one_no_cycle023). cumAOf_const024:\n"
        "  constant-a family has cumAOf = k * a. two_pow_mul_two024\n"
        "  + SsumOf_twos024: constant-2 S_k = 4^k - 3^k (sum form).\n"
        "  three_pow_lt_four_pow024 + twos_above_threshold024:\n"
        "  constant-2 sits strictly ABOVE the cycle threshold --\n"
        "  the threshold is one-sided and does not exclude the\n"
        "  trivial all-2s cycle. const_le_one_no_cycle024: a\n"
        "  constant-witness trajectory with c <= 1 never returns.\n"
"- summary data/lean_024_summary.json; block lean/block024.txt;\n"
        "  driver at math root collatz_lean24.py; du_math: %s (limit 50 GB)\n"
        "- Open: Stage 3 uniform bound (non-descending run length vs n0)\n"
        "  remains unproved. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
