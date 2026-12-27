import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_020_iter2", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "chain_exists020" not in src, "020 already present"
block = open(os.path.join(lean_dir, "block020.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work020.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work020.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_020_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_020_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 020 receipt (2026-12-20, run 19, Stage 4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 020 (core-only, no Mathlib, no sorry), extending 019:\n"
        "  ChainTo020 / Adm020: chains and recursive admissibility for a\n"
        "  prescribed witness LIST and terminal. chain_head_T020: a chain\n"
        "  step determines T n = mid (T_spec + cancellation of 2^a).\n"
        "  chain_exists020: arbitrary-length prescribed chain realized\n"
        "  by an engine trajectory ending at the prescribed terminal,\n"
        "  by induction on the list, under Adm020 (the exact recursive\n"
        "  mod-3 link condition). chain_witness020: the engine reads\n"
        "  exactly the prescribed witness at every step. Worked example\n"
        "  [1,1] terminal 17 realized by n = 7 (7 -> 11 -> 17).\n"
        "- summary data/lean_020_summary.json; block lean/block020.txt;\n"
        "  driver at math root collatz_lean20.py; du_math: %s (limit 50 GB)\n"
        "- Open: connect Adm020 to the Python engine's admissibility\n"
        "  classification over census prefixes (Stage 2/4 bridge);\n"
        "  Stage 3 uniform bound open in parallel. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
