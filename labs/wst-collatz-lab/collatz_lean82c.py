import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_082_alljump_chains_vs_cap", "date": "2026-12-21", "run": 96, "driver": "v3_block082c"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def word_params(word):
    P = 3 ** len(word); D = 1 << sum(word); S = 0; Aj = 0
    for j, aj in enumerate(word):
        S += (3 ** (len(word) - 1 - j)) * (1 << Aj); Aj += aj
    return D, P, S

# ---- A: genuine starts < 50000: stabilized instances and their lifts (jump streaks) ----
BOUND = 50000
stab_inst = 0; lift_checks = 0; lift_viol = 0; genuine_jumps = 0; genuine_streak_max = 0
for n0 in range(3, BOUND, 2):
    n = n0; word = []
    streak = 0
    while True:
        if n <= 1: break
        a = v2(3 * n + 1); word.append(a); n = (3 * n + 1) >> a
        D, P, S = word_params(word)
        if D > P: break
        if 2 * D > n0 and n > 1:
            stab_inst += 1
            # lift of the genuine continuation is measured at the NEXT step in section B terms;
            # here record that the genuine realizer at this prefix is n0 itself (t=0 by stabilization)
            lift_checks += 1
            # genuine next-step lift: extend by the actual next a of the trajectory
            if n > 1:
                aa = v2(3 * n + 1)
                D2, P2, S2 = word_params(word + [aa])
                R2 = residue_realizer(D2, P2, S2)
                M = 2 * D
                if (R2 - n0) % M != 0: lift_viol += 1
                else:
                    t = (R2 - n0) // M
                    if not (0 <= t < (1 << aa)): lift_viol += 1
                    if t >= 1:
                        genuine_jumps += 1; streak += 1
                        genuine_streak_max = max(genuine_streak_max, streak)
                    else:
                        streak = 0

# ---- B: abstract all-jump chains from stabilized base words ----
# enumerate stabilized base words (sub-threshold generation, depth <= 8)
bases = []
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= 1:
        R = residue_realizer(D, P, S)
        if 2 * D > R:
            bases.append((D, P, S, word, R))
    if k == 8: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 > P2 and k >= 4: break
        stack.append((D2, P2, S2, word + (a,)))
        a += 1
        if a > 6: break
# BFS extensions up to 5 steps, a in 1..4, tracking consecutive-jump streaks
chain_nodes = 0; streak_hist = {}; max_streak = 0; max_streak_A = 0
two_checks = 0; two_viol = 0; three_checks = 0; three_viol = 0; gen_checks = 0; gen_viol = 0
cross_nd = 0; cross_excl_by_jump = 0; cross_total = 0; cap_viol = 0
for (D0, P0, S0, w0, R0) in bases:
    M0 = 2 * D0
    frontier = [(D0, P0, S0, w0, R0, 0, 0)]  # D,P,S,word,R,streak,totalA_extra
    depth = 0
    while frontier and depth < 5:
        nxt = []
        for (D, P, S, w, R, streak, Aextra) in frontier:
            M = 2 * D
            for a in range(1, 5):
                D2 = D << a; P2 = P * 3; S2 = 3 * S + D
                R2 = residue_realizer(D2, P2, S2)
                if (R2 - R) % M != 0: gen_viol += 1; continue
                t = (R2 - R) // M
                gen_checks += 1
                if not (0 <= t < (1 << a)): gen_viol += 1
                st2 = streak + 1 if t >= 1 else 0
                A2 = Aextra + a
                chain_nodes += 1
                streak_hist[str(st2)] = streak_hist.get(str(st2), 0) + 1
                if st2 > max_streak: max_streak = st2; max_streak_A = A2
                if st2 >= 2:
                    two_checks += 1
                    if not (R2 >= 2 * M0): two_viol += 1
                if st2 >= 3:
                    three_checks += 1
                    if not (R2 >= 3 * M0): three_viol += 1
                if st2 >= 1 and not (R2 >= st2 * M0): gen_viol += 1
                if D2 > P2:  # crossing at this extension
                    cross_total += 1
                    c = D2 - P2
                    if R2 * c <= S2:
                        cross_nd += 1
                        if st2 >= 1 and not (st2 * M0 * c <= S2): cap_viol += 1
                    else:
                        if st2 >= 1 and st2 * M0 * c > S2: cross_excl_by_jump += 1
                else:
                    nxt.append((D2, P2, S2, w + (a,), R2, st2, A2))
        frontier = nxt; depth += 1
out = {"genuine_odd_starts_lt": BOUND, "stabilized_instances_genuine": stab_inst,
  "lift_checks_genuine": lift_checks, "lift_violations_genuine": lift_viol,
  "genuine_jump_steps": genuine_jumps, "genuine_max_jump_streak": genuine_streak_max,
  "stabilized_base_words_abstract": len(bases), "chain_nodes_abstract": chain_nodes,
  "streak_histogram_abstract": streak_hist, "max_jump_streak_abstract": max_streak,
  "total_A_at_max_streak": max_streak_A,
  "chain_bound_checks_abstract": gen_checks, "chain_bound_violations_abstract": gen_viol,
  "two_jump_ge_2M_checks": two_checks, "two_jump_ge_2M_violations": two_viol,
  "three_jump_ge_3M_checks": three_checks, "three_jump_ge_3M_violations": three_viol,
  "crossings_from_chains": cross_total, "crossing_nondescending_cases": cross_nd,
  "crossing_excluded_by_jump_bound": cross_excl_by_jump, "cap_violations": cap_viol,
  "classification": "computationally verified within stated bounds: abstract all-jump chains from stabilized base words (depth <= 8, extensions a in 1..4 up to 5 steps) satisfy R >= streak * M0 at every jump streak, the two-jump >= 2M and three-jump >= 3M bounds of Lean 082, and every non-descending crossing reached from a jump streak satisfies streak * M0 * c <= S (typed U_Q form). Genuine jump streaks are UNEXERCISED (genuine stabilized lifts are always t=0 in range, as in runs 94-95). NOT a proof; P1/P2 open."}
assert lift_viol == 0 and gen_viol == 0 and two_viol == 0 and three_viol == 0 and cap_viol == 0
assert gen_checks > 100 and two_checks > 0 and max_streak >= 2
open(os.path.join(LAB, "data", "collatz_jumpchain_082_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 082 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block082c.txt", os.path.join(lean_dir, "block082c.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "chain_package081" in src, "081 missing"
assert "jumpchain_package082" not in src, "082 already present"
blocks_txt = open(os.path.join(lean_dir, "block082c.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work082c.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work082c.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_082_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["pow2_pos082", "jumpchain_mod_ge082", "jumpchain_two082", "jumpchain_three082", "jumpchain_cap_excl082", "jumpchain_cap_bound082", "jumpchain_three_cap082", "jumpchain_package082"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check082c.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check082c.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_082_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 082 all-jump chains vs crossing cap (moduli never shrink; two jumps force R >= 2M, three jumps R >= 3M; cap exclusion S < Mc*c forces descent; three-jump cap 3*(M*c) <= S) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 081 lift chains beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 082 receipt (2026-12-21, run 96, all-jump chains against the first-crossing cap, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: pow2_pos082 (auxiliary, by induction), jumpchain_mod_ge082 (extended modulus M*2^a >= M), jumpchain_two082 (two consecutive jumps land at or above 2*M and strictly above the first lifted realizer), jumpchain_three082 (three jumps land at or above 3*M), jumpchain_cap_excl082 (R >= Mc and S < Mc*c force S < R*c, i.e. descent by the 078 shape), jumpchain_cap_bound082, jumpchain_three_cap082 (a three-jump non-descending crossing forces 3*(M*c) <= S), jumpchain_package082.",
      "- Computational (data/collatz_jumpchain_082_summary.json): genuine odd starts < %d: stabilized instances %d, lift checks %d (violations %d), genuine jump steps %d, genuine max jump streak %d; abstract stabilized base words %d, chain nodes %d, chain-bound checks %d (violations %d), max jump streak %d (total A at max streak %d), two-jump >= 2M checks %d (violations %d), three-jump >= 3M checks %d (violations %d), crossings from chains %d, non-descending crossings %d, crossings excluded by the jump bound %d, cap violations %d." % (BOUND, stab_inst, lift_checks, lift_viol, genuine_jumps, genuine_streak_max, len(bases), chain_nodes, gen_checks, gen_viol, max_streak, max_streak_A, two_checks, two_viol, three_checks, three_viol, cross_total, cross_nd, cross_excl_by_jump, cap_viol),
      "- Verdict: CONDITIONAL -- the jump-counting bound is a new constraint on arbitrary irregular witness sequences (criterion (d): j consecutive jumps force R >= j*M0, so a non-descending first crossing reached after j jumps needs j*M0*c <= S, bounding jump counts against a fixed crossing cap), exercised on abstract witness words (a fundamentally different domain than the starting-integer census); but no hypothesis was discharged and P1/P2 are unchanged -- open-hypothesis stack level. Genuine jump streaks remain UNEXERCISED (genuine stabilized lifts are t=0 in range). Next: interleave t=0 steps with jumps (mixed chains: bound total steps via A_k growth, since t=0 steps still raise the modulus), or push the crossing-lift enumeration deeper.",
      "- summary data/lean_082_summary.json; block lean/block082c.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 96): Lean 082, all-jump chains against the crossing cap\nLean 082 turns the 081 per-jump modulus cost into a counting bound: moduli never shrink, so two consecutive jumps force the least realizer to at least 2M and three jumps to at least 3M (in general j jumps force R >= j*M0); at a first crossing, a realizer above a modulus bound Mc with S < Mc*c cannot be non-descending. Computational streak distributions are in data/collatz_jumpchain_082_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("chain_bound_checks_abstract", "max_jump_streak_abstract", "two_jump_ge_2M_checks", "three_jump_ge_3M_checks", "crossings_from_chains", "crossing_nondescending_cases")}, "tail": summary["compile_output_tail"][-700:]}))
