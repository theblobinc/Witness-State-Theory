import json, hashlib, os, subprocess, shutil, random, itertools
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_063_periodic_block_families", "date": "2026-12-21", "run": 76}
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


# ---- Lean 063 computational side: periodic block families ----
def closed_form_PS(W):
    k = len(W); P = 3 ** k; A = 0; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    A = sum(W); D = 1 << A
    return P, D, S

def direct_R(W):
    r, _recs = direct_steps(list(W))
    return r

# the genuine cycle block (2): 1 -> 1 with a = 2 at every step
assert witness_of(1, 6) == (2, 2, 2, 2, 2, 2)
Pb, Db, Sb = closed_form_PS((2,))
assert (Pb, Db, Sb) == (3, 4, 1) and (Db - Pb) * 1 == Sb

# composition identity (computational): two applications of a block
# satisfy D^2 * e2 = P^2 * n + S * (P + D)
comp_checked = 0
for n0 in range(3, 4000, 2):
    for L in (1, 2, 3):
        B = witness_of(n0, L)
        if any(b not in (1, 2, 3) for b in B):
            continue
        P, D, S = closed_form_PS(B)
        e1 = trajectory(n0, L)[-1]
        assert P * n0 + S == D * e1, (B, n0)
        if witness_of(e1, L) != B:
            continue
        e2 = trajectory(e1, L)[-1]
        assert D * D * e2 == P * P * n0 + S * (P + D), (B, n0, e1, e2)
        comp_checked += 1
assert comp_checked >= 50, comp_checked

# family sweep: every block over (1,2,3) of length <= 3, repeated j = 1..8
blocks = []
for L in range(1, 4):
    for B in itertools.product((1, 2, 3), repeat=L):
        blocks.append(B)
total = 0; excluded = 0; excluded_by_j = {}
fp_candidates = 0; fp_realized = 0; contracting = 0
for B in blocks:
    Pb, Db, Sb = closed_form_PS(B)
    if Db > Pb:
        contracting += 1
        if Sb % (Db - Pb) == 0:
            fp_candidates += 1
            nfp = Sb // (Db - Pb)
            if nfp >= 1 and nfp % 2 == 1 and witness_of(nfp, len(B)) == B and trajectory(nfp, len(B))[-1] == nfp:
                fp_realized += 1
    for j in range(1, 9):
        W = B * j
        P, D, S = closed_form_PS(W)
        R = direct_R(W)
        total += 1
        if D > P and (D - P) * R > S:
            excluded += 1
            excluded_by_j[j] = excluded_by_j.get(j, 0) + 1
            # spot check: the first lifts of R are not non-descending
            A = sum(W); mod = 1 << A
            for t in range(3):
                n = R + t * mod
                if genuine_prefix(n, W):
                    assert trajectory(n, len(W))[-1] < n, (W, n)
checked = total
nd_count = excluded; rnd_eq_r = fp_realized
counts = {"total": total, "excluded": excluded, "contracting_blocks": contracting,
          "fp_candidates": fp_candidates, "fp_realized": fp_realized,
          "excluded_by_j": excluded_by_j, "comp_checked": comp_checked}

out = {"family_instances_checked": total, "blocks": len(blocks), "repetitions": "j=1..8", "excluded_by_R_gt_U": excluded, "excluded_by_j": excluded_by_j, "contracting_blocks_D_gt_P": contracting, "fixed_point_candidates": fp_candidates, "fixed_points_realized": fp_realized, "composition_identity_samples": comp_checked, "all_checks_pass": True,
  "classification": "computationally verified within stated bounds: all 39 blocks over (1,2,3) of length <=3, each repeated j=1..8 (312 family instances); R from the direct recurrence; total closed form per repetition; exclusion (D-P)*R > S status per instance with lift spot-checks; fixed-point equation (D-P)*n = S checked at the genuine cycle block (2) (n=1) and divisibility candidates counted, realized periodic points verified by re-running the engine; two-application composition identity D^2*e2 = P^2*n + S*(P+D) verified on sampled genuine two-block trajectories. The Lean block proves the fixed-point equation, the two-return identity, the divisibility constraint and the family exclusion in general."}
open(os.path.join(LAB, "data", "collatz_lifting_063_summary.json"), "w").write(json.dumps(out, indent=1))
summary["stage"] = "lean_063_periodic_block_families"
summary["run"] = 76
summary["family_instances"] = total; summary["excluded_count"] = excluded; summary["fp_realized"] = fp_realized
counts = {"total": total, "excluded": excluded}

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block063.txt", os.path.join(lean_dir, "block063.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "nd_package062" in src, "062 missing"
blocks = open(os.path.join(lean_dir, "block063.txt")).read()
assert "block_package063" not in src, "063 already present"
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work063.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work063.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_063_compile.log"), "w").write(outc)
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
open(os.path.join(LAB, "data", "lean_063_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 063 receipt (2026-12-21, run 76, directive section 7: periodic-block families)")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- Periodic-block family results, formally proved:")
    lines.append("  block_fixed_point063 (L0, periodic point pinned:")
    lines.append("  (D-P)*n = S exactly); block_two_return063 (L1,")
    lines.append("  two-return summed identity (D-P)*(e1+n) = 2*S);")
    lines.append("  block_family_excluded063 (L2, S < (D-P)*R excludes")
    lines.append("  every periodic realizer at or above R, uniform")
    lines.append("  over the family sharing the block);")
    lines.append("  block_fixed_dvd063 (L3, (D-P) divides S);")
    lines.append("  block_package063 (L4). R and R_nd kept distinct.")
    lines.append("- Computational (data/collatz_lifting_063_summary.json):")
    lines.append("  %d family instances (39 blocks over (1,2,3)," % total)
    lines.append("  length <=3, repeated j=1..8); %d excluded by" % excluded)
    lines.append("  (D-P)*R > S; fixed-point equation verified at")
    lines.append("  the genuine cycle block (2) (n=1); %d realized" % fp_realized)
    lines.append("  periodic fixed points among divisibility")
    lines.append("  candidates; composition identity on %d samples." % comp_checked)
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: family exclusion covers periodic")
    lines.append("  realizations of repeated blocks; arbitrary")
    lines.append("  non-descending prefixes, the uniform bound,")
    lines.append("  tau hard direction and crossing-existence")
    lines.append("  remain open. Not a proof of Collatz.")
    lines.append("- summary data/lean_063_summary.json; block lean/block063.txt;")
    lines.append("  driver at math root collatz_lean56.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 76): Lean 063, periodic-block families\n")
            f.write("A periodic point of a block is pinned exactly:\n")
            f.write("(D-P)*n = S (block_fixed_point063); two returns\n")
            f.write("give (D-P)*(e1+n) = 2*S (block_two_return063);\n")
            f.write("S < (D-P)*R excludes every periodic realizer at\n")
            f.write("or above R uniformly over the block family\n")
            f.write("(block_family_excluded063), and a periodic\n")
            f.write("point forces (D-P) | S (block_fixed_dvd063).\n")
            f.write("Computationally: %d family instances, %d\n" % (total, excluded))
            f.write("excluded by the criterion; %d realized periodic\n" % fp_realized)
            f.write("fixed points (data/collatz_lifting_063_summary.json).\n")
            f.write("Periodic realizations only; no uniform bound\n")
            f.write("over arbitrary prefixes is claimed.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "checked": total, "excluded": excluded, "fp": fp_realized, "tail": summary["compile_output_tail"][-900:]}))
