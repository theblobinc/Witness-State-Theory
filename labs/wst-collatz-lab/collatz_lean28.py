import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_028_029_030_minreal", "date": "2026-12-20", "run": 30}
lean_dir = os.path.join(LAB, "lean")
for blk in ["block028.txt","block029.txt","block030.txt"]:
    shutil.copy(MATH + "/collatz_" + blk, os.path.join(lean_dir, blk))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "endpoint_shift028" not in src, "028 already present"
blocks = ""
for blk in ["block028.txt","block029.txt","block030.txt"]:
    blocks += open(os.path.join(lean_dir, blk)).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work028.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work028.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_028_compile.log"), "w").write(out)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
    summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_028_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 028-030 receipt (2026-12-20, run 30, campaign sections 3-4)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 028 (section 3 endpoint half): endpoint_shift028\n"
        "  (abstract closed-form affine shift) and endpoint_shift_traj028\n"
        "  (trajectory form via closed_form, cancelling 2^A): if n' shares\n"
        "  the first k witnesses with n (same cumA, same Ssum) and\n"
        "  n' = n + q*2^(A+1), then oddIt k n' = oddIt k n + 2*3^k*q.\n"
        "- PROVED in Lean 029 (section 3 coefficient half): coeff_unique029\n"
        "  (extension coefficient unique in [0,2^b) for multiplier coprime\n"
        "  to 2^b, via Nat.Coprime.dvd_of_dvd_mul_left),\n"
        "  three_pow_succ_coprime029 (3^(k+1) coprime to 2^b),\n"
        "  coeff_formula029 (the section-3 q0 formula, given a modular\n"
        "  inverse inv as hypothesis, satisfies the target congruence\n"
        "  and q0 < 2^b). OPEN obligation: existence of inv for odd c\n"
        "  in core Lean (Bezout) -- not yet proved; the Python engine\n"
        "  constructs it via extended gcd and cross-validated it in\n"
        "  run 29 (2,089 prefixes, 0 mismatches).\n"
        "- PROVED in Lean 030 (section 4 substrate): chain_prefix030 and\n"
        "  genuine_prefix030 -- chains (and genuine chains) split at an\n"
        "  appended witness; realizers of an extension realize the\n"
        "  prefix. R(W) itself is not yet defined in Lean, so\n"
        "  monotonicity R(W_{k+1}) >= R(W_k) is proved at the\n"
        "  set-inclusion level, not yet as a statement about minima.\n"
        "- summary data/lean_028_summary.json; blocks lean/block028.txt,\n"
        "  lean/block029.txt, lean/block030.txt; driver at math root\n"
        "  collatz_lean28.py; du_math: %s (limit 50 GB)\n"
        "- Open: section 5 stabilization (Lean 031/032), section 7\n"
        "  periodic blocks (033-035), dual bound (036-038), inverse\n"
        "  existence for 029, Stage 3 uniform bound. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-900:]}))
