import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_045_stable_steps", "date": "2026-12-20", "run": 44}

sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import analyze, witness_of

def lift_seq(w):
    """Return (Rs, Ms, qs) for prefixes of witness tuple w; R_0 = 1."""
    Rs = [1]; Ms = []; qs = []
    A = 0
    for k in range(1, len(w) + 1):
        Ms.append(2 ** (A + 1))          # M_{k-1}: modulus of prefix k-1
        Rs.append(analyze(tuple(w[:k]))["R_genuine"])
        A += w[k - 1]
    for i in range(len(w)):
        diff = Rs[i + 1] - Rs[i]
        assert diff >= 0 and diff % Ms[i] == 0, (w, i, Rs, Ms)
        qs.append(diff // Ms[i])
    return Rs, Ms, qs

# --- Computational A: step dichotomy + stable runs on own trajectories ---
total_steps = 0; stable_steps = 0; strict_steps = 0
max_run = 0; run_hist = {}
for n in range(3, 1000, 2):
    w = witness_of(n, 10)
    Rs, Ms, qs = lift_seq(w)
    run = 0
    for i, q in enumerate(qs):
        diff = Rs[i + 1] - Rs[i]
        if q == 0:
            assert diff == 0, (n, i, Rs)                       # stable: unchanged
            stable_steps += 1; run += 1
            max_run = max(max_run, run)
        else:
            assert diff >= Ms[i], (n, i, Rs, Ms)               # strict: >= M_i
            strict_steps += 1; run = 0
        total_steps += 1
    run_hist[n] = run
assert total_steps == stable_steps + strict_steps

# --- Computational B: periodic families, stable-step counts ---
fams = {"ones": (1,), "1,2": (1, 2), "2,1": (2, 1), "1,1,2": (1, 1, 2),
        "1,2,1": (1, 2, 1), "1,1,1,2": (1, 1, 1, 2), "1,3": (1, 3), "1,1,3": (1, 1, 3)}
table = {}
for name, blk in fams.items():
    w = blk * 4
    Rs, Ms, qs = lift_seq(w)
    table[name] = {"k": len(w), "qs": qs, "stable": qs.count(0),
                   "strict": len(qs) - qs.count(0), "R_final": Rs[-1]}

# --- Computational C: all-ones never stable, q_i = 1 exactly, k=1..16 ---
ones_qs = []
prev = 1
for k in range(1, 17):
    g = analyze((1,) * k)["R_genuine"]
    M_prev = 2 ** k            # A_{k-1} = k-1, so M_{k-1} = 2^k
    diff = g - prev
    assert diff == M_prev, (k, g, prev, diff)   # q = 1 exactly: strict, never stable
    ones_qs.append(1)
    prev = g

stable = {"own_trajectories": {"range": "odd n in [3,999], prefix length <= 10",
            "total_steps": total_steps, "stable_steps": stable_steps,
            "strict_steps": strict_steps, "max_trailing_stable_run": max_run},
          "families_x4": table, "ones_qs_k1_16": ones_qs, "all_checks_pass": True,
          "classification": "computationally verified within stated bounds: step dichotomy (stable diff=0 or strict diff>=M_i) exact on every own-trajectory prefix step over odd n in [3,999] to length 10; stable/strict counts per periodic family at 4 repetitions; all-ones lift coefficient q_i = 1 exactly for k=1..16 (never stable)"}
open(os.path.join(LAB, "data", "stable_045_summary.json"), "w").write(json.dumps(stable, indent=1))
summary["stable_checks"] = True
summary["total_steps"] = total_steps
summary["stable_steps"] = stable_steps

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block045.txt", os.path.join(lean_dir, "block045.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "cum_rep044" in src, "044 missing"
assert "stable_run045" not in src, "045 already present"
blocks = open(os.path.join(lean_dir, "block045.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work045.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, out = sh("%s Work045.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = out[-2500:]
open(os.path.join(LAB, "data", "lean_045_compile.log"), "w").write(out)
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
open(os.path.join(LAB, "data", "lean_045_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    tail_clean = summary["compile_output_tail"][-300:].replace("\n", " | ")
    state_add = (
        "\n\n## Lean 045 receipt (2026-12-20, run 44, campaign sections 4/11 + 13 '040 onward')\n"
        "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
        "- compile output tail: %s\n"
        "- Stable steps and stable runs (sections 4/11):\n"
        "  stable_step045 (K0), stable_run045 (K1: a run of\n"
        "  q_i = 0 steps leaves R unchanged), step_dichotomy045\n"
        "  (K2: every step is stable or lifts by >= M_k),\n"
        "  stable_forever045 (K3), stable_then_strict045 (K4),\n"
        "  stable_run_empty045 (K5: a stable run does not rescue\n"
        "  an interval that empties during it), ones_never_stable045\n"
        "  (K6). Formally proved.\n"
        "- Computational (data/stable_045_summary.json): step\n"
        "  dichotomy exact on %d own-trajectory prefix steps over\n"
        "  odd n in [3,999] (%d stable, %d strict); stable counts\n"
        "  for 8 periodic families at 4 repetitions; all-ones\n"
        "  q_i = 1 exactly, k=1..16. Computationally verified\n"
        "  within stated bounds.\n"
        "- Honest scope: K1-K5 are conditional on the observed\n"
        "  lift coefficients; they do NOT bound stable-run length\n"
        "  along a non-descending prefix -- that is a form of the\n"
        "  open descent problem. Section 10 tau hard direction,\n"
        "  029 inverse existence, Stage 3 uniform bound remain\n"
        "  open. Not a proof of Collatz.\n"
        "- summary data/lean_045_summary.json; block lean/block045.txt;\n"
        "  driver at math root collatz_lean41.py; du_math: %s (limit 50 GB)\n"
        % (summary["lean_file_sha256_16"], summary["lean_file_bytes"],
           summary["lean_version"][:120], tail_clean, total_steps, stable_steps, du)
    )
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write(state_add)
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write(
                "\n\n## Update (2026-12-20, run 44): Lean 045, stable steps and runs\n"
                "The complement of Lean 044's growth: steps with\n"
                "lift coefficient q_i = 0. A stable step leaves R\n"
                "unchanged (K0), as does a stable run of any length\n"
                "(K1); every step is either stable or lifts by at\n"
                "least the current modulus (K2, no partial lifts);\n"
                "stability forever makes R constant (K3); a stable\n"
                "run followed by a strict step still gains the full\n"
                "modulus (K4); a stable run does not rescue an\n"
                "interval that empties during it (K5); the all-ones\n"
                "family has no stable step (K6, computationally\n"
                "q_i = 1 exactly). Bounding stable-run length along\n"
                "non-descending prefixes remains open -- it is a\n"
                "form of the descent problem.\n"
            )

print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "steps": total_steps, "stable": stable_steps, "tail": summary["compile_output_tail"][-900:]}))
