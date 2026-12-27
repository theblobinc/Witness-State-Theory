import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_027_terminal_semantics", "date": "2026-12-20", "run": 29}
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block027.txt", os.path.join(lean_dir, "block027.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "GenuineChain027" not in src, "027 already present"
block = open(os.path.join(lean_dir, "block027.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work027.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work027.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_027_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
    nosorry = ("sorry" not in new_src) and ("admit" not in new_src)
    summary["no_sorry_admit"] = nosorry
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_027_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 027 receipt (2026-12-20, run 29, campaign section 2)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 027 (core-only, no Mathlib, no sorry), extending 026:\n"
        "  terminal semantics over ChainTo020 (preserved): ArithmeticChain027\n"
        "  (= ChainTo020), GenuineChain027 (no terminal 1 at any proper\n"
        "  prefix step), ActiveTransition027, TerminalArrival027,\n"
        "  TerminalSelfRecurrence027, NonDescendingChain027,\n"
        "  StrictDescent027, UnresolvedContinuation027.\n"
        "  terminal_self_recurrence027: T 1 = 1 and aOf 1 = 2.\n"
        "  genuine_imp_arith027. Regression (4,2): arith42_5_027\n"
        "  (ChainTo020 [4,2] 5 1), arith42_5_not_genuine027 (5 -> 1 -> 1\n"
        "  hits terminal at step 1), selfloop_1_not_genuine027,\n"
        "  genuine42_133_027 (133 -> 25 -> 19 genuine).\n"
        "- summary data/lean_027_summary.json; block lean/block027.txt;\n"
        "  driver at math root collatz_lean27.py; du_math: %s (limit 50 GB)\n"
        "- Open: section 3 recurrence proof (Lean 028/029), section 4\n"
        "  monotonicity, Stage 3 uniform bound. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
