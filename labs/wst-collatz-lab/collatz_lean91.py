import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_091_q0_classification", "date": "2026-12-21", "run": 106, "driver": "v1_block091"}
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
lr_p2_words = 0; lr_descent_words = 0; q_hist = {}; margin_identity_fail = 0; q0_genuine = 0; qpos_genuine = 0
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
            r_lr = residue_realizer(D2, P2, S2)
            if (D2 - P2) * r_lr <= S2: lr_p2_words += 1
            else: lr_descent_words += 1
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
                    q_hist[q] = q_hist.get(q, 0) + 1
                    if q == 0: q0_genuine += 1
                    else: qpos_genuine += 1
                    if margin != ((D2 - P2) * R - S2) + q * (2 * D2 * (D2 - P2)): margin_identity_fail += 1
        else:
            stack.append((D2, P2, S2, k2, w2))


# ---- genuine trajectories odd n < 200000: q at first crossing ----
def first_crossing_word(n0):
    n = n0; word = []
    while True:
        a = v2(3 * n + 1); word.append(a); n = (3 * n + 1) >> a
        D = 1 << sum(word); P = 3 ** len(word)
        if D > P: return word, D, P
        if len(word) > 500: return None, None, None
traj_total = 0; traj_descend = 0; traj_q0 = 0; traj_qpos = 0; traj_lr_p2 = 0; traj_recon_fail = 0; traj_margin_id_fail = 0
for n0 in range(3, 200000, 2):
    w, D, P = first_crossing_word(n0)
    if w is None: continue
    S = 0; Dp = 1
    for a in w: S = 3 * S + Dp; Dp <<= a
    r = residue_realizer(D, P, S)
    if (n0 - r) % (2 * D) != 0: traj_recon_fail += 1; continue
    q = (n0 - r) // (2 * D)
    traj_total += 1
    nk = (P * n0 + S) // D
    if nk < n0: traj_descend += 1
    if q == 0: traj_q0 += 1
    else: traj_qpos += 1
    if (D - P) * r <= S: traj_lr_p2 += 1
    if (D - P) * n0 - S != ((D - P) * r - S) + q * (2 * D * (D - P)): traj_margin_id_fail += 1
traj_out = {"odd_n_below": 200000, "trajectories": traj_total, "descend_at_first_crossing": traj_descend, "q0_trajectories": traj_q0, "qpos_trajectories": traj_qpos, "least_residue_p2_trajectories": traj_lr_p2, "reconstruction_failures": traj_recon_fail, "margin_identity_failures": traj_margin_id_fail}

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
        "noncrossing_words_at_max_length": noncross_at_max, "least_residue_p2_words_all_lengths": lr_p2_words, "least_residue_descent_words_all_lengths": lr_descent_words, "genuine_q0_count_le18": q0_genuine, "genuine_qpos_count_le18": qpos_genuine, "genuine_q_histogram_le18": q_hist, "margin_shift_identity_failures_le18": margin_identity_fail,
        "regime_k_gt_6gap_words": regime_words, "regime_bound_violations": regime_bound_viol,
        "regime_max_needed_gstar": regime_max_gstar, "regime_min_gap": regime_min_gap,
        "regime_covered_triple_ratio090": regime_cov_triple, "regime_covered_any090": regime_cov_any090,
        "residual090_after_090_cases_in_regime": residual90,
        "residual090_examples_first10": residual90_examples, "regime_examples_first5": regime_examples,
        "near_critical_12_family": nc_out, "genuine_trajectories": traj_out},
       "classification": "computationally verified within stated bounds: exhaustive first-crossing witness words (a in 1..8, length <= 20) with least-residue (q=0) P2/descent classification per word, genuine-realizer search to length <= 18 with q histogram and margin-shift identity checks, genuine trajectories for odd n < 200000 classified by q at their first crossing, plus the near-critical {1,2} family to length <= 24. By Lean 091 (C) a P2 instance at any shift exists iff the least residue is one, so the least-residue counts are the complete P2 word-level classification within these bounds. NOT a proof; P1/P2 remain OPEN."}
open(os.path.join(LAB, "data", "collatz_bound_091_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 091 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block091.txt", os.path.join(lean_dir, "block091.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "tiny_gap_regime_package090" in src, "090 missing"
assert "q0_classification_package091" not in src, "091 already present"
blocks_txt = open(os.path.join(lean_dir, "block091.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work091.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work091.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_091_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["tiny_gap_regime_package090", "margin_shift_add091", "descent_of_q0_091", "p2_reduces_to_q0_091", "q0_dichotomy091", "q0_classification_package091"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check091.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check091.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_091_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 091 q=0 genuine-residue classification of P2 (margin shift additive, q=0 descent propagates to all shifts, P2 at any shift reduces to P2 at q=0, q=0 dichotomy) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 090 tiny-gap regime beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    ws = out["word_search"]; tj = ws["genuine_trajectories"]
    lines = ["", "## Lean 091 receipt (2026-12-21, run 106, q=0 genuine-residue classification of P2 -- redirect from the bound line per run 105 verdict)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: margin_shift_add091 ((D-P)*(r + 2*D*q) = (D-P)*r + q*(2*D*(D-P)): the margin shift is additive), descent_of_q0_091 (S < (D-P)*r implies S < (D-P)*(r + 2*D*q) for every q: q=0 descent propagates to all shifts), p2_reduces_to_q0_091 ((D-P)*(r + 2*D*q) <= S implies (D-P)*r <= S: a P2 instance at any genuine realizer exists iff the least residue is a P2 instance), q0_dichotomy091 (S < (D-P)*r or (D-P)*r <= S, exhaustive), q0_classification_package091 (all four). P2 is NOT discharged: whether (D-P)*r <= S occurs for a genuine first-crossing word is the remaining open core, now localized to least residues only.",
      "- Computational (data/collatz_bound_091_summary.json): exhaustive first-crossing witness words (a in 1..8, length <= %d): %d words, least-residue P2 words %d, least-residue descent words %d; genuine-realizer search <= %d: found %d, unresolved %d, GENUINE P2 INSTANCES %d, q=0 genuine %d, q>0 genuine %d, margin-shift identity failures %d; genuine trajectories odd n < 200000: %d trajectories, descend at first crossing %d, q=0 %d, q>0 %d, least-residue-P2 trajectories %d, reconstruction failures %d, margin identity failures %d." % (MAXK, ws["first_crossing_words"], ws["least_residue_p2_words_all_lengths"], ws["least_residue_descent_words_all_lengths"], GENK, ws["genuine_realizer_found_le18"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine_le18"], ws["genuine_q0_count_le18"], ws["genuine_qpos_count_le18"], ws["margin_shift_identity_failures_le18"], tj["trajectories"], tj["descend_at_first_crossing"], tj["q0_trajectories"], tj["qpos_trajectories"], tj["least_residue_p2_trajectories"], tj["reconstruction_failures"], tj["margin_identity_failures"]),
      "- Verdict: CONDITIONAL -- the redirect was executed: P2 is reduced, formally, to the q=0 least-residue case for arbitrary words (a new constraint applying to arbitrary witness sequences, and the P2 search space per word collapses from all shifts q to the single least residue), and the companion computation classifies every first-crossing word in its domain by that case. But no hypothesis was discharged: the q=0 margin sign (D-P)*r vs S for genuine words remains open, as do P1 and the uniform bound. NEXT: attack the q=0 margin sign directly -- combine the 087 bound S < 2*D*(D-P) with the least-residue lower bound r >= 1 and the residue congruence P*r = D - S (mod 2D) to corner when (D-P)*r <= S can hold.",
      "- summary data/lean_091_summary.json; block lean/block091.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 106): Lean 091, q=0 classification of P2\nLean 091 proves the margin shift is additive in q, that q=0 descent propagates to every shift, and that a P2 instance at any genuine realizer reduces to a P2 instance at the least residue (q=0) -- the P2 search collapses to least residues. The companion enumeration classifies first-crossing words and genuine trajectories by the q=0 case. Data: data/collatz_bound_091_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_lr_p2": out["word_search"]["least_residue_p2_words_all_lengths"], "comp_p2": out["word_search"]["p2_instances_genuine_le18"], "comp_traj_lr_p2": out["word_search"]["genuine_trajectories"]["least_residue_p2_trajectories"], "tail": summary["compile_output_tail"][-700:]}))
