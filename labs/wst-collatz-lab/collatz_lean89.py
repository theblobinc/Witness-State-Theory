import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_089_residual_attack_prefix_gap", "date": "2026-12-21", "run": 104, "driver": "v1_block089"}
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
        "noncrossing_words_at_max_length": noncross_at_max},
       "classification": "computationally verified within stated bounds: exhaustive first-crossing witness words (a in 1..8, length <= 20): the 087 bound holds throughout; coverage by the proved cases of 087/088/089 is counted and the residual after all of them is the quantified open core. Needed-gap g* = least g with S < 2*D*g over the 088-residual words. Genuine-realizer P2 search to length <= 18. NOT a proof; the bound for arbitrary prefixes and P1/P2 remain OPEN."}
open(os.path.join(LAB, "data", "collatz_bound_089_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 088 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block089.txt", os.path.join(lean_dir, "block089.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "bound_attack_package088" in src, "088 missing"
assert "residual_attack_package089" not in src, "089 already present"
blocks_txt = open(os.path.join(lean_dir, "block089.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work089.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work089.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_089_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["prefix_bound_step088", "bound_of_short_prefix088", "bound_of_gap_scaled088", "residual_attack_package089"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check089.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check089.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_089_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 089 residual attack (prefix-gap case k <= 6*gap in multiplied form, strict-slack prefix step, double-ratio case g=2) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 088 bound attack beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    ws = out["word_search"]
    lines = ["", "## Lean 089 receipt (2026-12-21, run 104, residual attack: prefix-gap case, strict-slack step, double-ratio case)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: bound_of_prefix_gap089 (3*S <= K, K <= 3*(2*P*(D-P)), 2*P*(D-P) < 2*D*(D-P) imply S < 2*D*(D-P): the 087 bound for prefixes whose gap is at least a sixth of their length, via the 088 prefix bound), prefix_bound_step_strict089 (the prefix step with slack carried: D + d <= P implies 3*(3*S + D) <= 3*m + 3*P - 3*d), bound_of_double_ratio089 (S < 4*D with gap >= 2 implies the bound; g=2 of 088 (C)), residual_attack_package089 (all + 088 step). The bound for arbitrary prefixes is NOT proved: the residual after all proved cases is named below.",
      "- Computational (data/collatz_bound_089_summary.json): exhaustive first-crossing witness words (a in 1..8, length <= %d; genuine search <= %d): %d words, bound violations %d, prefix-bound violations %d over %d nodes; 088-residual %d with max needed g* %s (word %s), min gap %s, max g*/gap %.6f; covered by prefix-gap case %d, by double-ratio case %d, by ANY proved case (087/088/089) %d, RESIDUAL after all %d (examples %s); non-crossing steps with strict D < P: %d of %d; genuine found %d, unresolved %d, GENUINE P2 INSTANCES %d, q=0 genuine P2 %d." % (MAXK, GENK, ws["first_crossing_words"], ws["bound_violations"], ws["prefix_bound_violations"], ws["nodes_checked"], ws["residual088_neither"], str(ws["residual088_max_needed_gstar"]), str(ws["residual088_gstar_word"]), str(ws["residual088_min_gap"]), ws["residual088_max_gstar_over_gap"], ws["covered_prefix_gap089"], ws["covered_double_ratio089"], ws["covered_any_proved_case_089"], ws["residual089"], str(ws["residual089_examples_first10"][:3]), ws["noncrossing_steps_strict_D_lt_P"], ws["steps_total"], ws["genuine_realizer_found_le18"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine_le18"], ws["q0_genuine_p2_instances_le18"]),
      "- Verdict: CONDITIONAL -- Lean 089 attacks the 088 residual directly: the prefix-gap case and double-ratio case are new proved sufficient conditions and the computation counts exactly how much of the residual they discharge; the strict-slack step records the mechanism for a sharpened prefix bound. But the bound for arbitrary prefixes (short gap relative to length, S >= 4*D) is not discharged and P1/P2 remain open -- open-hypothesis stack level. Next: accumulate the strict-slack into a sharpened prefix bound 3*S_k <= k*P_k - (accumulated slack term) and re-measure the residual; if the residual stabilizes as a specific near-critical family, classify that family directly.",
      "- summary data/lean_089_summary.json; block lean/block089.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 104): Lean 089, residual attack\nLean 089 proves the prefix-gap case (gap at least a sixth of the prefix length, via the 088 prefix bound), the strict-slack prefix step, and the double-ratio case (g=2). The companion enumeration (length <= 20) verifies the bound throughout its domain and counts the residual words that no proved case (087/088/089) covers -- that residual is the named open core. Data: data/collatz_bound_089_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_bound_viol": out["word_search"]["bound_violations"], "comp_prefix_viol": out["word_search"]["prefix_bound_violations"], "comp_residual": out["word_search"]["residual089"], "comp_p2": out["word_search"]["p2_instances_genuine_le18"], "tail": summary["compile_output_tail"][-700:]}))
