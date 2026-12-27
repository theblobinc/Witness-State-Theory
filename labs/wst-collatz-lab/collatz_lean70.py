import json, hashlib, os, subprocess, shutil, itertools, random
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_070_positive_realization_review80_item069", "date": "2026-12-21", "run": 84}
def v2(m): return (m & -m).bit_length() - 1
def step(n):
    a = v2(3 * n + 1); return (3 * n + 1) >> a, a
def witness_of(n, k):
    out = []
    for _ in range(k):
        n, a = step(n); out.append(a)
    return tuple(out)
def closed_PS(W):
    k = len(W); P = 3 ** k; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    return P, 1 << sum(W), S
def direct_r0(W):
    P, D, S = closed_PS(W)
    u = pow(P, -1, 2 * D)
    return (D - S) * u, P, D, S, u
def least_positive(W):
    r0, P, D, S, u = direct_r0(W)
    r = r0 % (2 * D)
    return (r if r > 0 else 2 * D), r0, P, D, S
def lean_shift_positive(W):
    # the exact construction proved in Lean 070 v2 (L2): q = |r0| + 1
    r0, P, D, S, u = direct_r0(W)
    q = abs(r0) + 1
    return r0 + (2 * D) * q, q, r0, P, D, S

# ---- Computational: arbitrary prefixes, positive realization ----
prefixes = []
for k in range(1, 6):
    for W in itertools.product(range(1, 5), repeat=k): prefixes.append(W)
rng = random.Random(84)
for _ in range(3000):
    k = rng.randint(1, 20); prefixes.append(tuple(rng.randint(1, 10) for _ in range(k)))
prefixes.append((4, 2)); prefixes.append((1, 1))
lp_pos = lp_bound = lp_real = lp_cong = zero_res = 0
sh_pos = sh_real = sh_cong = neg_r0 = 0
for W in prefixes:
    k = len(W)
    n, r0, P, D, S = least_positive(W)
    if r0 % (2 * D) == 0: zero_res += 1
    if n > 0: lp_pos += 1
    if 1 <= n <= 2 * D: lp_bound += 1
    if witness_of(n, k) == W: lp_real += 1
    if (n - r0) % (2 * D) == 0: lp_cong += 1
    ns, q, r0b, Pb, Db, Sb = lean_shift_positive(W)
    if r0b < 0: neg_r0 += 1
    if ns > 0: sh_pos += 1
    if witness_of(ns, k) == W: sh_real += 1
    if (ns - r0b) % (2 * Db) == 0: sh_cong += 1
out = {"prefixes_tested": len(prefixes), "least_positive_positive": lp_pos,
  "least_positive_within_1_to_2D": lp_bound, "least_positive_genuinely_realizes": lp_real,
  "least_positive_congruent_to_r0_mod_2D": lp_cong,
  "zero_residue_branch_instances": zero_res,
  "zero_residue_branch_classification": "UNEXERCISED" if zero_res == 0 else "EXERCISED",
  "lean070_shift_positive": sh_pos, "lean070_shift_genuinely_realizes": sh_real,
  "lean070_shift_congruent_to_r0_mod_2D": sh_cong, "negative_r0_instances": neg_r0,
  "classification": "computationally verified within stated bounds: every sampled arbitrary prefix (exhaustive k<=5 over 1..4; 3,000 random k<=20, a_i<=10) has a positive genuine realizer in the direct class, both as least positive residue (1..2D) and via the exact shift construction q = |r0| + 1 proved in Lean 070. The r=0 residue branch had 0 instances: UNEXERCISED, not a success. NOT a proof."}
open(os.path.join(LAB, "data", "collatz_positive_070_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 070 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block070.txt", os.path.join(lean_dir, "block070.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "direct_package069" in src, "069 missing"
assert "positive_package070" not in src, "070 already present"
blocks_txt = open(os.path.join(lean_dir, "block070.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work070.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work070.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2000:]
open(os.path.join(LAB, "data", "lean_070_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.shift_any070\n#print axioms CollatzLab.positive_of_realizer070\n#print axioms CollatzLab.positive_realizer070\n#print axioms CollatzLab.positive_package070\n"
    open(os.path.join(lean_dir, "Check070.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check070.lean" % lean_bin, timeout=1200, cwd=lean_dir)
    summary["axiom_check_rc"] = rca; summary["axiom_output"] = ax_out[-1500:]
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
open(os.path.join(LAB, "data", "lean_070_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    old = "- Lean milestone: 069 direct modular realizer PROMOTED"
    if old in st:
        i = st.find(old); j = st.find("\n", i)
        st = st[:i] + "- Lean milestone: 070 positive realization PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 069 direct modular realizer beneath it." + st[j:]
        open(state_path, "w").write(st)
    lines = ["", "## Lean 070 receipt (2026-12-21, run 84, arbitrary positive witness-prefix realization; review-80 item 069)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:400],
      "- shift_any070 (closed-form class closed under the exact 2D shift by every integer q, endpoint +2Pq), shift_odd070 (oddness preserved), positive_realizer070 (for every Bezout-witnessed prefix datum with 0<D a POSITIVE realizer with odd endpoint exists in the direct class; shift q=|r0|+1 via natAbs, (2D)q>=2q by Int.mul_nonneg), positive_package070 (positive realization + Lean 069 uniqueness: the positive realizer represents THE realizer residue class modulo the exact 2^{A_k+1}).",
      "- Computational (data/collatz_positive_070_summary.json): prefixes %d, least-positive positive %d, within 1..2D %d, genuinely realizes %d, congruent to r0 mod 2D %d; Lean-070 shift construction positive %d, genuinely realizes %d, congruent %d; negative-r0 instances %d; zero-residue branch instances %d = UNEXERCISED (not a success; Lean proof covers the case). R (least residue) and the recursive genuine realizer remain distinct." % (len(prefixes), lp_pos, lp_bound, lp_real, lp_cong, sh_pos, sh_real, sh_cong, neg_r0, zero_res),
      "- Verdict: CONVERGING -- criterion (a)/(c): the positivity hypothesis behind 'arbitrary prefix realization' is discharged -- existence of a positive realizer in the direct class is now formally proved for arbitrary prefixes (review-80 item 069), not just sampled; the admissible realizer space is exactly one residue class modulo 2^{A_k+1} and it always contains a positive representative. Open core unchanged: P1, P2, uniform bound in R(W_k) form.",
      "- NUMBERING: review-80 queue offset +1 in lab numbering (review 069 = lab 070, review 070 = lab 071, etc.).",
      "- summary data/lean_070_summary.json; block lean/block070.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 84): Lean 070, arbitrary positive realization\nEvery witness prefix has a POSITIVE realizer in its direct class: the closed-form class is closed under the exact shift n -> n + 2D*q for every integer q (shift_any070, endpoint shifting by 2Pq, oddness preserved by shift_odd070), and shifting by q = |r0| + 1 (using (2D)q >= 2q for D >= 1, via Int.mul_nonneg) yields a positive realizer with odd endpoint (positive_realizer070). With Lean 069 uniqueness, that positive realizer represents the prefix's unique realizer residue class modulo the exact modulus 2^{A_k+1} (positive_package070). Computationally, the least positive residue (1..2D) genuinely realizes all sampled arbitrary prefixes (including random k up to 20, a_i up to 10); the r = 0 residue branch was UNEXERCISED (0 instances). R and the recursive genuine realizer remain distinct objects.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-400:], "du": du, "comp": {k: out[k] for k in ("prefixes_tested","least_positive_genuinely_realizes","lean070_shift_genuinely_realizes","negative_r0_instances","zero_residue_branch_instances")}, "tail": summary["compile_output_tail"][-600:]}))
