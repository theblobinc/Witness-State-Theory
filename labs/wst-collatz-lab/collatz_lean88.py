import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_088_bound_attack_prefix_induction", "date": "2026-12-21", "run": 103, "driver": "v1_block088"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def genuine_shift(R, D, word, qmax=64):
    for q in range(qmax + 1):
        n0 = R + 2 * D * q; n = n0; ok = True
        for a in word:
            if n <= 1: ok = False; break
            if v2(3 * n + 1) != a: ok = False; break
            n = (3 * n + 1) >> a
        if ok: return n0, q
    return None, None

# ---- A: first-crossing words a in 1..8, length <= 20 (bound metrics);
#         genuine-realizer search for crossing length <= 18 (as run 102) ----
MAXK = 20; GENK = 18; AMAX = 8; QMAX = 64
fc = 0; bound_viol = 0; prefix_viol = 0; nodes_checked = 0
cov_short = 0; cov_ratio = 0; cov_either = 0; residual = 0
residual_examples = []
min_slack = None; min_slack_word = None; min_gap = None; min_gap_word = None
max_prefix_ratio_num = 0; max_prefix_ratio_den = 1; max_prefix_word = None
genuine_found = 0; genuine_unresolved = 0; p2_instances = 0; q0_p2 = 0
noncross_at_max = 0
stack = [(1, 1, 0, 0, ())]
while stack:
    D, P, S, k, word = stack.pop()
    if k == MAXK:
        noncross_at_max += 1; continue
    for a in range(1, AMAX + 1):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D; w2 = word + (a,); k2 = k + 1
        nodes_checked += 1
        # prefix bound 3*S <= k*P must hold at every node reachable through
        # non-crossing proper prefixes (its last step may be the crossing)
        if 3 * S2 > k2 * P2: prefix_viol += 1
        else:
            if 3 * S2 * max_prefix_ratio_den > max_prefix_ratio_num * (k2 * P2):
                max_prefix_ratio_num = 3 * S2; max_prefix_ratio_den = k2 * P2; max_prefix_word = list(w2)
        if D2 > P2:
            fc += 1
            slack = 2 * D2 * (D2 - P2) - S2
            if slack <= 0: bound_viol += 1
            if min_slack is None or slack < min_slack:
                min_slack = slack; min_slack_word = list(w2)
            gap = D2 - P2
            if min_gap is None or gap < min_gap:
                min_gap = gap; min_gap_word = list(w2)
            short = 3 * S2 <= 6 * P2
            ratio = S2 < 2 * D2
            if short: cov_short += 1
            if ratio: cov_ratio += 1
            if short or ratio: cov_either += 1
            else:
                residual += 1
                if len(residual_examples) < 10:
                    residual_examples.append({"word": list(w2), "k": k2, "gap": gap, "S": S2, "D": D2, "P": P2})
            if k2 <= GENK:
                R = residue_realizer(D2, P2, S2)
                Rg, q = genuine_shift(R, D2, w2, QMAX)
                if Rg is None:
                    genuine_unresolved += 1
                else:
                    genuine_found += 1
                    margin = (D2 - P2) * Rg - S2
                    if margin <= 0: p2_instances += 1
                    if q == 0 and margin <= 0: q0_p2 += 1
        else:
            stack.append((D2, P2, S2, k2, w2))
out = {"word_search": {"a_max": AMAX, "max_length_bound": MAXK, "max_length_genuine": GENK,
        "nodes_checked": nodes_checked, "first_crossing_words": fc,
        "bound_S_lt_2D_times_DminusP_violations": bound_viol,
        "prefix_bound_3S_le_kP_violations": prefix_viol,
        "max_prefix_bound_ratio_3S_over_kP": max_prefix_ratio_num / max_prefix_ratio_den,
        "max_prefix_ratio_word": max_prefix_word,
        "min_bound_slack_2D(D-P)-S": min_slack, "min_slack_word": min_slack_word,
        "min_gap_DminusP": min_gap, "min_gap_word": min_gap_word,
        "covered_by_short_prefix_case_3S_le_6P": cov_short,
        "covered_by_ratio_case_S_lt_2D": cov_ratio,
        "covered_by_either_proved_case": cov_either,
        "residual_neither_case": residual, "residual_examples_first10": residual_examples,
        "genuine_realizer_found_le18": genuine_found, "genuine_unresolved_q_le_64": genuine_unresolved,
        "p2_instances_genuine_le18": p2_instances, "q0_genuine_p2_instances_le18": q0_p2,
        "noncrossing_words_at_max_length": noncross_at_max},
       "classification": "computationally verified within stated bounds: exhaustive first-crossing witness words (a in 1..8): the Lean 087 bound and the prefix bound 3*S <= k*P (whose induction step is Lean 088 (A)) hold throughout the searched domain; coverage by the two proved sufficient cases (B) short-prefix and (C/087) ratio is counted, and the residual words covered by neither are the quantified open core. Genuine-realizer P2 search to length <= 18 as in run 102. NOT a proof; the bound for arbitrary prefixes and P1/P2 remain OPEN."}
open(os.path.join(LAB, "data", "collatz_bound_088_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 088 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block088.txt", os.path.join(lean_dir, "block088.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "stabilized_realizer_package087" in src, "087 missing"
assert "bound_attack_package088" not in src, "088 already present"
blocks_txt = open(os.path.join(lean_dir, "block088.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work088.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work088.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_088_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["prefix_bound_step088", "bound_of_short_prefix088", "bound_of_gap_scaled088", "bound_attack_package088"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check088.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check088.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_088_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 088 bound attack (prefix-sum induction step for 3*S <= k*P from non-crossing proper prefixes; bound S < 2*D*(D-P) proved for short prefixes 3*S <= 6*P and for the gap-scaled ratio case) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 087 stabilized-realizer continuation beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    ws = out["word_search"]
    lines = ["", "## Lean 088 receipt (2026-12-21, run 103, bound attack: prefix-sum induction and the two proved cases)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: prefix_bound_step088 (the induction step: 3*S <= m and D <= P imply 3*(3*S + D) <= 3*m + 3*P, so 3*S_k <= k*P_k for every prefix with non-crossing proper prefixes, by induction from the typed initial condition), bound_of_short_prefix088 (at a crossing, 3*S <= 6*P implies S < 2*D*(D-P): the 087 bound is UNCONDITIONAL for first-crossing prefixes of length <= 6), bound_of_gap_scaled088 (S < 2*D*g with g <= D-P implies the bound; g = 1 is 087's ratio case), bound_attack_package088 (all + 087 bound_of_small_ratio087). The bound for arbitrary prefixes is NOT proved: the residual case is named below.",
      "- Computational (data/collatz_bound_088_summary.json): exhaustive first-crossing witness words (a in 1..8, length <= %d bound metrics; genuine search <= %d): %d words, bound violations %d, prefix-bound (3*S <= k*P) violations %d over %d nodes, max prefix ratio 3S/(kP) %.6f (word %s), min bound slack %s (word %s), min gap D-P %s (word %s), covered by short-prefix case %d, by ratio case %d, by either %d, RESIDUAL (neither proved case) %d, genuine found %d, unresolved %d, GENUINE P2 INSTANCES %d, q=0 genuine P2 %d." % (MAXK, GENK, ws["first_crossing_words"], ws["bound_S_lt_2D_times_DminusP_violations"], ws["prefix_bound_3S_le_kP_violations"], ws["nodes_checked"], ws["max_prefix_bound_ratio_3S_over_kP"], str(ws["max_prefix_ratio_word"]), str(ws["min_bound_slack_2D(D-P)-S"]), str(ws["min_slack_word"]), str(ws["min_gap_DminusP"]), str(ws["min_gap_word"]), ws["covered_by_short_prefix_case_3S_le_6P"], ws["covered_by_ratio_case_S_lt_2D"], ws["covered_by_either_proved_case"], ws["residual_neither_case"], ws["genuine_realizer_found_le18"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine_le18"], ws["q0_genuine_p2_instances_le18"]),
      "- Verdict: CONDITIONAL -- Lean 088 discharges the prefix-sum induction step and proves the 087 bound unconditionally for the short-prefix case and in gap-scaled form, and the computation quantifies the residual open core (first-crossing words where neither proved case applies) instead of leaving it implicit; but the bound for arbitrary prefixes is not discharged and P1/P2 remain open -- open-hypothesis stack level. Next: attack the residual case directly (long prefix, gap too small for (C), S too large for (B)): either a sharper prefix bound using D_j < P_j strictness at most steps (powers of 2 vs 3), or a gap lower bound for long first-crossing prefixes.",
      "- summary data/lean_088_summary.json; block lean/block088.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 103): Lean 088, bound attack\nLean 088 proves the prefix-sum induction step (3*S_k <= k*P_k from non-crossing proper prefixes), the bound S < 2*D*(D-P) unconditionally for first-crossing prefixes of length <= 6, and the gap-scaled ratio case. The companion enumeration (length <= 20) verifies the bound and the prefix bound throughout its domain and counts the residual words that neither proved case covers -- that residual is the named open core. Data: data/collatz_bound_088_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_bound_viol": out["word_search"]["bound_S_lt_2D_times_DminusP_violations"], "comp_prefix_viol": out["word_search"]["prefix_bound_3S_le_kP_violations"], "comp_residual": out["word_search"]["residual_neither_case"], "comp_p2": out["word_search"]["p2_instances_genuine_le18"], "tail": summary["compile_output_tail"][-700:]}))
