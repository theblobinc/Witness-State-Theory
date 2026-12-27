import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_041_irregular", "date": "2026-12-20", "run": 40}

# --- Irregular-prefix computational checks (directive sec. 13, 040 onward) ---
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, genuine_direct

checked = 0; strict_lifts = 0; stable_steps = 0
for n in range(3, 1000, 2):
    w_full = witness_of(n, 10)
    prev_R = None; prev_A = 0
    for k in range(1, len(w_full) + 1):
        w = tuple(w_full[:k])
        R, lifts, mode = genuine_direct(w)
        A = sum(w)
        if prev_R is not None:
            assert R >= prev_R, (n, k, prev_R, R)
            if R > prev_R:
                M_prev = 2 ** (prev_A + 1)
                assert (R - prev_R) % M_prev == 0 and (R - prev_R) >= M_prev, (n, k)
                strict_lifts += 1
            else:
                stable_steps += 1
        prev_R = R; prev_A = A
        checked += 1
# n = 27: the canonical irregular trajectory, prefixes to length 20.
w27 = witness_of(27, 20)
R27 = []
for k in range(1, 21):
    R, lifts, mode = genuine_direct(tuple(w27[:k]))
    R27.append(R)
assert all(R27[i] <= R27[i + 1] for i in range(19)), R27
irr = {"prefixes_checked": checked, "strict_lifts": strict_lifts,
       "stable_steps": stable_steps,
       "n27_witness_20": w27, "n27_R_sequence": R27,
       "n27_R_final": R27[-1],
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds (odd n in [3,999], prefixes to length 10; n=27 to length 20): R(W_k) monotone, strict lifts are positive multiples of M_(k-1) hence >= M_(k-1)"}
open(os.path.join(LAB, "data", "irregular_041_summary.json"), "w").write(json.dumps(irr, indent=1))
summary["irr_checks"] = True
summary["irr_prefixes"] = checked

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block041.txt", os.path.join(lean_dir, "block041.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "nd_down040" in src, "040 missing"
assert "irr_down041" not in src, "041 already present"
blocks = open(os.path.join(lean_dir, "block041.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work041.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work041.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_041_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_041_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 041 receipt (2026-12-20, run 40, campaign section 13 '040 onward')\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- General irregular witness sequences (no periodicity assumed):\n"
        "  irr_down041 (G1 nesting), irr_unbounded_or_single041 (G2:\n"
        "  the exact dichotomy -- a monotone realizer sequence either\n"
        "  collapses to a single integer realizing every prefix, or\n"
        "  is unbounded), irr_no_single_imp_unbounded041 (G3),\n"
        "  irr_empty_excludes041 (G4, dual-bound exclusion via 038).\n"
        "  Classification: formally proved.\n"
        "- Computational (data/irregular_041_summary.json): %d prefixes\n"
        "  over odd n in [3,999] plus n=27 to length 20: R monotone,\n"
        "  strict lifts positive multiples of M_(k-1). Computationally\n"
        "  verified within stated bounds.\n"
        "- Honest scope: G2/G3 do NOT prove unboundedness for\n"
        "  non-descending sequences; they reduce it exactly to\n"
        "  excluding a single realizer. The descent problem and the\n"
        "  section 10 tau hard direction remain open. Not a proof\n"
        "  of Collatz.\n"
        "- summary data/lean_041_summary.json; block lean/block041.txt;\n"
        "  driver at math root collatz_lean37.py; du_math: %s (limit 50 GB)\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, checked, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 40): Lean 041, irregular sequences\n"
                "The 026-040 sequence is complete; 041 opens '040 onward'.\n"
                "For arbitrary (irregular) nested prefix predicates:\n"
                "the dichotomy irr_unbounded_or_single041 -- a monotone\n"
                "realizer sequence either collapses to one integer\n"
                "realizing every prefix or is unbounded -- and its\n"
                "corollary irr_no_single_imp_unbounded041. Dual-bound\n"
                "exclusion restated for irregular prefixes (G4).\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "irr_prefixes": checked, "tail": summary["compile_output_tail"][-900:]}))
