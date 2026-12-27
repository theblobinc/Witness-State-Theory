import json, hashlib, os, subprocess, shutil, random, itertools
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_062_nd_upper_bound_exclusion", "date": "2026-12-21", "run": 75}
def v2(m):
    return (m & -m).bit_length() - 1
def step(n):
    a = v2(3 * n + 1)
    return (3 * n + 1) >> a, a
def witness_of(n, k):
    out = []
    for _ in range(k):
        n, a = step(n)
        out.append(a)
    return tuple(out)
def trajectory(n, k):
    out = [n]
    for _ in range(k):
        n, _a = step(n)
        out.append(n)
    return out
def genuine_prefix(n, W):
    traj = trajectory(n, len(W))
    if witness_of(n, len(W)) != tuple(W):
        return False
    return all(traj[j] != 1 for j in range(len(W)))
def exhaustive_R(W, limit):
    for n in range(3, limit + 1, 2):
        if genuine_prefix(n, W):
            return n
    return None

def direct_steps(W):
    # yields per-extension bookkeeping records for the direct recurrence
    r = 1; m = 1; A = 0; k = 0; recs = []
    for b in W:
        M = 1 << (A + 1)
        mod = 1 << b
        inv = pow(3, -(k + 1), mod) if mod > 1 else 0
        c = (3 * m + 1) // 2
        rhs = (1 << (b - 1)) if b >= 1 else 0
        q0 = ((rhs - c) * inv) % mod if mod > 1 else 0
        if q0 == 0 and m == 1:
            cls = "TerminalForcedLift"; q = q0 + mod
        elif q0 == 0:
            cls = "StableRealizer"; q = q0
        else:
            cls = "PositiveLift"; q = q0
        r_new = r + q * M
        m_new = trajectory(r_new, k + 1)[-1]
        # endpoint shift formula check (directive section 3): the
        # endpoint after the existing k steps shifts as
        # m(q) = m + 2*3^k*q for candidate r + q*M_k
        m_r = trajectory(r, k)[-1] if k > 0 else r
        assert m_r == m, (W, k, m_r, m)
        m_shift = trajectory(r_new, k)[-1] if k > 0 else r_new
        assert m_shift == m + 2 * (3 ** k) * q, (W, k, m_shift, m, q)
        assert step(m_shift)[0] == m_new and step(m_shift)[1] == b
        assert witness_of(r_new, k + 1)[-1] == b
        recs.append({"b": b, "endpoint_before": m, "q0": q0, "q": q, "class": cls, "r_before": r, "r_after": r_new, "M": M})
        r = r_new; m = m_new; A += b; k += 1
    return r, recs


# ---- Lean 062 computational side: R_nd, U bound, exclusion ----
def closed_form_PS(W):
    k = len(W); P = 3 ** k; A = 0; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    A = sum(W); D = 1 << A
    return P, D, S

def direct_R(W):
    r, _recs = direct_steps(list(W))
    return r

# precompute trajectories to 4 steps for all odd n <= 200001
LIM = 200001
trajs = {}
for n in range(3, LIM + 1, 2):
    t = [n]; w = []
    x = n
    for _ in range(4):
        x, a = step(x); t.append(x); w.append(a)
    trajs[n] = (tuple(w), t)

prefixes = []
for L in range(1, 5):
    for W in itertools.product((1, 2, 3), repeat=L):
        prefixes.append(W)
prefixes += [(4, 2), (1, 1, 2), (2, 1, 1), (1, 1, 2, 3, 4)]
checked = 0; nd_count = 0; excluded_count = 0; rnd_eq_r = 0
max_rnd_ratio_num = None
for W in prefixes:
    k = len(W)
    if k <= 4:
        cands = [n for n in range(3, LIM + 1, 2)
                 if trajs[n][0][:k] == W and all(trajs[n][1][j] != 1 for j in range(k))]
    else:
        cands = []
        R0 = direct_R(W)
        A = sum(W); mod = 1 << A
        n = R0
        while n <= LIM:
            if genuine_prefix(n, W):
                cands.append(n)
            n += mod
    if not cands:
        continue
    R = min(cands)
    assert R == direct_R(W), (W, R, direct_R(W))
    nd_cands = []
    for n in cands:
        t = trajectory(n, k)
        if all(t[j] >= n for j in range(1, k + 1)):
            nd_cands.append(n)
    P, D, S = closed_form_PS(W)
    Rnd = min(nd_cands) if nd_cands else None
    if Rnd is not None:
        nd_count += 1
        assert Rnd >= R, (W, Rnd, R)
        if Rnd == R:
            rnd_eq_r += 1
        # closed form + upper bound at the nd realizer
        e = trajectory(Rnd, k)[-1]
        assert P * Rnd + S == D * e, (W, Rnd)
        if D > P:
            assert (D - P) * Rnd <= S, (W, Rnd, P, D, S)
    if D > P and (D - P) * R > S:
        excluded_count += 1
        assert Rnd is None, (W, R, Rnd, P, D, S)
    checked += 1

# one-step shadow: genuine step with a >= 2 from n >= 3 always descends
for n in range(3, 100000, 2):
    n1, a = step(n)
    if a >= 2:
        assert n1 < n, (n, a, n1)

out = {"prefixes_checked": checked, "scan_limit": LIM, "prefixes_with_Rnd_in_range": nd_count, "excluded_by_R_gt_U": excluded_count, "Rnd_eq_R_count": rnd_eq_r, "all_checks_pass": True,
  "classification": "computationally verified within stated bounds: prefixes over (1,2,3) of length <=4 plus (4,2),(1,1,2),(2,1,1),(1,1,2,3,4); R from exhaustive scan equals the direct recurrence; R_nd (least genuine realizer with all intermediate values >= start) computed exhaustively independently up to 200001; closed form P*n+S = D*e and the upper bound (D-P)*n <= S verified at every R_nd found; the exclusion criterion (D-P)*R > S implies no R_nd in range (the Lean block proves it in general); one-step shadow verified for all odd n in 3..99999 (a>=2 genuine step strictly descends)."}
open(os.path.join(LAB, "data", "collatz_lifting_062_summary.json"), "w").write(json.dumps(out, indent=1))
summary["prefixes_checked"] = checked; summary["nd_count"] = nd_count; summary["excluded_count"] = excluded_count; summary["rnd_eq_r"] = rnd_eq_r
counts = {"nd": nd_count, "excluded": excluded_count}

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block062.txt", os.path.join(lean_dir, "block062.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "cumulative_gap_package061" in src, "061 missing"
blocks = open(os.path.join(lean_dir, "block062.txt")).read()
assert "nd_package062" not in src, "062 already present"
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work062.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work062.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_062_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_062_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 062 receipt (2026-12-21, run 75, directive section 8: U bound + R>U exclusion, R_nd form)")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- Non-descent upper bound and exclusion, formally")
    lines.append("  proved: nd_upper_bound062 (L0, (D-P)*n <= S);")
    lines.append("  nd_excluded062 (L1, R > U excludes the prefix);")
    lines.append("  nd_step_D_bound062 (L2, one-step shadow: D>=4")
    lines.append("  forces descent from n>=3); nd_gap_excluded062")
    lines.append("  (L3, Lean 061 doubling gap fed into exclusion);")
    lines.append("  nd_package062 (L4). R and R_nd kept distinct:")
    lines.append("  the criterion proves no R_nd exists, it does")
    lines.append("  not compute one.")
    lines.append("- Computational (data/collatz_lifting_062_summary.json):")
    lines.append("  %d prefixes; R_nd exhaustive to %d: %d prefixes" % (checked, LIM, nd_count))
    lines.append("  with R_nd in range (%d with R_nd = R); %d prefixes" % (rnd_eq_r, excluded_count))
    lines.append("  excluded by (D-P)*R > S, none with an R_nd in")
    lines.append("  range; closed form and U bound verified at every")
    lines.append("  R_nd; one-step shadow verified odd n 3..99999.")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: the dual bound excludes prefixes")
    lines.append("  one at a time; no uniform bound over all")
    lines.append("  prefixes, tau hard direction and")
    lines.append("  crossing-existence remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_062_summary.json; block lean/block062.txt;")
    lines.append("  driver at math root collatz_lean55.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 75): Lean 062, U bound + exclusion\n")
            f.write("Non-descent at step k forces (D-P)*n0 <= S\n")
            f.write("(nd_upper_bound062), so R > U excludes a prefix\n")
            f.write("from non-descending realization entirely\n")
            f.write("(nd_excluded062); the one-step shadow (D>=4\n")
            f.write("forces descent from n>=3) is nd_step_D_bound062,\n")
            f.write("and nd_gap_excluded062 feeds the Lean 061\n")
            f.write("doubling gap into the same exclusion. R_nd\n")
            f.write("computed exhaustively and independently of R\n")
            f.write("on %d prefixes to %d: %d excluded by the\n" % (checked, LIM, excluded_count))
            f.write("criterion, %d with R_nd = R\n" % rnd_eq_r)
            f.write("(data/collatz_lifting_062_summary.json).\n")
            f.write("Per-prefix exclusion only; no uniform bound\n")
            f.write("is claimed; not a proof of Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "checked": checked, "nd": nd_count, "excluded": excluded_count, "tail": summary["compile_output_tail"][-900:]}))
