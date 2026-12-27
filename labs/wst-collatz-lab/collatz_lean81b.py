import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_081_lift_chains_t1_crossing", "date": "2026-12-21", "run": 95, "driver": "v2_block081b"}
def v2(m): return (m & -m).bit_length() - 1
def genuine_realizer(word, D, P, S):
    k = len(word); M = 2 * D
    r0 = ((D - S) * pow(P, -1, M)) % M
    if r0 == 0: r0 = M
    for t in range(20000):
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
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def word_params(word):
    P = 3 ** len(word); D = 1 << sum(word); S = 0; Aj = 0
    for j, aj in enumerate(word):
        S += (3 ** (len(word) - 1 - j)) * (1 << Aj); Aj += aj
    return D, P, S

# ---- A: genuine stabilized prefixes, two-step chains, starts < 50000 ----
BOUND = 50000
stab_inst = 0; chain_checks = 0; chain_viol = 0; restab_checks = 0; restab_viol = 0
jump_chains = 0; two_jump_checks = 0; two_jump_viol = 0; t1_hist = {}
for n0 in range(3, BOUND, 2):
    n = n0; word = []
    while True:
        if n <= 1: break
        a = v2(3 * n + 1); word.append(a); n = (3 * n + 1) >> a
        D, P, S = word_params(word)
        if D > P: break  # past first crossing; chains tracked pre/at crossing only below
        if 2 * D > n0 and n > 1:
            # follow genuine trajectory two more steps
            w = list(word); nn = n; Rs = [n0]
            oksteps = 0
            for _ in range(2):
                if nn <= 1: break
                aa = v2(3 * nn + 1); w.append(aa); nn = (3 * nn + 1) >> aa
                D2, P2, S2 = word_params(w)
                R2 = genuine_realizer(w, D2, P2, S2)
                if R2 is None: break
                Rs.append(R2); oksteps += 1
            if oksteps >= 1:
                stab_inst += 1; M = 2 * D
                R1 = Rs[1]
                if (R1 - n0) % M != 0: chain_viol += 1
                else:
                    t1 = (R1 - n0) // M; A1 = sum(w[len(word):])
                    chain_checks += 1
                    if not (0 <= t1 < (1 << A1)): chain_viol += 1
                    t1_hist[str(t1)] = t1_hist.get(str(t1), 0) + 1
                    if R1 < M:
                        restab_checks += 1
                        if t1 != 0: restab_viol += 1
                if oksteps == 2:
                    M2 = 2 * word_params(w[:-1])[0]
                    R1, R2 = Rs[1], Rs[2]
                    if (R2 - R1) % M2 == 0:
                        t2 = (R2 - R1) // M2
                        if t1 >= 1 and t2 >= 1:
                            jump_chains += 1
                        if t2 >= 1:
                            two_jump_checks += 1
                            if not (R2 >= M2 and R2 > R1): two_jump_viol += 1

# ---- B: abstract words depth <= 10, stabilized, two-step chains a,b in 1..4 ----
DEPTH_B = 10
words_b = 0; stab_b = 0; chain_b = 0; chain_b_viol = 0; restab_b = 0; restab_b_viol = 0
jump_b = 0; twojump_b = 0; twojump_b_viol = 0
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= 1:
        words_b += 1
        R = residue_realizer(D, P, S)
        if 2 * D > R:
            stab_b += 1; M = 2 * D
            for a in range(1, 5):
                D2 = D << a; P2 = P * 3; S2 = 3 * S + D
                R2 = residue_realizer(D2, P2, S2)
                if (R2 - R) % M != 0: chain_b_viol += 1; continue
                t1 = (R2 - R) // M
                chain_b += 1
                if not (0 <= t1 < (1 << a)): chain_b_viol += 1
                if R2 < M:
                    restab_b += 1
                    if t1 != 0: restab_b_viol += 1
                M2 = 2 * D2
                for b in range(1, 5):
                    D3 = D2 << b; P3 = P2 * 3; S3 = 3 * S2 + D2
                    R3 = residue_realizer(D3, P3, S3)
                    if (R3 - R2) % M2 != 0: chain_b_viol += 1; continue
                    t2 = (R3 - R2) // M2
                    if not (0 <= t2 < (1 << b)): chain_b_viol += 1
                    if t1 >= 1 and t2 >= 1: jump_b += 1
                    if t2 >= 1:
                        twojump_b += 1
                        if not (R3 >= M2 and R3 > R2): twojump_b_viol += 1
    if k == DEPTH_B: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 > P2 and k >= 4: break
        stack.append((D2, P2, S2, word + (a,)))
        a += 1
        if a > 6: break

# ---- C: abstract first-crossing words depth <= 12, stabilized pre-crossing, t of crossing step ----
cross_words = 0; cross_stab = 0; cross_t1 = 0; cross_t0 = 0; cross_tother = 0
t1_nd = 0; t1_nd_modbound_viol = 0; any_R_le_UQ = 0; cross_viol = 0
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    for a in range(1, 7):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        w2 = word + (a,)
        if D2 > P2:
            if k >= 1:  # first crossing at this step (all proper prefixes sub-threshold by construction)
                cross_words += 1
                Rprev = residue_realizer(D, P, S) if k >= 1 else None
                Rcross = residue_realizer(D2, P2, S2)
                if 2 * D > Rprev:
                    cross_stab += 1; M = 2 * D
                    if (Rcross - Rprev) % M != 0: cross_viol += 1; continue
                    t = (Rcross - Rprev) // M
                    if not (0 <= t < (1 << a)): cross_viol += 1
                    if t == 1: cross_t1 += 1
                    elif t == 0: cross_t0 += 1
                    else: cross_tother += 1
                    if Rcross * (D2 - P2) <= S2: any_R_le_UQ += 1
                    if t == 1 and Rcross * (D2 - P2) <= S2:
                        t1_nd += 1
                        if not (M * (D2 - P2) <= S2): t1_nd_modbound_viol += 1
        else:
            if len(w2) < 12:
                stack.append((D2, P2, S2, w2))
out = {"genuine_odd_starts_lt": BOUND, "stabilized_instances_genuine": stab_inst,
  "chain_checks_genuine": chain_checks, "chain_violations_genuine": chain_viol,
  "restab_checks_genuine": restab_checks, "restab_violations_genuine": restab_viol,
  "genuine_t1_histogram_first_chain_step": t1_hist, "genuine_two_jump_chains_t1_ge1_t2_ge1": jump_chains,
  "two_jump_checks_genuine": two_jump_checks, "two_jump_violations_genuine": two_jump_viol,
  "abstract_words_depth_le_10": words_b, "stabilized_words_abstract": stab_b,
  "chain_checks_abstract": chain_b, "chain_violations_abstract": chain_b_viol,
  "restab_checks_abstract": restab_b, "restab_violations_abstract": restab_b_viol,
  "abstract_two_jump_chains": jump_b, "two_jump_checks_abstract": twojump_b, "two_jump_violations_abstract": twojump_b_viol,
  "first_crossing_words_depth_le_12": cross_words, "crossings_with_stabilized_prefix": cross_stab,
  "crossing_t1_cases_any_a": cross_t1, "crossing_t0_cases": cross_t0, "crossing_other_t_cases": cross_tother,
  "crossing_R_le_UQ_cases_stabilized": any_R_le_UQ, "t1_nondescending_cases": t1_nd,
  "t1_modulus_bound_violations": t1_nd_modbound_viol, "crossing_violations": cross_viol,
  "classification": "computationally verified within stated bounds: multi-step lift chains from stabilized prefixes (genuine starts < 50000; abstract words to depth 10) satisfy the cumulative lift bound, restabilization forces t=0, and two-jump chains land at or above the second modulus; abstract first-crossing words to depth 12 with stabilized pre-crossing prefixes are enumerated with their crossing lift t, and every t=1 (any a; an a=1 step can never be a first crossing, Lean crossing_step_ne_one081) non-descending crossing case satisfies the modulus bound M*(D'-P') <= S' (typed U_Q form). Genuine two-jump chains are UNEXERCISED (genuine lifts are always t=0 in range); the two-jump branch is exercised on abstract words. NOT a proof; P1/P2 open."}
assert chain_viol == 0 and restab_viol == 0 and two_jump_viol == 0 and chain_b_viol == 0 and restab_b_viol == 0 and twojump_b_viol == 0 and cross_viol == 0 and t1_nd_modbound_viol == 0
assert chain_checks > 100 and chain_b > 100 and cross_words > 100
open(os.path.join(LAB, "data", "collatz_chain_081_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 081 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block081b.txt", os.path.join(lean_dir, "block081b.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "stab_cont_package080" in src, "080 missing"
assert "chain_package081" not in src, "081 already present"
blocks_txt = open(os.path.join(lean_dir, "block081b.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work081b.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work081b.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_081_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["chain_bound081", "chain_restab081", "chain_two_jump081", "chain_jump_ge081", "crossing_t1_bound081", "crossing_t1_forces_descent081", "crossing_step_ne_one081", "chain_package081"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check081b.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check081b.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_081_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 081 lift chains + t=1 crossing bound (cumulative lift t < 2^A; restabilization forces t=0; two jumps compound through successive moduli; t=1 crossing modulus bound M*(D'-P') <= S') PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 080 stabilized continuation beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 081 receipt (2026-12-21, run 95, multi-step lift chains + t=1 jump at first crossing, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: chain_bound081 (cumulative lift over total exponent A satisfies t < 2^A), chain_restab081 (a lift staying below the old modulus forces t=0), chain_two_jump081 (two consecutive jumps compound: the second lands at or above the second modulus M*2^a and strictly above the first lifted realizer), chain_jump_ge081, crossing_t1_bound081 (t=1 non-descending crossing forces M*(D'-P') <= S' and n*(D'-P') <= S'), crossing_t1_forces_descent081 (contrapositive), crossing_step_ne_one081 (an a=1 step can never be a first crossing: D <= P, P > 0 gives 2D < 3P, so crossing lifts have a >= 2), chain_package081.",
      "- Computational (data/collatz_chain_081_summary.json): genuine odd starts < %d: stabilized instances %d, chain checks %d (violations %d), restabilization checks %d (violations %d), two-jump checks %d (violations %d), genuine two-jump chains %d; abstract words to depth 10: %d words, %d stabilized, chain checks %d (violations %d), restab checks %d (violations %d), two-jump chains %d; abstract first-crossing words to depth 12: %d crossings, %d with stabilized pre-crossing prefix, t=1/a=1 cases %d, t=0 cases %d, R <= U_Q cases %d, t=1 non-descending cases %d with modulus-bound violations %d." % (BOUND, stab_inst, chain_checks, chain_viol, restab_checks, restab_viol, two_jump_checks, two_jump_viol, jump_chains, words_b, stab_b, chain_b, chain_b_viol, restab_b, restab_b_viol, jump_b, cross_words, cross_stab, cross_t1, cross_t0, any_R_le_UQ, t1_nd, t1_nd_modbound_viol),
      "- Verdict: CONDITIONAL -- the chain/restabilization/two-jump results are new constraints on arbitrary irregular witness sequences (criterion (d): a stabilized realizer persists only as itself, and every jump costs a full current modulus, so an indefinitely non-descending stabilized continuation must pay modulus growth at every jump), and the t=1 crossing test covers the crossing-lift object rather than the starting-integer census; but no hypothesis was discharged and P1/P2 are unchanged -- open-hypothesis stack level. Next: quantify the forced A_k growth of an all-jump chain (each jump at step with exponent a raises the modulus by 2^a while the realizer must stay <= U_Q at a crossing -- combine chain_two_jump081 with the 074 cap to bound the number of jumps before a crossing), or push the first-crossing lift enumeration deeper.",
      "- summary data/lean_081_summary.json; block lean/block081b.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 95): Lean 081, lift chains and the t=1 crossing branch\nLean 081 iterates the 080 lift analysis: cumulative lifts over total exponent A satisfy t < 2^A; a lift that stays below the old modulus is t=0 (restabilization forces the same integer); two consecutive jumps compound through successive moduli; and a t=1 jump at a first crossing that is non-descending forces the modulus bound M*(D'-P') <= S'. Computational chain and crossing-lift distributions are in data/collatz_chain_081_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("chain_checks_genuine", "chain_checks_abstract", "first_crossing_words_depth_le_12", "crossing_t1_cases_any_a", "t1_nondescending_cases", "abstract_two_jump_chains")}, "tail": summary["compile_output_tail"][-700:]}))
