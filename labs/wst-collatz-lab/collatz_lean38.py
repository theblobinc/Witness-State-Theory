import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_042_nd_dual_bound_joint", "date": "2026-12-20", "run": 41}

# --- Joint R_nd / dual-bound computational checks (directive sec. 8/9) ---
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze, witness_of, trajectory

checked = 0; empty_ct = 0; feasible_ct = 0; unbounded_ct = 0; rnd_ct = 0
for n in range(3, 1000, 2):
    w_full = witness_of(n, 8)
    for k in range(1, len(w_full) + 1):
        w = tuple(w_full[:k])
        a = analyze(w)
        checked += 1
        R, U, rnd = a["R_genuine"], a["U"], a["R_nd"]
        if a["dual_bound_state"] == "EmptyIntersection":
            empty_ct += 1
            assert isinstance(U, int) and R > U, (w, a)
            assert isinstance(rnd, str), (w, a)  # no non-descending realizer
        elif isinstance(U, int):
            feasible_ct += 1
            assert R <= U, (w, a)
        else:
            unbounded_ct += 1
        if isinstance(rnd, int):
            rnd_ct += 1
            # the least non-descending realizer lies in [R, U] and
            # genuinely realizes w non-descendingly
            assert R <= rnd, (w, a)
            if isinstance(U, int):
                assert rnd <= U, (w, a)
            traj = trajectory(rnd, len(w))
            assert witness_of(rnd, len(w)) == w, (w, a)
            assert all(x >= rnd for x in traj[1:]), (w, a)
nd = {"prefixes_checked": checked, "empty_intersection": empty_ct,
      "feasible_interval": feasible_ct, "unbounded_above": unbounded_ct,
      "rnd_found": rnd_ct, "all_checks_pass": True,
      "classification": "computationally verified within stated bounds (odd n in [3,999], own-trajectory prefixes to length 8): every integer R_nd lies in [R, U] and realizes its prefix non-descendingly; every EmptyIntersection prefix has R > U and no R_nd"}
open(os.path.join(LAB, "data", "nd_042_summary.json"), "w").write(json.dumps(nd, indent=1))
summary["nd_checks"] = True
summary["nd_prefixes"] = checked
summary["nd_empty"] = empty_ct

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block042.txt", os.path.join(lean_dir, "block042.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "irr_down041" in src, "041 missing"
assert "nd_single_in_all_intervals042" not in src, "042 already present"
blocks = open(os.path.join(lean_dir, "block042.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work042.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work042.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_042_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_042_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 042 receipt (2026-12-20, run 41, campaign sections 8/9 + 13 '040 onward')\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- Joint R_nd / dual-bound theorem (Q = genuine non-descending\n"
        "  realization; R, U linked to Q only by minimality and the\n"
        "  section-8 non-descent inequalities):\n"
        "  nd_single_in_all_intervals042 (H1: a single realizer of\n"
        "  every prefix lies in every interval [R k, U k]),\n"
        "  nd_single_imp_intervals_nonempty042 (H2),\n"
        "  nd_empty_imp_no_single042 (H3: one empty interval excludes\n"
        "  a single non-descending realizer of the whole sequence),\n"
        "  nd_unbounded_or_single042 (H4: the R_nd dichotomy, via\n"
        "  Lean 041), nd_empty_imp_unbounded042 (H5: one empty\n"
        "  interval forces every monotone R_nd sequence unbounded).\n"
        "  Classification: formally proved.\n"
        "- Computational (data/nd_042_summary.json): %d prefixes over\n"
        "  odd n in [3,999] to length 8: every integer R_nd lies in\n"
        "  [R, U] and realizes its prefix non-descendingly; %d\n"
        "  EmptyIntersection prefixes have R > U and no R_nd.\n"
        "  Computationally verified within stated bounds.\n"
        "- Honest scope: H3/H5 do NOT show every non-descending\n"
        "  prefix's interval eventually empties; that is the open\n"
        "  descent problem. Section 10 tau hard direction, 029\n"
        "  inverse existence, Stage 3 uniform bound remain open.\n"
        "  Not a proof of Collatz.\n"
        "- summary data/lean_042_summary.json; block lean/block042.txt;\n"
        "  driver at math root collatz_lean38.py; du_math: %s (limit 50 GB)\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, checked, empty_ct, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 41): Lean 042, joint R_nd / dual-bound theorem\n"
                "The 041 dichotomy and the section-8/9 dual bound are now\n"
                "joined for non-descending realizers: a single integer\n"
                "realizing every prefix lies in every interval [R_k, U_k]\n"
                "(H1/H2); one empty interval excludes such a single\n"
                "realizer (H3) and forces every monotone R_nd sequence\n"
                "unbounded (H5). Computationally: R_nd in [R, U] on all\n"
                "checked prefixes; EmptyIntersection prefixes have no\n"
                "R_nd. Whether every non-descending prefix's interval\n"
                "eventually empties remains the open descent problem.\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "nd_prefixes": checked, "nd_empty": empty_ct, "tail": summary["compile_output_tail"][-900:]}))
