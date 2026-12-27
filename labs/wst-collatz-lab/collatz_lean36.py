import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_040_nd_analogues", "date": "2026-12-20", "run": 38}

# --- Section 5E computational checks: R vs R_nd are distinct ---
def T(n):
    x = 3 * n + 1; a = 0
    while x % 2 == 0:
        x //= 2; a += 1
    return x, a
def wit1(n):
    return T(n)[1]
# Prefix (2): A=2, D=4, P=3, S=1, U = floor(1/(4-3)) = 1.
gen2 = [n for n in range(3, 2000, 2) if wit1(n) == 2]
R2 = gen2[0]
assert R2 == 9, R2
U2 = 1 // (4 - 3)
assert U2 == 1 and R2 > U2
nd2 = [n for n in gen2 if T(n)[0] >= n]
assert nd2 == [], nd2[:3]
# Prefix (1): genuine min 3, endpoint 5 >= 3, so R_nd(1) = 3 exists.
gen1 = [n for n in range(3, 200, 2) if wit1(n) == 1]
R1 = gen1[0]
assert R1 == 3 and T(R1)[0] == 5 and T(R1)[0] >= R1
nd_summary = {"prefix_2": {"R_genuine": R2, "U": U2, "R_gt_U": R2 > U2,
                           "nd_realizers_below_2000": 0,
                           "conclusion": "R_nd(2) does not exist: any non-descending realizer is <= U = 1, contradicting n > 1"},
              "prefix_1": {"R_genuine": R1, "R_nd": R1, "endpoint": T(R1)[0]},
              "all_checks_pass": True,
              "classification": "computationally verified (exact integer arithmetic, bounded search as stated; the (2) exclusion itself is the U bound, not the search)"}
open(os.path.join(LAB, "data", "nd_040_summary.json"), "w").write(json.dumps(nd_summary, indent=1))
summary["nd_checks"] = True

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block040.txt", os.path.join(lean_dir, "block040.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "periodic_expanding_excluded039" in src, "039 missing: run staging35 first"
assert "nd_down040" not in src, "040 already present"
blocks = open(os.path.join(lean_dir, "block040.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work040.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work040.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_040_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_040_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 040 receipt (2026-12-20, run 38, campaign section 5E)\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- Section 5E computational checks (data/nd_040_summary.json):\n"
        "  prefix (2): R = 9, U = 1, R > U, so R_nd(2) does not exist;\n"
        "  prefix (1): R_nd = 3 (endpoint 5). R and R_nd are distinct\n"
        "  objects; R_nd existence is exactly dual-bound feasibility.\n"
        "- PROVED in Lean 040 (non-descending analogues of 031/032):\n"
        "  nd_down040 (E1 nesting), nd_single_of_bounded_mono040 (E2),\n"
        "  nd_single_imp_bounded_seq040 (E3), nd_exists_needs_feasible040\n"
        "  and nd_empty_excludes040 (E4: R > U excludes the whole\n"
        "  prefix from non-descending realization, via Lean 038),\n"
        "  nd_stabilizes040 (E5). Classification: formally proved.\n"
        "- Honest scope: all 040 statements are conditional on the\n"
        "  realizers quantified over; no R_nd existence is asserted.\n"
        "  The 031/032/038 substrate is reused, not reproved.\n"
        "- summary data/lean_040_summary.json; block lean/block040.txt;\n"
        "  driver at math root collatz_lean36.py; du_math: %s (limit 50 GB)\n"
        "- Open: inverse existence for 029, section 10 tau hard\n"
        "  direction (Terras coefficient stopping-time conjecture;\n"
        "  literature recorded run 37), Stage 3 uniform bound.\n"
        "  Not a proof of Collatz.\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 38): section 5E in Lean 040\n"
                "Non-descending analogues of Lean 031/032 proved\n"
                "(nd_down040, nd_single_of_bounded_mono040,\n"
                "nd_single_imp_bounded_seq040, nd_stabilizes040), plus\n"
                "the precise existence condition: a non-descending\n"
                "realizer in [R, U] forces R <= U, and R > U excludes\n"
                "the whole prefix (nd_empty_excludes040, via 038).\n"
                "Concrete separation: prefix (2) has R = 9 but\n"
                "U = 1, so R_nd(2) does not exist, while R_nd(1) = 3.\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "nd_checks": True, "tail": summary["compile_output_tail"][-900:]}))
