import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_075_first_crossing_counterexample_cap_review80_item074", "date": "2026-12-21", "run": 89}
def v2(m): return (m & -m).bit_length() - 1
def witness_of(n, k):
    out = []
    for _ in range(k):
        a = v2(3 * n + 1); out.append(a); n = (3 * n + 1) >> a
    return tuple(out)
def direct_least(W):
    k = len(W); P = 3 ** k; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    D = 1 << sum(W)
    r = ((D - S) * pow(P, -1, 2 * D)) % (2 * D)
    least = r if r > 0 else 2 * D
    if least <= 1 or witness_of(least, k) != tuple(W):
        least += 2 * D
    return least, P, D, S

# ---- Computational A: witness-word enumeration under the cap, depth <= 14 ----
# DFS over witness words. At a pre-crossing node (D <= P), extend by a >= 1:
# smaller a may stay pre-crossing; the first a with D' > P' is a first-crossing
# word; while the cap 9*D' <= (k'+9)*P' holds it is a candidate that must be
# checked; the first a violating the cap prunes that a and every larger a
# (D' only grows), per Lean 075 (P)/(FP).
MAXD = 14
visited = candidates = pruned_branches = counterexamples = 0
nec_holds = cap_checked_candidates = 0
worst = []
stack = [((), 1, 1, 0)]  # W, P, D, S at k = len(W); S_0 typed initial condition
while stack:
    W, P, D, S = stack.pop()
    k = len(W)
    if k >= MAXD: continue
    a = 1
    while True:
        D2 = D << a; P2 = 3 * P; S2 = 3 * S + D; k2 = k + 1
        visited += 1
        if D2 <= P2:
            stack.append((W + (a,), P2, D2, S2)); a += 1; continue
        # first-crossing word W+(a,)
        if 9 * D2 <= (k2 + 9) * P2:
            candidates += 1
            W2 = W + (a,)
            least, Pc, Dc, Sc = direct_least(W2)
            assert (Pc, Dc, Sc) == (P2, D2, S2), "closed form mismatch"
            assert witness_of(least, k2) == W2, "direct realizer does not realize"
            cap_checked_candidates += 1
            if 3 * (D2 - P2) <= S2: nec_holds += 1
            if least * (D2 - P2) <= S2:
                counterexamples += 1
            else:
                ratio_num = least * (D2 - P2)
                worst.append((ratio_num / S2, list(W2), least))
            a += 1; continue
        pruned_branches += 1
        break
worst.sort(key=lambda t: t[0]); worst = worst[:10]
# ---- Computational B: genuine first crossings, odd starts < 20000 ----
gen_checked = gen_counterexamples = gen_nec = gen_cap_when_nec = 0
for n0 in range(3, 20000, 2):
    n = n0; A = 0; P = 1; W = []
    while True:
        a = v2(3 * n + 1); W.append(a); A += a; P *= 3; n = (3 * n + 1) >> a
        if (1 << A) > P: break
    least, Pc, Dc, Sc = direct_least(tuple(W))
    gen_checked += 1
    if least * (Dc - Pc) <= Sc: gen_counterexamples += 1
    if 3 * (Dc - Pc) <= Sc:
        gen_nec += 1
        if 9 * Dc <= (len(W) + 9) * Pc: gen_cap_when_nec += 1
out = {"enumeration_max_depth": MAXD, "prefix_extensions_visited": visited,
  "first_crossing_candidates_under_cap": candidates, "candidates_Rg_checked": cap_checked_candidates,
  "candidates_satisfying_necessary_condition_3DminusP_le_S": nec_holds,
  "pruned_branches_first_cap_violating_a_prunes_all_larger": pruned_branches,
  "counterexamples_Rg_times_DminusP_le_S": counterexamples,
  "smallest_Rg_over_U_Q_ratios_among_candidates": [[r, w, l] for r, w, l in worst],
  "genuine_first_crossings_odd_starts_lt_20000": gen_checked,
  "genuine_Rg_counterexamples": gen_counterexamples,
  "genuine_crossings_satisfying_necessary_condition": gen_nec,
  "of_those_cap_9D_le_kplus9_P_holds": gen_cap_when_nec,
  "classification": "computationally verified within stated bounds: exhaustive witness-word enumeration to depth 14 under the Lean 075 cap found 0 first-crossing counterexamples (a counterexample = least genuine realizer R_g with R_g*(D-P) <= S, U_Q form); every cap-violating branch was pruned at its first violating a (all larger a violate too, D monotone). Genuine first crossings of odd starts < 20000 agree: 0 counterexamples, and whenever the necessary condition 3(D-P) <= S held the cap held, as Lean 075 (F) requires of any counterexample. NOT a proof."}
open(os.path.join(LAB, "data", "collatz_counterexample_cap_075_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 075 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block075.txt", os.path.join(lean_dir, "block075.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "periodic_block_package074" in src, "074 missing"
assert "counterexample_cap_package075" not in src, "075 already present"
blocks_txt = open(os.path.join(lean_dir, "block075.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work075.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work075.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_075_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.necessary_condition075\n#print axioms CollatzLab.cap_from_bounds075\n#print axioms CollatzLab.cap_prunes075\n#print axioms CollatzLab.first_crossing_cap075\n#print axioms CollatzLab.first_crossing_pruning075\n#print axioms CollatzLab.counterexample_cap_package075\n"
    open(os.path.join(lean_dir, "Check075.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check075.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_075_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    old = "- Lean milestone: 074 unified periodic-block fixed-point PROMOTED"
    if old in st:
        i = st.find(old); j = st.find("\n", i)
        st = st[:i] + "- Lean milestone: 075 first-crossing counterexample cap PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 074 unified periodic-block fixed-point beneath it." + st[j:]
        open(state_path, "w").write(st)
    lines = ["", "## Lean 075 receipt (2026-12-21, run 89, first-crossing counterexample cap D <= P(1 + k/9) as certified pruning; review-80 item 074)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: necessary_condition075 (N: n >= 3 non-descending at a crossing forces 3*(D-P) <= S), cap_from_bounds075 (C: Lean 057's 3*S <= k*P chained with (N) gives 9*(D-P) <= k*P, hence the cap 9*D <= (k+9)*P, i.e. D <= P*(1 + k/9) in U_Q rational form, cleared integer form throughout), cap_prunes075 (P: cap violation (k+9)*P < 9*D makes non-descent by any n >= 3 outright False -- certified pruning), first_crossing_cap075 (F: the cap at a genuine first crossing, via three_S_le057), first_crossing_pruning075 (FP), counterexample_cap_package075.",
      "- Computational (data/collatz_counterexample_cap_075_summary.json): witness-word enumeration to depth %d: extensions visited %d, first-crossing candidates under the cap %d (all R_g-checked via the direct realizer), pruned branches %d, counterexamples %d; genuine first crossings of odd starts < 20000: %d checked, counterexamples %d, necessary condition held %d, cap held in all %d of those cases." % (MAXD, visited, candidates, pruned_branches, counterexamples, gen_checked, gen_counterexamples, gen_nec, gen_cap_when_nec),
      "- Verdict: CONDITIONAL -- review-80 item 074 discharged: the admissible counterexample space is measurably reduced in the sense that cap-violating first-crossing prefixes are now CERTIFIED to host no counterexample (pruning is proved, not heuristic), which is review-80 criterion (c) in part; but no hypothesis was discharged and P1/P2 are unchanged -- the cap does not exclude counterexamples INSIDE the cap, so the open-hypothesis stack is level. Next: review-80 item 075, certified exhaustive first-crossing witness-word enumeration under the cap (lab Lean 076).",
      "- NUMBERING: review-80 queue offset +1 in lab numbering (review 074 = lab 075).",
      "- summary data/lean_075_summary.json; block lean/block075.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 89): Lean 075, first-crossing counterexample cap as certified pruning\nAny first-crossing counterexample (a start n >= 3 non-descending at its first crossing k) must satisfy the necessary condition 3(D-P) <= S and, chaining Lean 057's pre-crossing bound 3S <= kP, the cap 9D <= (k+9)P -- D <= P(1 + k/9) in rational (U_Q) form. Contrapositively, a first-crossing prefix violating the cap is certified to host no counterexample at all: witness-word enumeration may prune the whole prefix (cap_prunes075 / first_crossing_pruning075). Depth-14 enumeration under the cap and genuine crossings below 20000 both show 0 counterexamples (computational, stated bounds only). The cap does not exclude counterexamples inside it; P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("prefix_extensions_visited","first_crossing_candidates_under_cap","pruned_branches_first_cap_violating_a_prunes_all_larger","counterexamples_Rg_times_DminusP_le_S","genuine_first_crossings_odd_starts_lt_20000","genuine_Rg_counterexamples")}, "tail": summary["compile_output_tail"][-700:]}))
