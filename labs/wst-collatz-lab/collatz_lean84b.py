import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_084_density_modulus_outgrowth", "date": "2026-12-21", "run": 98, "driver": "v2_block084b"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r

# ---- A: genuine starts < 100000: density on every non-crossing prefix ----
BOUND = 100000
pref_checks = 0; dens_viol = 0; block_checks = 0; block_viol = 0
crossings_seen = 0
for n0 in range(3, BOUND, 2):
    n = n0; A = 0; k = 0; h = 0
    while n > 1:
        a = v2(3 * n + 1); A += a; k += 1
        if a >= 2: h += 1
        D = 1 << A; P = 3 ** k
        if D > P:
            crossings_seen += 1
            break
        pref_checks += 1
        if not (h < k): dens_viol += 1
        if k % 5 == 0:
            block_checks += 1
            if not (h < 3 * (k // 5)): block_viol += 1
        n = (3 * n + 1) >> a

# ---- B: abstract non-crossing word enumeration (DFS, a in 1..8, len <= 15) ----
abs_nodes = 0; abs_dens_viol = 0; abs_block_checks = 0; abs_block_viol = 0
abs_cross_children = 0; max_len = 0
stack = [(1, 1, 0, 0, 0)]  # D, P, A, k, h
while stack:
    D, P, A, k, h = stack.pop()
    if k >= 1:
        abs_nodes += 1; max_len = max(max_len, k)
        if not (h < k): abs_dens_viol += 1
        if k % 5 == 0:
            abs_block_checks += 1
            if not (h < 3 * (k // 5)): abs_block_viol += 1
    if k == 15: continue
    for a in range(1, 9):
        D2 = D << a; P2 = P * 3
        if D2 > P2:
            abs_cross_children += 1
        else:
            stack.append((D2, P2, A + a, k + 1, h + (1 if a >= 2 else 0)))

# ---- C: stabilized bases: no-jump continuations, modulus outgrowth ----
bases = []
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= 1:
        R = residue_realizer(D, P, S)
        if 2 * D > R: bases.append((D, P, S, word, R))
    if k == 8: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 > P2 and k >= 4: break
        stack.append((D2, P2, S2, word + (a,)))
        a += 1
        if a > 6: break
nj_nodes = 0; nj_viol = 0; outg_checks = 0; outg_viol = 0
for (D0, P0, S0, w0, R0) in bases:
    M0 = 2 * D0
    frontier = [(D0, P0, S0, R0, 0)]
    depth = 0
    while frontier and depth < 4:
        nxt = []
        for (D, P, S, R, Aextra) in frontier:
            M = 2 * D
            for a in range(1, 5):
                D2 = D << a; P2 = P * 3; S2 = 3 * S + D
                R2 = residue_realizer(D2, P2, S2)
                t = (R2 - R) // M
                if t == 0:
                    nj_nodes += 1
                    M2 = 2 * D2; A2 = Aextra + a
                    if not (R2 == R and R < M2): nj_viol += 1
                    outg_checks += 1
                    if not (M0 * (1 << A2) > A2 and M2 > M0): outg_viol += 1
                    if D2 <= P2:
                        nxt.append((D2, P2, S2, R2, A2))
        frontier = nxt; depth += 1
out = {"genuine_odd_starts_lt": BOUND, "genuine_noncrossing_prefix_checks": pref_checks,
  "genuine_density_violations_h_ge_k": dens_viol, "genuine_block_checks_len_mult_5": block_checks,
  "genuine_block_violations_h_ge_3m": block_viol, "genuine_first_crossings_seen": crossings_seen,
  "abstract_noncrossing_words_len_le_15": abs_nodes, "abstract_max_noncrossing_len": max_len,
  "abstract_density_violations": abs_dens_viol, "abstract_block_checks": abs_block_checks,
  "abstract_block_violations": abs_block_viol, "abstract_crossing_children": abs_cross_children,
  "stabilized_base_words": len(bases), "no_jump_continuation_nodes": nj_nodes,
  "no_jump_violations": nj_viol, "modulus_outgrowth_checks": outg_checks, "modulus_outgrowth_violations": outg_viol,
  "classification": "computationally verified within stated bounds: every non-crossing prefix of every genuine odd start < 100000 and every abstract non-crossing word (a in 1..8, length <= 15) satisfies coarse density h < k and block density h < 3m at length 5m; no-jump continuations from stabilized bases keep R fixed with strictly growing modulus exceeding Aextra. NOT a proof; P1/P2 open."}
assert dens_viol == 0 and block_viol == 0 and abs_dens_viol == 0 and abs_block_viol == 0 and nj_viol == 0 and outg_viol == 0
assert pref_checks > 50000 and abs_nodes > 100 and nj_nodes > 0
open(os.path.join(LAB, "data", "collatz_density_084_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 084 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block084b.txt", os.path.join(lean_dir, "block084b.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "mixed_package083" in src, "083 missing"
assert "continuation_package084" not in src, "084 already present"
blocks_txt = open(os.path.join(lean_dir, "block084b.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work084b.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work084b.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_084_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["pow_pos084", "pow2_strict084", "block_ratio084", "pow34_084", "density084", "density_block084", "modulus_outgrows084", "no_jump_stable084", "jump_exits084", "continuation_package084"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check084b.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check084b.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_084_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 084 stabilized-continuation core (strict pow2 monotonicity; block ratio 3^(5m) < 2^(8m); coarse density h < k and block density h < 3m in non-crossing prefixes; modulus outgrowth M*2^A > B once A >= B; no-jump stabilization persists; a jump exits the band) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 083 mixed chains beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 084 receipt (2026-12-21, run 98, stabilized-continuation core: density + modulus outgrowth, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: pow2_strict084 (a < b implies 2^a < 2^b), block_ratio084 (3^(5(m+1)) < 2^(8(m+1)) from 243 < 256), pow34_084 (3^(k+1) < 4^(k+1)), density084 (non-crossing prefix, k >= 1: h < k, so some a_j = 1), density_block084 (non-crossing prefix of length 5(m+1): h < 3(m+1), high-step density < 3/5), modulus_outgrows084 (A >= B implies M*2^A > B), no_jump_stable084 (R < M, A >= 1: R < M*2^A), jump_exits084 (t >= 1: M <= R + M*t), continuation_package084.",
      "- Computational (data/collatz_density_084_summary.json): genuine odd starts < %d: non-crossing prefix checks %d (density violations %d), block checks at lengths multiple of 5: %d (violations %d), first crossings seen %d; abstract non-crossing words (a in 1..8, length <= 15): %d nodes, max length %d, density violations %d, block checks %d (violations %d), crossing children %d; stabilized bases %d, no-jump continuation nodes %d (violations %d), modulus outgrowth checks %d (violations %d)." % (BOUND, pref_checks, dens_viol, block_checks, block_viol, crossings_seen, abs_nodes, max_len, abs_dens_viol, abs_block_checks, abs_block_viol, abs_cross_children, len(bases), nj_nodes, nj_viol, outg_checks, outg_viol),
      "- Verdict: CONDITIONAL -- new constraints on arbitrary irregular witness sequences (criterion (d)): any permanently non-crossing sequence has a_j = 1 density > 2/5 in every length-5m window prefix and its stabilized no-jump modulus outgrows every fixed bound; but no hypothesis was discharged and P1/P2 are unchanged -- open-hypothesis stack level. Next: combine the density bound with the S-growth / high-run machinery (078) toward an amortized crossing argument, or push the cap-bounded P2 prefix search (R_g <= U_Q instances).",
      "- summary data/lean_084_summary.json; block lean/block084b.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 98): Lean 084, stabilized-continuation core\nLean 084 proves density bounds for non-crossing prefixes (coarse h < k; block form h < 3m at length 5m, from 3^5=243 < 256=2^8) and modulus outgrowth for no-jump stabilized continuations (M*2^A exceeds any B once A >= B; a jump exits the stabilized band). Computational distributions are in data/collatz_density_084_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("genuine_noncrossing_prefix_checks", "abstract_noncrossing_words_len_le_15", "no_jump_continuation_nodes", "genuine_block_checks_len_mult_5")}, "tail": summary["compile_output_tail"][-700:]}))
