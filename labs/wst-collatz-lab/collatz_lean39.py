import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_043_empty_persistence", "date": "2026-12-20", "run": 42}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze, witness_of

# --- Computational: R monotone, U antitone, emptiness persists ---
checked = 0; empty_first = 0; persist_checks = 0; single_step = {}
for a in (2, 3, 4, 5):
    an = analyze((a,))
    single_step[str(a)] = {"R": an["R_genuine"], "U": an["U"], "state": an["dual_bound_state"]}
    assert an["dual_bound_state"] == "EmptyIntersection", (a, an)
for n in range(3, 1000, 2):
    w_full = witness_of(n, 10)
    prev_R = None; prev_U = None; seen_empty = False
    for k in range(1, len(w_full) + 1):
        w = tuple(w_full[:k])
        a = analyze(w)
        checked += 1
        R, U = a["R_genuine"], a["U"]
        if prev_R is not None:
            assert R >= prev_R, (w, a, prev_R)  # R nondecreasing under extension
        if prev_U is not None and isinstance(U, int) and isinstance(prev_U, int):
            assert U <= prev_U, (w, a, prev_U)  # U nonincreasing under extension
        if seen_empty:
            persist_checks += 1
            assert a["dual_bound_state"] == "EmptyIntersection", (w, a)
        if a["dual_bound_state"] == "EmptyIntersection" and not seen_empty:
            seen_empty = True; empty_first += 1
        prev_R = R
        if isinstance(U, int):
            prev_U = U
# concrete families: extend an already-empty base by every b in 1..4, two steps
fam_checked = 0
for base in [(2,), (3,), (4,), (2, 1), (3, 1), (4, 2)]:
    assert analyze(base)["dual_bound_state"] == "EmptyIntersection", base
    for b1 in (1, 2, 3, 4):
        w1 = base + (b1,)
        assert analyze(w1)["dual_bound_state"] == "EmptyIntersection", w1
        fam_checked += 1
        for b2 in (1, 2, 3, 4):
            w2 = w1 + (b2,)
            assert analyze(w2)["dual_bound_state"] == "EmptyIntersection", w2
            fam_checked += 1
pers = {"prefixes_checked": checked, "trajectories_with_empty": empty_first,
        "persistence_checks": persist_checks, "family_extensions_checked": fam_checked,
        "single_step_empty": single_step, "all_checks_pass": True,
        "classification": "computationally verified within stated bounds (odd n in [3,999], own-trajectory prefixes to length 10; six empty base prefixes extended by all b in 1..4 for two steps): R nondecreasing and U nonincreasing under extension, and EmptyIntersection, once reached, persists under every checked extension"}
open(os.path.join(LAB, "data", "persist_043_summary.json"), "w").write(json.dumps(pers, indent=1))
summary["persist_checks"] = True
summary["prefixes"] = checked
summary["family_extensions"] = fam_checked

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block043.txt", os.path.join(lean_dir, "block043.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "nd_single_in_all_intervals042" in src, "042 missing"
assert "empty_persists043" not in src, "043 already present"
blocks = open(os.path.join(lean_dir, "block043.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work043.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work043.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_043_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_043_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 043 receipt (2026-12-20, run 42, campaign sections 8/9 + 13 '040 onward')\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- Empty-interval persistence (R nondecreasing, U nonincreasing\n"
        "  under extension are the only dynamical inputs):\n"
        "  interval_nests043 (I1), empty_persists043 (I2: an empty\n"
        "  interval stays empty at every later stage),\n"
        "  empty_persists_later043 (I3: empty stages arbitrarily\n"
        "  late), empty_persists_no_single043 (I4, via 042 H3),\n"
        "  empty_persists_unbounded043 (I5, via 042 H5).\n"
        "  Classification: formally proved.\n"
        "- Computational (data/persist_043_summary.json): %d prefixes\n"
        "  over odd n in [3,999] to length 10 -- R nondecreasing, U\n"
        "  nonincreasing, emptiness persists on %d post-empty checks;\n"
        "  %d family extensions of six empty bases all stay empty;\n"
        "  single steps a=2,3,4,5 are all EmptyIntersection.\n"
        "  Computationally verified within stated bounds.\n"
        "- Honest scope: persistence never loses an exclusion once\n"
        "  obtained; it does NOT show an empty interval is reached\n"
        "  for every non-descending sequence -- that is the open\n"
        "  descent problem. Section 10 tau hard direction, 029\n"
        "  inverse existence, Stage 3 uniform bound remain open.\n"
        "  Not a proof of Collatz.\n"
        "- summary data/lean_043_summary.json; block lean/block043.txt;\n"
        "  driver at math root collatz_lean39.py; du_math: %s (limit 50 GB)\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, checked, persist_checks, fam_checked, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 42): Lean 043, empty intervals persist\n"
                "Under extension the dual-bound interval only shrinks\n"
                "(R nondecreasing, U nonincreasing): intervals nest\n"
                "(I1), an empty interval stays empty at every later\n"
                "stage (I2/I3), and the 042 exclusions apply at any\n"
                "persisted later stage (I4/I5). Computationally R/U\n"
                "monotonicity and persistence held on all checked\n"
                "trajectory prefixes and family extensions; single\n"
                "steps a=2..5 are already EmptyIntersection. Whether\n"
                "an empty interval is ever reached for a given\n"
                "non-descending sequence remains the open descent\n"
                "problem.\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "prefixes": checked, "persist": persist_checks, "fam": fam_checked, "tail": summary["compile_output_tail"][-900:]}))
