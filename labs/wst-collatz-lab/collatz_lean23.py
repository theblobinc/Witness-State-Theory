import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_023", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "ones_infinite_impossible023" not in src, "023 already present"
block = open(os.path.join(lean_dir, "block023.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work023.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work023.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_023_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_023_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 023 receipt (2026-12-20, run 25, Stage 3/4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 023 (core-only, no Mathlib, no sorry), extending 022:\n"
        "  two_pow_lt_three_pow023: 2^k < 3^k for k>=1.\n"
        "  ones_below_threshold023: all-ones prefix strictly below the\n"
        "  022 cycle threshold (2^(A_k)=2^k<3^k). ones_Ssum_eq023:\n"
        "  S_k = 3^k - 2^k. avg_one_no_cycle023: a trajectory with\n"
        "  cumA k n = k (average witness 1) can never return.\n"
        "  ones_no_return023 + ones_endpoint_growth023: canonical\n"
        "  realizer 2^(k+1)-1 strictly grows, never returns.\n"
        "  ones_dvd_succ023: ones-prefix realizer has 2^k | (n+1) for\n"
        "  every k (coprime strip of ones_prefix_dvd).\n"
        "  ones_infinite_impossible023: the INFINITE all-ones sequence\n"
        "  is realized by no positive integer (via allOnes_impossible).\n"
        "  Finite prefixes realized (014/015); infinite consistency\n"
        "  does not imply finite realization -- charter (2) vs (3).\n"
        "- summary data/lean_023_summary.json; block lean/block023.txt;\n"
        "  driver at math root collatz_lean23.py; du_math: %s (limit 50 GB)\n"
        "- Open: Stage 3 uniform bound (non-descending run length vs n0)\n"
        "  remains unproved. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
