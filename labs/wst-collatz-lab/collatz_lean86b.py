import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_086_p2_prefix_search", "date": "2026-12-21", "run": 101, "driver": "v2_block086b_bycontra_fix"}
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

# ---- A: ALL first-crossing witness words, a in 1..8, length <= 15 ----
MAXK = 15; AMAX = 8; QMAX = 64
fc_words = 0; genuine_found = 0; genuine_unresolved = 0; p2_instances = 0
lr_instances = 0; lr_instance_details = []; max_q = 0; noncross_at_max = 0
min_margin = None; min_margin_word = None
stack = [(1, 1, 0, 0, ())]
while stack:
    D, P, S, k, word = stack.pop()
    if k == MAXK:
        noncross_at_max += 1; continue
    for a in range(1, AMAX + 1):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D; w2 = word + (a,)
        if D2 > P2:
            fc_words += 1
            R = residue_realizer(D2, P2, S2)
            if (D2 - P2) * R <= S2:
                lr_instances += 1
                if len(lr_instance_details) < 10:
                    lr_instance_details.append({"word": list(w2), "least_residue": R, "S": S2, "D": D2, "P": P2})
            Rg, q = genuine_shift(R, D2, w2, QMAX)
            if Rg is None:
                genuine_unresolved += 1
            else:
                genuine_found += 1; max_q = max(max_q, q)
                margin = (D2 - P2) * Rg - S2
                if margin <= 0:
                    p2_instances += 1
                if min_margin is None or margin < min_margin:
                    min_margin = margin; min_margin_word = list(w2)
        else:
            stack.append((D2, P2, S2, k + 1, w2))
# ---- B: genuine odd starts < 100000 at their first crossing ----
BOUND = 100000
starts = 0; start_p2 = 0; rg_le_start_viol = 0; rg_uq_viol = 0
for n0 in range(3, BOUND, 2):
    n = n0; D = 1; P = 1; S = 0; word = []
    while n > 1:
        a = v2(3 * n + 1); D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        word.append(a); D, P, S = D2, P2, S2; n = (3 * n + 1) >> a
        if D > P: break
    starts += 1
    if (D - P) * n0 <= S: start_p2 += 1
    R = residue_realizer(D, P, S)
    Rg, q = genuine_shift(R, D, tuple(word), QMAX)
    if Rg is None or Rg > n0: rg_le_start_viol += 1
    if Rg is not None and (D - P) * Rg <= S: rg_uq_viol += 1
out = {"word_search": {"a_max": AMAX, "max_length": MAXK, "first_crossing_words": fc_words, "genuine_realizer_found": genuine_found, "genuine_unresolved_q_le_64": genuine_unresolved, "p2_instances_genuine": p2_instances, "least_residue_at_or_below_UQ_instances": lr_instances, "least_residue_instance_details_first10": lr_instance_details, "max_genuine_shift_q": max_q, "min_genuine_margin_(D-P)*Rg_minus_S": min_margin, "min_margin_word": min_margin_word, "noncrossing_words_at_max_length": noncross_at_max},
       "genuine_starts": {"odd_starts_lt": BOUND, "starts_checked": starts, "p2_instances_at_first_crossing": start_p2, "Rg_le_start_violations": rg_le_start_viol, "Rg_at_or_below_UQ_violations": rg_uq_viol},
       "classification": "computationally verified within stated bounds: exhaustive first-crossing witness-word enumeration (a in 1..8, length <= 15) finds ZERO genuine P2 instances (minimum genuine realizer R_g > U_Q at every first crossing, multiplied form (D-P)*Rg > S); the least-residue test alone yields candidates at or below U_Q whose genuine shift descends (terminal-early, Lean 071 phenomenon), so R (least residue) and R_g (least genuine) remain distinct search objects. Genuine odd starts < 100000 cross-check: zero P2 instances, R_g <= n0 and R_g > U_Q throughout. NOT a proof; P1/P2 OPEN."}
assert genuine_unresolved == 0 and p2_instances == 0 and start_p2 == 0 and rg_le_start_viol == 0 and rg_uq_viol == 0
assert fc_words > 20000 and genuine_found == fc_words
open(os.path.join(LAB, "data", "collatz_p2_search_086_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 086 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block086b.txt", os.path.join(lean_dir, "block086b.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "amortized_package085" in src, "085 missing"
assert "p2_search_package086" not in src, "086 already present"
blocks_txt = open(os.path.join(lean_dir, "block086b.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work086.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work086.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_086_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["nondescent_at_crossing_iff086", "p2_counterexample_forces_min086", "descent_from_min086", "p2_search_package086"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check086.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check086.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_086_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 086 P2 prefix search (non-descent at a crossing iff n*(D-P) <= S, the multiplied U_Q test; minimum-realizer search sufficiency: any P2 counterexample forces Rg*(D-P) <= S; descent from the minimum) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 085 amortized crossing beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    ws = out["word_search"]; gs = out["genuine_starts"]
    lines = ["", "## Lean 086 receipt (2026-12-21, run 101, P2 prefix search: minimum-realizer sufficiency, P2 core redirect)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: nondescent_at_crossing_iff086 (at a crossing P < D: D*n <= P*n + S iff n*(D-P) <= S, the exact multiplied U_Q test), p2_counterexample_forces_min086 (any P2 counterexample realizer n forces Rg*(D-P) <= S for every Rg <= n -- checking the minimum genuine realizer decides P2 per residue class), descent_from_min086 (S < Rg*(D-P) implies every n >= Rg descends), p2_search_package086 (all + 078 crossing_descent_criterion078).",
      "- Computational (data/collatz_p2_search_086_summary.json): exhaustive first-crossing witness words (a in 1..8, length <= %d): %d words, genuine realizer found %d, unresolved (q <= 64) %d, GENUINE P2 INSTANCES %d, least-residue at-or-below-U_Q candidates %d (genuine shifts descend -- terminal-early), max genuine shift q %d, min genuine margin (D-P)*Rg - S = %s; non-crossing words at max length %d. Genuine odd starts < %d: %d checked, P2 instances %d, Rg <= n0 violations %d, Rg at-or-below-U_Q violations %d." % (MAXK, ws["first_crossing_words"], ws["genuine_realizer_found"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine"], ws["least_residue_at_or_below_UQ_instances"], ws["max_genuine_shift_q"], str(ws["min_genuine_margin_(D-P)*Rg_minus_S"]), ws["noncrossing_words_at_max_length"], BOUND, gs["starts_checked"], gs["p2_instances_at_first_crossing"], gs["Rg_le_start_violations"], gs["Rg_at_or_below_UQ_violations"]),
      "- Verdict: CONDITIONAL -- the redirect to the P2 core was executed: Lean 086 proves the per-class search reduction (criterion + minimum-realizer sufficiency, a new constraint applying to arbitrary irregular witness sequences in criterion (d) shape) and the exhaustive word search to length 15 finds zero genuine P2 instances, but no hypothesis was discharged and P1/P2 remain open -- open-hypothesis stack level. The least-residue/genuine distinction is now load-bearing in the search itself. Next: extend the word search by length under the 075 cap and attack the stabilized-realizer continuation (why the genuine shift always clears U_Q), or record a PLATEAU if the next extension again yields volume only.",
      "- summary data/lean_086_summary.json; block lean/block086b.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 101): Lean 086, P2 prefix search\nLean 086 proves the P2 search reduction: at a first crossing, non-descent is exactly the multiplied U_Q test n*(D-P) <= S, and any counterexample in a residue class forces its minimum genuine realizer to pass that test -- so checking R_g per class is a complete P2 search. The exhaustive first-crossing word enumeration (a in 1..8, length <= 15) finds zero genuine P2 instances; least-residue candidates at or below U_Q exist but their genuine shifts descend. Data: data/collatz_p2_search_086_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_p2": out["word_search"]["p2_instances_genuine"], "comp_lr": out["word_search"]["least_residue_at_or_below_UQ_instances"], "tail": summary["compile_output_tail"][-700:]}))
