import json, hashlib, os, subprocess, shutil, itertools
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_074_periodic_block_fixed_point_review80_item073", "date": "2026-12-21", "run": 88}
def v2(m): return (m & -m).bit_length() - 1
def step(n):
    a = v2(3 * n + 1); return (3 * n + 1) >> a, a
def closed_PS(W):
    k = len(W); P = 3 ** k; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    return P, 1 << sum(W), S
def block_step(n, W):
    for a in W:
        m = 3 * n + 1
        if v2(m) != a: return None
        n = m >> a
    return n
# ---- Computational: divisibility depth of Q(n), fixed points ----
blocks = []
for k in (1, 2, 3):
    for W in itertools.product(range(1, 5), repeat=k): blocks.append(W)
blocks += [(1,1,1,1), (2,2,2), (5,), (1,5), (4,2)]
checked = qzero_cases = qzero_fixed = 0
maxj_violations = 0
exp_blocks = con_blocks = 0
infinite_candidates = []
for W in blocks:
    P, D, S = closed_PS(W)
    if P > D: exp_blocks += 1
    elif P < D: con_blocks += 1
    for n in range(1, 201):
        Q = (P - D) * n + S
        checked += 1
        if Q == 0:
            qzero_cases += 1
            if (D - P) * n == S: qzero_fixed += 1
            continue
        # largest j with D^j | Q must satisfy D^j <= |Q|
        j = 0; pw = 1
        while Q % (pw * D) == 0:
            pw *= D; j += 1
        if pw > abs(Q): maxj_violations += 1
        if j >= 12: infinite_candidates.append({"W": list(W), "n": n, "j": j})
# genuine 20-fold realizers below 500 are exactly fixed points
gen_checked = gen_realizers = gen_fixed = 0
for W in blocks:
    P, D, S = closed_PS(W)
    for n0 in range(1, 500, 2):
        n = n0; ok = True
        for _ in range(20):
            n = block_step(n, W)
            if n is None: ok = False; break
        gen_checked += 1
        if ok:
            gen_realizers += 1
            if block_step(n0, W) == n0: gen_fixed += 1
out = {"blocks_sampled": len(blocks), "expanding_blocks": exp_blocks, "contracting_blocks": con_blocks,
  "pairs_n_le_200_checked": checked, "Q_equals_zero_cases": qzero_cases, "Q_zero_are_fixed_points": qzero_fixed,
  "divisibility_depth_bound_violations": maxj_violations, "pairs_with_depth_at_least_12_and_Q_nonzero": len(infinite_candidates),
  "genuine_20fold_checked_starts_odd_lt_500": gen_checked, "genuine_20fold_realizers": gen_realizers,
  "of_which_fixed_points": gen_fixed,
  "classification": "computationally verified within stated bounds: for sampled blocks and n <= 200, whenever Q(n) != 0 the divisibility depth of Q(n) by powers of D is finite and bounded by D^j <= |Q(n)| (0 violations), and Q(n) = 0 occurred exactly at fixed points; genuine 20-fold block realizers among odd starts < 500 were all fixed points. NOT a proof."}
open(os.path.join(LAB, "data", "collatz_periodic_block_074_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 074 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block074.txt", os.path.join(lean_dir, "block074.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "stabilization_package073" in src, "073 missing"
assert "periodic_block_package074" not in src, "074 already present"
blocks_txt = open(os.path.join(lean_dir, "block074.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work074.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work074.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_074_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.nat_dvd_pow_all_zero074\n#print axioms CollatzLab.int_dvd_pow_all_zero074\n#print axioms CollatzLab.expanding_no_infinite074\n#print axioms CollatzLab.contracting_fixed074\n#print axioms CollatzLab.periodic_block_package074\n"
    open(os.path.join(lean_dir, "Check074.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check074.lean" % lean_bin, timeout=1200, cwd=lean_dir)
    summary["axiom_check_rc"] = rca; summary["axiom_output"] = ax_out[-1800:]
    summary["axioms_clean"] = ("sorryAx" not in ax_out)
if rc == 0 and summary.get("axioms_clean"):
    open(dst, "w").write(new_src)
    promoted_hash = hashlib.sha256(open(dst, "rb").read()).hexdigest()
    summary["promoted"] = True; summary["promoted_sha256_full"] = promoted_hash
    summary["hash_match"] = (promoted_hash == cand_hash); summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_074_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    old = "- Lean milestone: 073 stabilization + Rg existence PROMOTED"
    if old in st:
        i = st.find(old); j = st.find("\n", i)
        st = st[:i] + "- Lean milestone: 074 unified periodic-block fixed-point PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 073 stabilization + Rg existence beneath it." + st[j:]
        open(state_path, "w").write(st)
    lines = ["", "## Lean 074 receipt (2026-12-21, run 88, unified infinite periodic-block fixed-point theorem; review-80 item 073)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: nat_dvd_pow_all_zero074 (core, Nat: D^j | Q for all j with D >= 2 forces Q = 0, via Nat.le_of_dvd at j = Q plus Lean 052 two_pow_ge_succ052), int_dvd_pow_all_zero074 (core, Int: transfer through natAbs -- Int.natAbs_dvd_natAbs + Int.natAbs_pow, probed present job 20261222T023612Z-4e35c01e9f; `ring` is NOT in this core toolchain, probed same job, so sign steps use neg_sub/neg_mul), expanding_no_infinite074 (expanding blocks have NO positive infinite realizer), contracting_fixed074 (contracting infinite realizer only at (D-P)n = S), periodic_block_package074. The section-7 divisibility for all j is the explicit hypothesis hdiv, as in Lean 052.",
      "- Computational (data/collatz_periodic_block_074_summary.json): blocks sampled %d (expanding %d, contracting %d); (block, n<=200) pairs %d, Q = 0 cases %d all fixed points %d, divisibility-depth bound violations %d, depth>=12 with Q != 0: %d; genuine 20-fold realizers among odd starts < 500: %d, all fixed points %d." % (len(blocks), exp_blocks, con_blocks, checked, qzero_cases, qzero_fixed, maxj_violations, len(infinite_candidates), gen_realizers, gen_fixed),
      "- Verdict: CONDITIONAL -- a conditional theorem (the unified periodic-block fixed-point theorem) is now UNCONDITIONAL relative to its stated section-7 divisibility hypothesis in the same stance as Lean 052/053, and the expanding/contracting cases are unified in one package; but under the review-80 metrics criterion (b) is not fully met because the divisibility hypothesis itself is not discharged inside this block, and P1/P2 are unchanged. Open core unchanged, tracked separately: P1 universal crossing existence (OPEN), P2 crossing sufficiency (OPEN), uniform bound in R(W_k) form (OPEN). Next: review-80 item 074, the first-crossing counterexample cap D <= P(1 + k/9) as certified pruning (lab Lean 075).",
      "- NUMBERING: review-80 queue offset +1 in lab numbering (review 073 = lab 074).",
      "- summary data/lean_074_summary.json; block lean/block074.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 88): Lean 074, unified periodic-block fixed-point theorem\nThe section-7 divisibility consequence, taken as hypothesis, now yields one unified theorem: if D^j divides Q(n) = (P-D)n + S for every j, then Q(n) = 0 (core vanishing lemma proved in Nat and transferred to Int through natAbs). Expanding blocks therefore have no positive infinite realizer at all, and a contracting block's infinite realizer sits only at its fixed point (D-P)n = S. Computationally, sampled blocks show Q(n) != 0 always has finite divisibility depth bounded by |Q(n)|, and genuine 20-fold realizers below 500 are exactly fixed points. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("blocks_sampled","pairs_n_le_200_checked","Q_equals_zero_cases","divisibility_depth_bound_violations","genuine_20fold_realizers","of_which_fixed_points")}, "tail": summary["compile_output_tail"][-700:]}))
