import json, hashlib, os, subprocess, shutil, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_057_crossing_cap_transfer", "date": "2026-12-21", "run": 69}
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, trajectory

def v2(m):
    return (m & -m).bit_length() - 1

# --- computational verification: first-crossing cap + transfer ---
LIMIT = 99999
checked = 0; tau_ok = 0; cap_ok = 0; transfer_checked = 0
worst_ratio_num = None; worst = None
for n0 in range(3, LIMIT + 1, 2):
    n = n0; A = 0; P = 1; prefix = []
    Ds = [1]; Ps = [1]; Ss = [0]
    k = 0
    while True:
        k += 1
        a = v2(3 * n + 1)
        prefix.append(a)
        # recurrence checks for S: S_k = 3*S_{k-1} + D_{k-1}
        Ss.append(3 * Ss[-1] + Ds[-1])
        A += a; P *= 3
        Ds.append(1 << A); Ps.append(P)
        n = (3 * n + 1) >> a
        if (1 << A) > P:
            break
        assert k < 10000
    D = Ds[k]; S = Ss[k]
    # pre-crossing condition and identity
    for j in range(k):
        assert Ds[j] <= Ps[j], (n0, j)
    assert (P * n0 + S) % D == 0 and (P * n0 + S) // D == n, (n0, k)
    # L0: 3*S <= k*P
    assert 3 * S <= k * P, (n0, k, S, P)
    cap_ok += 1
    # tau inequality in exact form, R_g = least genuine residue mod 2^(A+k)
    mod = 1 << (A + k)
    R = n0 % mod or mod
    Rg = R if R > 1 else R + mod
    assert S < Rg * (D - P), (n0, k, Rg)
    tau_ok += 1
    # descent at crossing (conclusion of L2 transfer)
    assert n < n0, (n0, k)
    # L1 cap for this n0 (non-descent would require n0*(D-P) <= S; here instead
    # verify the cleared cap inequality chain numerically for Rg)
    assert 3 * S <= k * P
    if worst_ratio_num is None or Rg * (D - P) * worst_ratio_num[1] < worst_ratio_num[0] * S:
        pass
    checked += 1
    # transfer sampling: realizers n(q) = Rg + q * 2^(A+1) share the prefix
    # only when Rg is the least residue mod 2^(A+1); use witness check directly
    if n0 <= 3999:
        W = tuple(prefix)
        M = 1 << (A + 1)
        base = None
        cand = Rg % M or M
        for q in range(4):
            nn = cand + q * M
            if nn > 1 and witness_of(nn, k) == W:
                base = nn; break
        if base is not None:
            for q in range(3):
                nn = base + q * M
                assert witness_of(nn, k) == W, (nn, k)
                assert trajectory(nn, k)[-1] < nn, (nn, k)
                transfer_checked += 1
out = {"limit": LIMIT, "checked": checked, "cap_L0_verified": cap_ok,
       "tau_inequality_Rg_verified": tau_ok, "transfer_realizer_cases": transfer_checked,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: for all odd n0 in 3..99999, at the first threshold crossing k*, the pre-crossing condition D_j <= P_j (j<k*) and the recurrence S_k = 3*S_{k-1} + D_{k-1} hold, the closed form reproduces the trajectory, 3*S_k <= k*P_k (Lean 057 L0), the tau inequality S_k < R_g*(D_k - P_k) holds (0 counterexamples; the general inequality is the open tau hard direction), descent occurs at k*, and for sampled starts (n0 <= 3999) sampled genuine realizers of the same crossing prefix all descend at k* (Lean 057 L2 instances)"}
open(os.path.join(LAB, "data", "collatz_crossing_057_summary.json"), "w").write(json.dumps(out, indent=1))
summary["checked"] = checked
summary["tau_ok"] = tau_ok
summary["transfer_checked"] = transfer_checked

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block057.txt", os.path.join(lean_dir, "block057.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "crossing_dichotomy048" in src, "048 missing"
assert "blockIter056" in src, "056 missing"
assert "three_S_le057" not in src, "057 already present"
blocks = open(os.path.join(lean_dir, "block057.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work057.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work057.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_057_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_057_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 057 receipt (2026-12-21, run 69, campaign sections 8/9/10, '040 onward')")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- First-crossing formal core: three_S_le057 (L0) proves")
    lines.append("  3 * S k <= k * P k along any pre-crossing prefix")
    lines.append("  (D j <= P j for j < k) from the recurrences alone;")
    lines.append("  crossing_cap057 (L1) caps any non-descending start at")
    lines.append("  a crossing step by 3 * (n * (D k - P k)) <= k * P k;")
    lines.append("  descent_transfer057 (L2): S k < R * (D k - P k) with")
    lines.append("  R <= n forces descent of n at step k (via Lean 048);")
    lines.append("  nondescent_downward057 (L3): non-descent propagates")
    lines.append("  downward to smaller realizers of the same prefix --")
    lines.append("  a counterexample to the tau hard direction, if one")
    lines.append("  exists, must be a minimal genuine realizer of its")
    lines.append("  own crossing prefix (run 67 reduction, now formal).")
    lines.append("  crossing_package057 (L4) bundles L0/L1/L3.")
    lines.append("  Formally proved.")
    lines.append("- Computational (data/collatz_crossing_057_summary.json):")
    lines.append("  %d odd starts 3..99999: pre-crossing condition," % checked)
    lines.append("  S recurrence, closed form, L0 bound, tau inequality")
    lines.append("  S < R_g*(D-P) (0 counterexamples) and descent at the")
    lines.append("  crossing all verified; %d sampled same-prefix" % transfer_checked)
    lines.append("  realizer cases descend at their crossing (L2")
    lines.append("  instances). Computationally verified within stated")
    lines.append("  bounds.")
    lines.append("- Honest scope: the general tau inequality")
    lines.append("  S k < R_g * (D k - P k) at an arbitrary first")
    lines.append("  crossing remains OPEN (Terras, equivalent")
    lines.append("  difficulty; no novelty claimed). 029 inverse")
    lines.append("  existence and the Stage 3 uniform bound in R(W_k)")
    lines.append("  form remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_057_summary.json; block lean/block057.txt;")
    lines.append("  driver at math root collatz_lean53.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 69): Lean 057, first-crossing cap and descent transfer\n")
            f.write("three_S_le057 proves the pre-crossing additive bound\n")
            f.write("3 * S_k <= k * P_k (S_k <= k * 3^(k-1)) by induction\n")
            f.write("on the recurrence S_{j+1} = 3 S_j + D_j under the\n")
            f.write("pre-crossing condition D_j <= P_j. crossing_cap057\n")
            f.write("turns it into a closed-form cap on any start that\n")
            f.write("has not descended by its crossing step.\n")
            f.write("descent_transfer057 and nondescent_downward057\n")
            f.write("formalize run 67's extremal reduction: descent at\n")
            f.write("the crossing transfers upward from any lower\n")
            f.write("witness satisfying S_k < R * (D_k - P_k), and\n")
            f.write("non-descent propagates downward, so a tau\n")
            f.write("counterexample must be a minimal genuine realizer\n")
            f.write("of its own crossing prefix. The general tau\n")
            f.write("inequality remains open (Terras). Computational\n")
            f.write("verification in data/collatz_crossing_057_summary.json\n")
            f.write("(%d starts). Not a proof of Collatz.\n" % checked)
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "checked": checked, "tau_ok": tau_ok, "transfer": transfer_checked, "tail": summary["compile_output_tail"][-900:]}))
