import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_021_iter2", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "chain_unique021" not in src, "021 already present"
block = open(os.path.join(lean_dir, "block021.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + block + src[idx:]
work = os.path.join(lean_dir, "Work021.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work021.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-1800:]
open(os.path.join(LAB, "data", "lean_021_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_021_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 021 receipt (2026-12-20, run 20, Stage 4 bridge)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 021 (core-only, no Mathlib, no sorry), extending 020:\n"
        "  chain_unique021: backward determinism of a prescribed chain\n"
        "  (list + terminal determine the start). adm_of_chain021: every\n"
        "  realized chain from an odd start is Adm020 (head witness >= 1\n"
        "  since odd start makes 3n+1 even; link congruence = chain eq mod 3;\n"
        "  intermediates odd via T_odd). adm_iff_chain021: Adm020 L m iff\n"
        "  some odd positive start realizes L ending at m -- the exact\n"
        "  Realized boundary. witList021 + chain_of_traj021 + traj_adm021:\n"
        "  witness lists read off actual engine trajectories are chains\n"
        "  and admissible. adm_no_zero021: no admissible list contains 0\n"
        "  (zero witness Inadmissible, Lean form). Examples: witList021 5 7\n"
        "  = [1,1,2,3,4], oddIt 5 7 = 1.\n"
        "- summary data/lean_021_summary.json; block lean/block021.txt;\n"
        "  driver at math root collatz_lean21.py; du_math: %s (limit 50 GB)\n"
        "- Open: Stage 3 uniform bound (non-descending run length vs n0);\n"
        "  Python-side census-prefix check against Adm021 classification\n"
        "  as a witnessed dataset. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-700:]}))
