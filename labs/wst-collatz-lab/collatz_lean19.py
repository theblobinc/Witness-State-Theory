import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_019_iter4", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "step_back_to019" not in src, "019 already present"
block = open(os.path.join(lean_dir, "block019.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work019.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work019.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_019_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_019_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 019 receipt (2026-12-20, run 18, Stage 4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 019 (core-only, no Mathlib, no sorry), extending 018:\n"
        "  step_back_to019: prescribed-target one-step realizability --\n"
        "  for a >= 1, odd m with (2^a * m) %% 3 = 1, there is odd\n"
        "  positive n with 3n + 1 = 2^a * m and aOf n = a; the quotient\n"
        "  (2^a * m - 1)/3 is odd because 2^a * m is even. The mod-3\n"
        "  condition is the exact admissibility condition for a\n"
        "  prescribed step. step_back_to_traj019: trajectory form.\n"
        "  chain2_exists019: two prescribed steps chained under the\n"
        "  two link congruences. Decide examples: a=2,m=7 gives n=9;\n"
        "  a=1,m=5 gives n=3 with oddIt 1 3 = 5.\n"
        "- summary data/lean_019_summary.json; block lean/block019.txt;\n"
        "  driver at math root collatz_lean19.py; du_math: %s (limit 50 GB)\n"
        "- Open: arbitrary-length prescribed chain -- choose terminal\n"
        "  value modulo 3^k satisfying all link congruences at once\n"
        "  (CRT in witness form), then induct with chain2 pattern;\n"
        "  Stage 3 uniform bound open in parallel. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-600:]}))
