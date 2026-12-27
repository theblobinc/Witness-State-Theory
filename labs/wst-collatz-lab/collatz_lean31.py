import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_031_032_infinite_realizability", "date": "2026-12-20", "run": 31}
lean_dir = os.path.join(LAB, "lean")
for blk in ["block031.txt","block032.txt"]:
    shutil.copy(MATH + "/collatz_" + blk, os.path.join(lean_dir, blk))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "bounded_mono_stabilizes031" not in src, "031 already present"
blocks = ""
for blk in ["block031.txt","block032.txt"]:
    blocks += open(os.path.join(lean_dir, blk)).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work031.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work031.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_031_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_031_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 031-032 receipt (2026-12-20, run 31, campaign section 5)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- PROVED in Lean 031 (section 5A/5B, abstract f = k |-> R(W_k)):\n"
        "  strict_step_lower031 (strict increase at every step gives\n"
        "  f 0 + k <= f k), strict_everywhere_unbounded031 (5A: such an\n"
        "  f is unbounded), bounded_mono_stabilizes031 (5B: monotone +\n"
        "  bounded => eventually stabilizes; induction on the bound --\n"
        "  either some value attains B+1 and monotonicity pins all later\n"
        "  values to it, or the bound B applies throughout).\n"
        "- PROVED in Lean 032 (section 5C/5D + quantifier distinction),\n"
        "  for nested P (P k n = n realizes the length-k prefix;\n"
        "  nesting is Lean 030 iterated): realize_down032,\n"
        "  single_of_stable032 (5C: a stabilized realizer sequence's\n"
        "  limit realizes every prefix), single_of_bounded_mono032\n"
        "  (5B+5C combined), single_imp_bounded_seq032 (5D: one integer\n"
        "  realizing every prefix gives a bounded monotone realizer\n"
        "  sequence and the (forall k, exists n) statement). The\n"
        "  converse quantifier direction is NOT asserted -- false for\n"
        "  arbitrary nested P; the all-ones family is the lab's\n"
        "  counterexample (every finite prefix realized, no single\n"
        "  positive integer realizes all; Lean 023). Classification:\n"
        "  formally proved (abstract sequence/predicate level; P is\n"
        "  not yet instantiated with the lab's infinite-sequence\n"
        "  GenuineChain027 prefixes, and R itself is not yet a Lean\n"
        "  function -- the statements are about any nested realization\n"
        "  predicate and any monotone bounded realizer sequence).\n"
        "- summary data/lean_031_summary.json; blocks lean/block031.txt,\n"
        "  lean/block032.txt; driver at math root collatz_lean31.py;\n"
        "  du_math: %s (limit 50 GB)\n"
        "- Open: section 7 periodic blocks (Lean 033-035), dual bound\n"
        "  (036-038), inverse existence for 029, section 10 tau hard\n"
        "  direction, Stage 3 uniform bound. Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 31): section 5 in Lean 031/032\n"
                "Section 5 A/B proved abstractly in Lean 031 (strict-everywhere\n"
                "increase => unbounded; monotone + bounded => stabilization,\n"
                "by induction on the bound). Section 5 C/D and the quantifier\n"
                "distinction proved in Lean 032 for any nested realization\n"
                "predicate P: stabilized/bounded-monotone realizer sequence\n"
                "=> single integer realizing every prefix; single realizer =>\n"
                "bounded monotone (constant) realizer sequence and\n"
                "(forall k, exists n). Converse quantifier direction not\n"
                "asserted (all-ones counterexample, Lean 023). Formally proved\n"
                "at the abstract level; P not yet instantiated with infinite-\n"
                "sequence GenuineChain027 prefixes; R not yet a Lean function.\n"
            )
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "tail": summary["compile_output_tail"][-900:]}))
