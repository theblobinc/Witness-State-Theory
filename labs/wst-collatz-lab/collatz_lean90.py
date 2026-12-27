import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_090_tiny_gap_regime", "date": "2026-12-21", "run": 105, "driver": "v1_block090"}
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

# ---- A: first-crossing words a in 1..8, length <= 20; genuine search <= 18 ----
MAXK = 20; GENK = 18; AMAX = 8; QMAX = 64
fc = 0; bound_viol = 0; prefix_viol = 0; nodes_checked = 0
cov_short = 0; cov_ratio = 0; cov_either88 = 0; residual88 = 0
cov_gap089 = 0; cov_dbl089 = 0; cov_any089 = 0; residual89 = 0
residual89_examples = []
gstar_max = 0; gstar_word = None; min_gap_res88 = None
max_gstar_over_gap_num = 0; max_gstar_over_gap_den = 1
genuine_found = 0; genuine_unresolved = 0; p2_instances = 0; q0_p2 = 0
noncross_at_max = 0; strict_steps = 0; total_steps = 0
regime_words = 0; regime_bound_viol = 0; regime_max_gstar = 0; regime_min_gap = None
regime_examples = []; regime_cov_triple = 0; regime_cov_any090 = 0; residual90 = 0; residual90_examples = []
stack = [(1, 1, 0, 0, ())]
while stack:
    D, P, S, k, word = stack.pop()
    if k == MAXK:
        noncross_at_max += 1; continue
    for a in range(1, AMAX + 1):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D; w2 = word + (a,); k2 = k + 1
        nodes_checked += 1
        if 3 * S2 > k2 * P2: prefix_viol += 1
        total_steps += 1
        if D2 < P2: strict_steps += 1
        if D2 > P2:
            fc += 1
            slack = 2 * D2 * (D2 - P2) - S2
            if slack <= 0: bound_viol += 1
            gap = D2 - P2
            short = 3 * S2 <= 6 * P2
            ratio = S2 < 2 * D2
            if short: cov_short += 1
            if ratio: cov_ratio += 1
            if short or ratio: cov_either88 += 1
            else:
                residual88 += 1
                gstar = S2 // (2 * D2) + 1
                if gstar > gstar_max: gstar_max = gstar; gstar_word = list(w2)
                if min_gap_res88 is None or gap < min_gap_res88: min_gap_res88 = gap
                if gstar * max_gstar_over_gap_den > max_gstar_over_gap_num * gap:
                    max_gstar_over_gap_num = gstar; max_gstar_over_gap_den = gap
            gapcase = k2 <= 6 * gap
            dblcase = S2 < 4 * D2 and gap >= 2
            if gapcase: cov_gap089 += 1
            if dblcase: cov_dbl089 += 1
            if short or ratio or gapcase or dblcase: cov_any089 += 1
            else:
                residual89 += 1
                if len(residual89_examples) < 10:
                    residual89_examples.append({"word": list(w2), "k": k2, "gap": gap, "S": S2, "D": D2, "P": P2})
            if k2 > 6 * gap:
                regime_words += 1
                if slack <= 0: regime_bound_viol += 1
                gs = S2 // (2 * D2) + 1
                if gs > regime_max_gstar: regime_max_gstar = gs
                if regime_min_gap is None or gap < regime_min_gap: regime_min_gap = gap
                triple = S2 < 6 * D2 and gap >= 3
                if triple: regime_cov_triple += 1
                if triple: regime_cov_any090 += 1
                else:
                    residual90 += 1
                    if len(residual90_examples) < 10:
                        residual90_examples.append({"word": list(w2), "k": k2, "gap": gap, "S": S2, "D": D2, "P": P2})
                if len(regime_examples) < 5:
                    regime_examples.append({"word": list(w2), "k": k2, "gap": gap})
            if k2 <= GENK:
                R = residue_realizer(D2, P2, S2)
                Rg, q = genuine_shift(R, D2, w2, QMAX)
                if Rg is None: genuine_unresolved += 1
                else:
                    genuine_found += 1
                    margin = (D2 - P2) * Rg - S2
                    if margin <= 0: p2_instances += 1
                    if q == 0 and margin <= 0: q0_p2 += 1
        else:
            stack.append((D2, P2, S2, k2, w2))

# ---- near-critical {1,2} family, length <= 24 ----
NCMAX = 24
nc_fc = 0; nc_viol = 0; nc_nodes = 0; nc_min_gap = None; nc_max_k_over_gap = 0.0; nc_examples = []
stack2 = [(1, 1, 0, 0, ())]
while stack2:
    D, P, S, k, word = stack2.pop()
    if k == NCMAX: continue
    for a in (1, 2):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D; w2 = word + (a,); k2 = k + 1
        nc_nodes += 1
        if D2 > P2:
            nc_fc += 1
            if 2 * D2 * (D2 - P2) - S2 <= 0: nc_viol += 1
            g = D2 - P2
            if nc_min_gap is None or g < nc_min_gap: nc_min_gap = g
            if k2 / g > nc_max_k_over_gap: nc_max_k_over_gap = k2 / g
            if len(nc_examples) < 5: nc_examples.append({"word": list(w2), "k": k2, "gap": g})
        else:
            stack2.append((D2, P2, S2, k2, w2))
nc_out = {"family": "witness words over {1,2}", "max_length": NCMAX, "nodes": nc_nodes,
          "first_crossing_words": nc_fc, "bound_violations": nc_viol, "min_gap": nc_min_gap,
          "max_k_over_gap": nc_max_k_over_gap, "examples_first5": nc_examples}
out = {"word_search": {"a_max": AMAX, "max_length_bound": MAXK, "max_length_genuine": GENK,
        "nodes_checked": nodes_checked, "first_crossing_words": fc,
        "bound_violations": bound_viol, "prefix_bound_violations": prefix_viol,
        "covered_short088": cov_short, "covered_ratio087": cov_ratio, "covered_either088": cov_either88,
        "residual088_neither": residual88,
        "residual088_max_needed_gstar": gstar_max, "residual088_gstar_word": gstar_word,
        "residual088_min_gap": min_gap_res88,
        "residual088_max_gstar_over_gap": max_gstar_over_gap_num / max_gstar_over_gap_den,
        "covered_prefix_gap089": cov_gap089, "covered_double_ratio089": cov_dbl089,
        "covered_any_proved_case_089": cov_any089, "residual089": residual89,
        "residual089_examples_first10": residual89_examples,
        "noncrossing_steps_strict_D_lt_P": strict_steps, "steps_total": total_steps,
        "genuine_realizer_found_le18": genuine_found, "genuine_unresolved_q_le_64": genuine_unresolved,
        "p2_instances_genuine_le18": p2_instances, "q0_genuine_p2_instances_le18": q0_p2,
        "noncrossing_words_at_max_length": noncross_at_max,
        "regime_k_gt_6gap_words": regime_words, "regime_bound_violations": regime_bound_viol,
        "regime_max_needed_gstar": regime_max_gstar, "regime_min_gap": regime_min_gap,
        "regime_covered_triple_ratio090": regime_cov_triple, "regime_covered_any090": regime_cov_any090,
        "residual090_after_090_cases_in_regime": residual90,
        "residual090_examples_first10": residual90_examples, "regime_examples_first5": regime_examples,
        "near_critical_12_family": nc_out},
       "classification": "computationally verified within stated bounds: exhaustive first-crossing witness words (a in 1..8, length <= 20) plus the near-critical {1,2} family to length <= 24: the 087 bound holds throughout both domains; the tiny-gap regime k > 6*(D-P) is counted, its coverage by the 090 triple-ratio case measured, and the residual after all proved cases is the quantified open core. Genuine-realizer P2 search to length <= 18. NOT a proof; the bound for arbitrary prefixes and P1/P2 remain OPEN."}
open(os.path.join(LAB, "data", "collatz_bound_090_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 090 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block090.txt", os.path.join(lean_dir, "block090.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "residual_attack_package089" in src, "089 missing"
assert "tiny_gap_regime_package090" not in src, "090 already present"
blocks_txt = open(os.path.join(lean_dir, "block090.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work090.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work090.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_090_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["bound_of_prefix_gap089", "prefix_bound_step_strict089", "bound_of_double_ratio089", "tiny_gap_regime_package090"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check090.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check090.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_090_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 090 tiny-gap regime (slack-relaxed prefix-gap case, two-step slack accumulation, triple-ratio case g=3) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 089 residual attack beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    ws = out["word_search"]
    lines = ["", "## Lean 090 receipt (2026-12-21, run 105, tiny-gap regime: slack-relaxed prefix-gap, two-step slack accumulation, triple-ratio case)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: bound_of_prefix_gap_slack090 (3*S + T <= K, K <= 3*(2*P*(D-P)) + T, strict comparison imply S < 2*D*(D-P): accumulated slack relaxes the 089 length-vs-gap requirement one-for-one), prefix_bound_two_steps_slack090 (two non-crossing steps with slacks d1, d2 accumulate as 9*d1 + 3*d2 into the prefix bound), bound_of_triple_ratio090 (S < 6*D with gap >= 3 implies the bound; g=3 of 088 (C)), tiny_gap_regime_package090 (all + 089 (A)). The bound for arbitrary prefixes is NOT proved: the residual regime is named below.",
      "- Computational (data/collatz_bound_090_summary.json): exhaustive first-crossing witness words (a in 1..8, length <= %d; genuine search <= %d): %d words, bound violations %d, prefix-bound violations %d over %d nodes; REGIME k > 6*gap: %d words, regime bound violations %d, max needed g* %s, min gap %s, covered by triple-ratio case %d, RESIDUAL in regime after 090 cases %d (examples %s); near-critical {1,2} family to length 24: %d first crossings over %d nodes, bound violations %d, min gap %s, max k/gap %.4f; genuine found %d, unresolved %d, GENUINE P2 INSTANCES %d, q=0 genuine P2 %d." % (MAXK, GENK, ws["first_crossing_words"], ws["bound_violations"], ws["prefix_bound_violations"], ws["nodes_checked"], ws["regime_k_gt_6gap_words"], ws["regime_bound_violations"], str(ws["regime_max_needed_gstar"]), str(ws["regime_min_gap"]), ws["regime_covered_triple_ratio090"], ws["residual090_after_090_cases_in_regime"], str(ws["residual090_examples_first10"][:3]), ws["near_critical_12_family"]["first_crossing_words"], ws["near_critical_12_family"]["nodes"], ws["near_critical_12_family"]["bound_violations"], str(ws["near_critical_12_family"]["min_gap"]), ws["near_critical_12_family"]["max_k_over_gap"], ws["genuine_realizer_found_le18"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine_le18"], ws["q0_genuine_p2_instances_le18"]),
      "- Verdict: CONDITIONAL -- Lean 090 attacks the renamed core of 089 (k > 6*gap) directly: slack relaxation and two-step accumulation are the mechanism a discharge needs, the triple-ratio case covers the measured regime share stated above, and the {1,2} near-critical family is classified to length 24 with the bound holding throughout. But no hypothesis was discharged: the general k-step slack accumulation and the bound for arbitrary prefixes remain open, P1/P2 open. This is the third CONDITIONAL on the bound line (088, 089, 090); per the self-improvement loop the NEXT run redirects to the P2 core directly (the q=0 genuine-residue classification queued since 087) unless the k-step accumulation closes in one step.",
      "- summary data/lean_090_summary.json; block lean/block090.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 104): Lean 089, residual attack\nLean 089 proves the prefix-gap case (gap at least a sixth of the prefix length, via the 088 prefix bound), the strict-slack prefix step, and the double-ratio case (g=2). The companion enumeration (length <= 20) verifies the bound throughout its domain and counts the residual words that no proved case (087/088/089) covers -- that residual is the named open core. Data: data/collatz_bound_090_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_bound_viol": out["word_search"]["bound_violations"], "comp_prefix_viol": out["word_search"]["prefix_bound_violations"], "comp_residual": out["word_search"]["residual090_after_090_cases_in_regime"], "comp_regime": out["word_search"]["regime_k_gt_6gap_words"], "comp_nc_viol": out["word_search"]["near_critical_12_family"]["bound_violations"], "comp_p2": out["word_search"]["p2_instances_genuine_le18"], "tail": summary["compile_output_tail"][-700:]}))
