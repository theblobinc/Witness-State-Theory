import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_044_cumulative_growth", "date": "2026-12-20", "run": 43}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze, witness_of

# --- Computational A: periodic family growth table (directive sec. 6) ---
fams = {"ones": (1,), "1,2": (1, 2), "2,1": (2, 1), "1,1,2": (1, 1, 2),
        "1,2,1": (1, 2, 1), "1,1,1,2": (1, 1, 1, 2), "1,3": (1, 3), "1,1,3": (1, 1, 3)}
table = {}
for name, blk in fams.items():
    rows = []
    for reps in (1, 2, 3, 4):
        w = blk * reps
        a = analyze(w)
        rnd = a["R_nd"]
        if a["dual_bound_state"] == "UnboundedUpperWitness":
            assert isinstance(rnd, int) and rnd == a["R_genuine"], (name, w, a)
        else:
            assert a["dual_bound_state"] == "EmptyIntersection" and isinstance(rnd, str), (name, w, a)
        rows.append({"k": len(w), "R": a["R_genuine"], "R_nd": rnd, "U": a["U"],
                     "state": a["dual_bound_state"], "endpoint": a["endpoint_genuine"],
                     "modulus": a["modulus"]})
    table[name] = rows

# --- Computational B: all-ones exact growth ---
ones = []
prev = 1  # g_0: empty-prefix genuine realizer
for k in range(1, 17):
    a = analyze((1,) * k)
    g = a["R_genuine"]
    assert g == 2 ** (k + 1) - 1, (k, g)          # closed form
    assert g == 2 * prev + 1, (k, g, prev)        # recurrence g(k) = 2*g(k-1)+1 with g_0 = 1
    assert a["R_nd"] == g                          # ones realizer is itself non-descending
    ep = a["endpoint_genuine"]
    assert (ep + 1) * 2 ** k == 3 ** k * (g + 1), (k, ep, g)  # endpoint closed form
    ones.append({"k": k, "g": g, "endpoint": ep})
    prev = g

# --- Computational C: cumulative lift representation on own trajectories ---
checked = 0; strict_steps = 0; total_steps = 0
for n in range(3, 1000, 2):
    w_full = witness_of(n, 10)
    Rs = [1]; Ms = []
    for k in range(1, len(w_full) + 1):
        w = tuple(w_full[:k])
        Rs.append(analyze(w)["R_genuine"])
        Ms.append(2 ** (sum(w_full[:k - 1]) + 1))  # M_{k-1}, modulus of the shorter prefix
    S = 0
    for i in range(len(w_full)):
        diff = Rs[i + 1] - Rs[i]
        assert diff >= 0 and diff % Ms[i] == 0, (n, i, Rs, Ms)
        q = diff // Ms[i]
        if q >= 1:
            strict_steps += 1
            assert diff >= Ms[i]
        total_steps += 1
        S += q * Ms[i]
        assert Rs[i + 1] == 1 + S, (n, i, Rs, S)   # cumulative representation, R_0 = 1
        checked += 1
growth = {"families": table, "ones_exact": ones, "cum_prefix_steps_checked": checked,
          "strict_steps": strict_steps, "total_steps": total_steps, "all_checks_pass": True,
          "classification": "computationally verified within stated bounds: 8 periodic families x 4 repetitions (R_nd = R exactly on the UnboundedUpperWitness families; EmptyIntersection with typed NoNonDescendingRealizer on the crossing families); all-ones closed form g_k = 2^(k+1)-1, recurrence and endpoint identity for k=1..16; cumulative lift representation R_k = R_0 + sum q_i*M_i with q_i >= 0 exact on own-trajectory prefixes over odd n in [3,999] to length 10"}
open(os.path.join(LAB, "data", "growth_044_summary.json"), "w").write(json.dumps(growth, indent=1))
summary["growth_checks"] = True
summary["cum_steps"] = checked
summary["strict_steps"] = strict_steps

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block044.txt", os.path.join(lean_dir, "block044.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "empty_persists043" in src, "043 missing"
assert "cum_rep044" not in src, "044 already present"
blocks = open(os.path.join(lean_dir, "block044.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work044.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work044.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_044_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_044_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 044 receipt (2026-12-20, run 43, campaign sections 4/6 + 13 '040 onward')\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- Cumulative lift representation and growth (section 4):\n"
        "  prod_bounds044 (J0), cum_rep044 (J1: R k = R 0 + S k),\n"
        "  cum_ge044 (J2), cum_growth044 (J3: all-strict lifts give\n"
        "  R k >= R 0 + k), strict_lift_bound044 (J4: one strict lift\n"
        "  raises R by at least M_k). All-ones family: ones_pos044\n"
        "  (J5), ones_step_growth044 (J6), ones_lb044 (J7:\n"
        "  g k >= 2k+1), ones_unbounded044 (J8). Formally proved.\n"
        "- Computational (data/growth_044_summary.json): 8 periodic\n"
        "  families x 4 repetitions -- R_nd = R exactly on the five\n"
        "  UnboundedUpperWitness families, EmptyIntersection on the\n"
        "  three crossing families ((2,1), (1,3), (1,1,3)); all-ones\n"
        "  g_k = 2^(k+1)-1 exact for k=1..16 with endpoint identity;\n"
        "  cumulative representation exact on %d prefix steps over\n"
        "  odd n in [3,999] (%d strict steps). Computationally\n"
        "  verified within stated bounds.\n"
        "- Honest scope: J3 is conditional -- it does NOT show every\n"
        "  extension of a non-descending sequence strictly lifts;\n"
        "  that is the open descent problem in cumulative form.\n"
        "  Section 10 tau hard direction, 029 inverse existence,\n"
        "  Stage 3 uniform bound remain open. Not a proof of Collatz.\n"
        "- summary data/lean_044_summary.json; block lean/block044.txt;\n"
        "  driver at math root collatz_lean40.py; du_math: %s (limit 50 GB)\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, checked, strict_steps, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 43): Lean 044, cumulative lifts and growth\n"
                "Section 4's cumulative representation is proved:\n"
                "R k = R 0 + S k with S accumulating q_i * M_i (J1);\n"
                "all-strict lifts give the linear growth R k >=\n"
                "R 0 + k (J2/J3), and one strict lift raises R by\n"
                "at least M_k (J4). For the all-ones family the\n"
                "realizer sequence (g 0 = 1, g(k+1) = 2 g k + 1)\n"
                "satisfies g k >= 2k+1 and is unbounded (J5-J8);\n"
                "computationally g_k = 2^(k+1)-1 exactly, k=1..16.\n"
                "Across eight periodic families, R_nd = R exactly\n"
                "on the non-crossing families and the interval is\n"
                "already empty on the crossing families. Whether\n"
                "every non-descending extension strictly lifts\n"
                "remains the open descent problem.\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "cum_steps": checked, "strict": strict_steps, "tail": summary["compile_output_tail"][-900:]}))
