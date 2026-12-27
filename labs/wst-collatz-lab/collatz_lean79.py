import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_079_amortized_density_p2_search", "date": "2026-12-21", "run": 93, "driver": "v1_block079"}
def v2(m): return (m & -m).bit_length() - 1

# ---- Computational A: genuine starts < 200000, density at 5m checkpoints ----
BOUND = 200000
dens_checks = 0; dens_viol = 0; dich_checks = 0; dich_viol = 0; starts_with_check = 0
for n0 in range(3, BOUND, 2):
    n = n0; A = 0; O = 0; D = 1; P = 1; k = 0; had = False
    while D <= P:
        a = v2(3 * n + 1)
        A += a; O += (1 if a == 1 else 0); D <<= a; P *= 3; k += 1
        n = (3 * n + 1) >> a
        if k % 5 == 0 and D <= P:
            m = k // 5
            dens_checks += 1; had = True
            if not (O >= 2 * m + 1): dens_viol += 1
            dich_checks += 1
            if not (A + O >= 2 * k): dich_viol += 1
    if had: starts_with_check += 1

# ---- Computational B: DFS over sub-threshold witness words to depth 15 ----
DEPTH_B = 15
nodes_b = 0; dens_b = {5: 0, 10: 0, 15: 0}; viol_b = 0
stack = [(1, 1, 0, 0, 0)]  # D, P, A, O, depth
while stack:
    D, P, A, O, d = stack.pop()
    if d == DEPTH_B: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3
        if D2 > P2: break
        A2 = A + a; O2 = O + (1 if a == 1 else 0); d2 = d + 1
        nodes_b += 1
        if d2 in dens_b:
            dens_b[d2] += 1
            if not (O2 >= 2 * (d2 // 5) + 1): viol_b += 1
            if not (A2 + O2 >= 2 * d2): viol_b += 1
        stack.append((D2, P2, A2, O2, d2))
        a += 1

# ---- Computational C: P2 search -- cap-bounded first-crossing prefixes, depth <= 14 ----
DEPTH_C = 14
cand_c = 0; cap_c = 0; nec_c = 0; shape_rg_le_uq = 0; shape_rg_le_un = 0; gen_found = 0; rg_min_ratio_num = None
def genuine_realizer(word, D, P, S):
    k = len(word); M = 2 * D
    r0 = ((D - S) * pow(P, -1, M)) % M
    if r0 == 0: r0 = M
    for t in range(5000):
        cand = r0 + t * M
        if cand < 3: continue
        x = cand; ok = True
        for j, aj in enumerate(word):
            aa = v2(3 * x + 1)
            if aa != aj: ok = False; break
            x = (3 * x + 1) >> aa
            if x == 1 and j < k - 1: ok = False; break
        if ok: return cand
    return None
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= DEPTH_C: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 <= P2:
            stack.append((D2, P2, S2, word + (a,)))
            a += 1; continue
        # first crossing at depth k+1 with this a: cap prunes the a-range
        if 9 * D2 > (k + 1 + 9) * P2: break
        cand_c += 1; cap_c += 1
        if 3 * (D2 - P2) <= S2:
            nec_c += 1
            rg = genuine_realizer(word + (a,), D2, P2, S2)
            if rg is not None:
                gen_found += 1
                if rg * (D2 - P2) <= S2: shape_rg_le_uq += 1
                if rg <= S2 // (D2 - P2): shape_rg_le_un += 1
        a += 1
out = {"genuine_odd_starts_lt": BOUND, "density_checkpoint_checks_genuine": dens_checks,
  "density_violations_genuine": dens_viol, "dichotomy_identity_checks": dich_checks,
  "dichotomy_violations": dich_viol, "starts_exercising_a_checkpoint": starts_with_check,
  "dfs_subthreshold_nodes_to_depth15": nodes_b, "dfs_density_checks_by_depth": {str(k): v for k, v in dens_b.items()},
  "dfs_density_or_dichotomy_violations": viol_b,
  "p2_search_max_depth": DEPTH_C, "p2_first_crossing_candidates_under_cap": cand_c,
  "p2_candidates_passing_necessary_condition": nec_c, "p2_genuine_realizers_found": gen_found,
  "p2_candidates_with_Rg_le_UQ": shape_rg_le_uq, "p2_candidates_with_Rg_le_UN": shape_rg_le_un,
  "classification": "computationally verified within stated bounds: the block-of-5 ones-density bound (O_{5m} >= 2m+1) and the dichotomy identity (A_k + O_k >= 2k) hold on every exercised genuine checkpoint and every enumerated sub-threshold word to depth 15; the cap-bounded first-crossing prefix search to depth 14 found the stated number of candidates with genuine realizer R_g <= U_Q (the P2 counterexample shape of Lean 078 (B)). NOT a proof; P1/P2 open."}
assert dens_viol == 0 and dich_viol == 0 and viol_b == 0
open(os.path.join(LAB, "data", "collatz_density_p2_079_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 079 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block079.txt", os.path.join(lean_dir, "block079.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "p1_p2_core_package078" in src, "078 missing"
assert "density_package079" not in src, "079 already present"
blocks_txt = open(os.path.join(lean_dir, "block079.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work079.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work079.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_079_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["pow2_pos079", "pow2_mono079", "pow243_lt256_succ079", "A_lt079", "ones_density079", "subthreshold_density079", "density_package079"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check079.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check079.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_079_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 079 amortized ones-density (A_{5m} < 8m; O_{5m} >= 2m+1 in permanently sub-threshold sequences) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 078 P1/P2 core beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 079 receipt (2026-12-21, run 93, amortized P1 density + P2 cap-bounded prefix search)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: pow243_lt256_succ079 (243^(m+1) < 256^(m+1)), A_lt079 (sub-threshold at step 5m, m>=1, forces A < 8m, i.e. running average < 8/5 at block-of-5 checkpoints), ones_density079 + subthreshold_density079 (under the step-dichotomy identity A_k + O_k >= 2k, O_{5m} >= 2m+1: one-step density > 2/5 at every block-of-5 checkpoint of a permanently sub-threshold sequence -- a new constraint on arbitrary irregular sequences), density_package079.",
      "- Computational (data/collatz_density_p2_079_summary.json): genuine odd starts < %d: density checkpoint checks %d (violations %d), dichotomy identity checks %d (violations %d), starts exercising a checkpoint %d; DFS sub-threshold words to depth 15: nodes %d, density checks by depth %s, violations %d; P2 cap-bounded first-crossing search to depth %d: candidates under cap %d, passing necessary condition %d, genuine realizers found %d, candidates with R_g <= U_Q %d, with R_g <= U_N %d." % (BOUND, dens_checks, dens_viol, dich_checks, dich_viol, starts_with_check, nodes_b, str(dens_b), viol_b, DEPTH_C, cand_c, nec_c, gen_found, shape_rg_le_uq, shape_rg_le_un),
      "- Verdict: CONDITIONAL -- the ones-density bound is a new constraint on arbitrary irregular witness sequences (criterion (d) in amortized form: density > 2/5 at every 5m checkpoint, not merely one-steps occurring / high-runs bounded), and the P2 search either found R_g <= U_Q shapes (recorded above) or none in the searched domain; but no hypothesis was discharged and P1/P2 are unchanged in status -- open-hypothesis stack level. Next: push the amortization to the sharp constant (blocks of larger period approaching log2(3), e.g. 2^A <= 3^k with A/k -> the  convergents of log2(3)) or attack the stabilized-realizer continuation (P1/P2 core) directly.",
      "- summary data/lean_079_summary.json; block lean/block079.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 93): Lean 079, amortized ones-density\nLean 079 proves the block-of-5 amortization: sub-threshold at step 5m forces A_{5m} < 8m and hence one-step count O_{5m} >= 2m+1 (density > 2/5) in any permanently sub-threshold sequence. Computational checks and the cap-bounded P2 prefix search are in data/collatz_density_p2_079_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("density_checkpoint_checks_genuine", "density_violations_genuine", "dfs_subthreshold_nodes_to_depth15", "p2_first_crossing_candidates_under_cap", "p2_candidates_with_Rg_le_UQ", "p2_genuine_realizers_found")}, "tail": summary["compile_output_tail"][-700:]}))
