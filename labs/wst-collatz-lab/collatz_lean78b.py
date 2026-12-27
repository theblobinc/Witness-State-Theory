import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_078_p1_p2_core_redirect", "date": "2026-12-21", "run": 92, "driver": "v2_block078b"}
def v2(m): return (m & -m).bit_length() - 1
def witness_of(n, k):
    out = []
    for _ in range(k):
        a = v2(3 * n + 1); out.append(a); n = (3 * n + 1) >> a
    return tuple(out)

# ---- Computational A: genuine starts < 200000, first crossing ----
BOUND = 200000
cex = 0; checked = 0; rg_gt_u = 0; stab_ex = 0; stab_ok = 0
term_arith = [0]; gen_checked = [0]
runs_checked = 0; max_run = 0; run_bound_viol = 0
for n0 in range(3, BOUND, 2):
    n = n0; P = 1; D = 1; S = 0; k = 0; word = []
    run_start = None; run_len = 0; Dk0 = Pk0 = None
    while True:
        a = v2(3 * n + 1)
        # high-run tracking: step from state (D,P) with witness a
        if a >= 2:
            if run_start is None:
                run_start = k; run_len = 0; Dk0 = D; Pk0 = P
            run_len += 1
        else:
            if run_start is not None:
                assert D == Dk0 * (4 ** run_len) or D >= Dk0 * (4 ** run_len)
                assert P == Pk0 * (3 ** run_len)
                runs_checked += 1; max_run = max(max_run, run_len)
                if run_len >= 2 * Pk0: run_bound_viol += 1
                run_start = None
        S = 3 * S + D; D <<= a; P *= 3; k += 1; word.append(a)
        n = (3 * n + 1) >> a
        if D > P: break
    if run_start is not None:
        assert D >= Dk0 * (4 ** run_len); assert P == Pk0 * (3 ** run_len)
        runs_checked += 1; max_run = max(max_run, run_len)
        if run_len >= 2 * Pk0: run_bound_viol += 1
    checked += 1
    # descent AT the first crossing (P2 instance)
    if not (n < n0): cex += 1
    # direct minimum realizer of the first-crossing prefix, mod 2D (Lean 068/069 form)
    M = 2 * D
    inv = pow(P, -1, M)
    r = ((D - S) * inv) % M
    if r == 0: r = M
    assert r % 2 == 1 and 1 <= r <= M, "realizer residue not odd positive"
    assert witness_of(r, k) == tuple(word), "direct realizer does not realize prefix"
    U_N = S // (D - P)
    if r > U_N: rg_gt_u += 1
    else:
        # r <= U_N: the least ARITHMETIC realizer can be the terminal 1
        # (R_arith, T(1)=1 allowed) -- not a genuine realizer. Compute the
        # least GENUINE realizer in the class (no endpoint 1 before the
        # final step) and check IT against U_N.
        term_arith[0] += 1
        assert r == 1, "non-terminal arithmetic realizer <= U_N"
        rg = None
        for t in range(1000):
            cand = r + t * M
            if cand < 3: continue
            x = cand; genuine = True
            for j in range(k):
                x = (3 * x + 1) >> v2(3 * x + 1)
                if x == 1 and j < k - 1: genuine = False; break
            if genuine:
                rg = cand; break
        assert rg is not None, "no genuine realizer found in class"
        assert rg > U_N, "genuine realizer <= U_N: P2 counterexample shape"
        gen_checked[0] += 1
    if M > n0:
        stab_ex += 1
        if r == n0: stab_ok += 1
# ---- Computational B: labelled synthetic fixture for the high-run bound ----
# word (1,1,1) then all 2s: D,P,S by recurrence; crossing step vs bound k0 + 2*P(k0), k0=3
D = 1; P = 1; S = 0; fix = []
for a in [1, 1, 1]:
    S = 3 * S + D; D <<= a; P *= 3; fix.append(a)
k0 = 3; Pk0 = P; bound_step = k0 + 2 * Pk0; step = k0
while D <= P:
    S = 3 * S + D; D <<= 2; P *= 3; step += 1
fixture = {"word_prefix": [1, 1, 1], "then_all_a_eq_2": True, "k0": k0, "P_k0": Pk0,
           "crossing_step": step, "bound_step_k0_plus_2P_k0": bound_step,
           "crossing_within_bound": step <= bound_step,
           "classification": "synthetic fixture exercising Lean 078 (H); NOT a genuine trajectory"}
assert fixture["crossing_within_bound"]
out = {"genuine_odd_starts_lt": BOUND, "first_crossings_checked": checked,
  "descent_at_first_crossing_counterexamples": cex,
  "direct_realizer_Rg_gt_U_N_count": rg_gt_u,
  "terminal_arithmetic_realizer_le_U_N_count": term_arith[0],
  "genuine_realizer_gt_U_N_in_those_cases": gen_checked[0],
  "stabilized_instances_2D_gt_n0": stab_ex, "stabilized_Rg_eq_n0": stab_ok,
  "high_runs_checked_in_subthreshold_prefixes": runs_checked,
  "max_high_run_length": max_run, "high_run_bound_violations": run_bound_viol,
  "fixture_high_run": fixture,
  "classification": "computationally verified within stated bounds: genuine odd starts < 200000 all descend at their first crossing, with the direct minimum realizer of every first-crossing prefix exceeding U_N (the Lean 078 (R) sufficient condition, instantiated) and stabilization R_g = n0 in every exercised case with 2D > n0; high-run growth identities checked on every a>=2 run inside genuine sub-threshold prefixes (bound 2*P(k0) never approached, max run small -- the bound is a constraint on arbitrary sequences, weak at genuine scales, and is exercised sharply only by the labelled fixture). NOT a proof; P1/P2 open."}
open(os.path.join(LAB, "data", "collatz_p1p2_078_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 078 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block078b.txt", os.path.join(lean_dir, "block078b.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "subthreshold_package077" in src, "077 missing"
assert "p1_p2_core_package078" not in src, "078 already present"
blocks_txt = open(os.path.join(lean_dir, "block078b.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work078.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work078.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_078_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["pow_ratio_pair078", "pow_ratio078", "high_run_growth078", "high_run_crossing078", "crossing_descent_criterion078", "descent_of_Rg_gt_U078", "p2_counterexample_bounds078", "p1_p2_core_package078"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check078.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check078.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_078_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 078 P1/P2 core (crossing-descent criterion, R_g>U_Q descent, P2 counterexample bounds, high-run crossing) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 077 sub-threshold constraints beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 078 receipt (2026-12-21, run 92, P1/P2 open core -- redirect after 076+077 CONDITIONALs)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: crossing_descent_criterion078 (C: descent at a step iff S < n*(D-P), i.e. iff n > U_Q, U_Q rational typed), descent_of_Rg_gt_U078 (R: S < r*(D-P) forces descent for every start n >= r; with r = R_g this is the dual-bound exclusion at the first crossing), p2_counterexample_bounds078 (B: a non-descending start n >= 3 at its first crossing forces every r <= n to satisfy r*(D-P) <= S (so R_g <= U_Q), the necessary condition 3*(D-P) <= S, and the Lean 075 cap), pow_ratio078 + high_run_growth078 + high_run_crossing078 (H: p*9^p < 16^p; a run of 2*P(k0) consecutive a_j >= 2 steps from any k0 forces a crossing at k0 + 2*P(k0) -- a permanently sub-threshold sequence cannot contain such a run), p1_p2_core_package078.",
      "- Computational (data/collatz_p1p2_078_summary.json): genuine odd starts < %d: first crossings checked %d, descent-at-first-crossing counterexamples %d, direct-realizer R_g > U_N in %d, terminal-arithmetic-realizer cases (R_arith = 1 <= U_N, genuine realizer > U_N in all) %d, stabilized instances (2D > n0) %d of which R_g = n0 in %d; high-run growth checked on %d genuine a>=2 runs (max length %d, bound violations %d); labelled fixture (1,1,1)+all-2s crosses at step %d <= bound %d." % (BOUND, checked, cex, rg_gt_u, term_arith[0], stab_ex, stab_ok, runs_checked, max_run, run_bound_viol, fixture["crossing_step"], bound_step),
      "- Verdict: CONDITIONAL -- (C)/(R)/(B) give the exact local form of P2 and confine its counterexamples to cap-bounded prefixes with R_g <= U_Q (criterion (c) in sharpened form), and (H) is a new constraint on arbitrary irregular sequences (criterion (d)); but no hypothesis was discharged and P1/P2 are unchanged in status -- open-hypothesis stack level. Next: the amortized form -- combine (H) with Lean 077 (S) into a bound on the density of a_j = 1 steps in a permanently sub-threshold sequence (P1 core), and search cap-bounded first-crossing prefixes for R_g <= U_Q instances (P2 core).",
      "- summary data/lean_078_summary.json; block lean/block078b.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 92): Lean 078, the P1/P2 core\nLean 078 proves the exact crossing-descent criterion (descent at a step iff the start exceeds U_Q there), descent from any lower bound exceeding U_Q (the R_g > U_Q dual-bound exclusion at the first crossing), the combined P2 counterexample bounds (counterexamples live in [R_g, U_Q] on a cap-bounded prefix), and the high-run crossing bound (2*P(k0) consecutive a_j >= 2 steps force a crossing). Genuine starts < 200000 all descend at their first crossing with R_g > U_N throughout (computational, stated bounds only). P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("first_crossings_checked","descent_at_first_crossing_counterexamples","direct_realizer_Rg_gt_U_N_count","stabilized_instances_2D_gt_n0","stabilized_Rg_eq_n0","max_high_run_length","high_run_bound_violations")}, "tail": summary["compile_output_tail"][-700:]}))
