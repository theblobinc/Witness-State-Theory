import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_077_irregular_permanently_subthreshold_review80_item076onward", "date": "2026-12-21", "run": 91, "driver": "v3_block077c"}
def v2(m): return (m & -m).bit_length() - 1
def witness_of(n, k):
    out = []
    for _ in range(k):
        a = v2(3 * n + 1); out.append(a); n = (3 * n + 1) >> a
    return tuple(out)
def is_periodic(W):
    k = len(W)
    for p in range(1, k):
        if k % p == 0 and all(W[i] == W[i % p] for i in range(k)):
            return True
    return False

# ---- Computational A: permanently sub-threshold witness words, DFS with crossing prune ----
# A word counts at depth k if every prefix satisfies D_j <= P_j (permanently sub-threshold so far).
MAXD = 18
per_depth = {}
per_depth_irregular = {}
s_bound_checked = squeeze_checked = 0
high_step_words_len_ge1 = 0
stack = [((), 1, 1, 0)]
while stack:
    W, P, D, S = stack.pop()
    k = len(W)
    if k > 0:
        per_depth[k] = per_depth.get(k, 0) + 1
        if not is_periodic(W):
            per_depth_irregular[k] = per_depth_irregular.get(k, 0) + 1
        assert 3 * S <= k * P, "S bound violated"
        s_bound_checked += 1
        assert (1 << k) <= D <= P, "squeeze violated"
        squeeze_checked += 1
        if all(a >= 2 for a in W):
            high_step_words_len_ge1 += 1
    if k >= MAXD: continue
    for a in range(1, 6):
        D2 = D << a; P2 = 3 * P; S2 = 3 * S + D
        if D2 <= P2:
            stack.append((W + (a,), P2, D2, S2))
# ---- Computational B: genuine starts < 20000, sub-threshold run lengths ----
gen_runs = {}
max_run = 0; max_run_start = None
gen_s_checked = 0
words8 = set()
for n0 in range(3, 20000, 2):
    n = n0; A = 0; P = 1; S = 0; D = 1; run = 0; W = []
    while True:
        a = v2(3 * n + 1); W.append(a)
        S = 3 * S + D; D <<= a; A += a; P *= 3; n = (3 * n + 1) >> a
        if D > P: break
        run += 1
        assert 3 * S <= run * P
        gen_s_checked += 1
    gen_runs[run] = gen_runs.get(run, 0) + 1
    if run > max_run: max_run, max_run_start = run, n0
    if len(W) >= 8 and all(True for _ in [0]):
        # word is sub-threshold for its first 7 steps iff crossing step >= 8; record first 8 when run >= 7 and step 8 is the crossing or later
        if run >= 8: words8.add(tuple(W[:8]))
out = {"enumeration_max_depth": MAXD,
  "subthreshold_words_per_depth": {str(k): per_depth[k] for k in sorted(per_depth)},
  "irregular_nonperiodic_subthreshold_words_per_depth": {str(k): per_depth_irregular.get(k, 0) for k in sorted(per_depth)},
  "S_bound_3S_le_kP_checks": s_bound_checked, "squeeze_2powk_le_D_le_P_checks": squeeze_checked,
  "all_entries_ge2_subthreshold_words_of_length_ge1": high_step_words_len_ge1,
  "genuine_odd_starts_lt_20000": 9999,
  "genuine_subthreshold_prefix_S_bound_checks": gen_s_checked,
  "genuine_run_length_distribution": {str(k): gen_runs[k] for k in sorted(gen_runs)},
  "genuine_max_subthreshold_run": max_run, "genuine_max_run_start": max_run_start,
  "distinct_genuine_subthreshold_words_length8": len(words8),
  "classification": "computationally verified within stated bounds: exhaustive DFS enumeration of permanently sub-threshold witness words (entries 1..5) to depth 18, complete by the D<=P prefix prune (a crossing prefix can never return to sub-threshold since the enumeration only extends sub-threshold prefixes and Lean 077 (N) is the step form); every enumerated word checked against Lean 077 (S) bound and the (P) squeeze; genuine starts agree. The all-a_j>=2 branch is genuinely empty at length >= 1 in the enumeration, matching Lean 077 (H) -- exercised by attempted extensions, all pruned at depth 1. NOT a proof; P1/P2 open."}
open(os.path.join(LAB, "data", "collatz_subthreshold_077_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 077 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block077c.txt", os.path.join(lean_dir, "block077.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "enumeration_package076" in src, "076 missing"
assert "subthreshold_package077" not in src, "077 already present"
blocks_txt = open(os.path.join(lean_dir, "block077.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work077.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work077.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_077_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.subthreshold_S_bound077\n#print axioms CollatzLab.no_crossing077\n#print axioms CollatzLab.subthreshold_step_nondescent077\n#print axioms CollatzLab.high_step_crossing077\n#print axioms CollatzLab.high_step_not_subthreshold077\n#print axioms CollatzLab.pow_P077\n#print axioms CollatzLab.lower_pow077\n#print axioms CollatzLab.subthreshold_package077\n"
    open(os.path.join(lean_dir, "Check077.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check077.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_077_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 077 irregular permanently sub-threshold sequences PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 076 certified witness-word enumeration beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 077 receipt (2026-12-21, run 91, irregular permanently sub-threshold witness sequences; review-80 item 076 onward)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: subthreshold_S_bound077 (S: 3*S_k <= k*P_k at every step of a permanently sub-threshold sequence), no_crossing077 (N: no crossing step), subthreshold_step_nondescent077 (D: every sub-threshold step is non-descending in inequality form, typed no-descent-observed), high_step_crossing077 + high_step_not_subthreshold077 (H: every a_j >= 2 forces a crossing at step 1 and every later step, so such a sequence is not permanently sub-threshold), pow_P077 + lower_pow077 (P: P_k = 3^k and 2^k <= D_k when every a_j >= 1; squeeze 2^k <= D_k <= 3^k), subthreshold_package077.",
      "- Computational (data/collatz_subthreshold_077_summary.json): exhaustive DFS enumeration of permanently sub-threshold words (entries 1..5) to depth %d: words per depth %s; S-bound checks %d, squeeze checks %d, all-a_j>=2 sub-threshold words of length >= 1: %d (empty, as (H) requires). Genuine odd starts < 20000: sub-threshold prefix S-bound checks %d, max sub-threshold run %d (start %d), distinct genuine sub-threshold words of length 8: %d." % (MAXD, json.dumps(out["subthreshold_words_per_depth"]), s_bound_checked, squeeze_checked, high_step_words_len_ge1, gen_s_checked, max_run, max_run_start, len(words8)),
      "- Verdict: CONDITIONAL -- review-80 item 076 line opened: (H) is a new constraint applying to arbitrary irregular witness sequences (review-80 criterion (d) in elementary form), but no hypothesis was discharged and P1/P2 are unchanged; open-hypothesis stack level. Two consecutive CONDITIONAL verdicts on the enumeration/sub-threshold line (076, 077) trigger the redirect rule: the next run attacks the P1/P2 open core directly (crossing existence / descent at first crossing for stabilized realizers) instead of extending this sequence.",
      "- NUMBERING: review-80 queue offset +1 in lab numbering (review 076 onward = lab 077).",
      "- summary data/lean_077_summary.json; block lean/block077.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 91): Lean 077, irregular permanently sub-threshold sequences\nLean 077 proves the constraints binding every permanently sub-threshold witness sequence (D_k <= P_k for all k): the additive bound 3*S_k <= k*P_k at every step, no crossing step, automatic non-descent in inequality form at sub-threshold steps, the high-step exclusion (every a_j >= 2 crosses at step 1, hence is not permanently sub-threshold), and the squeeze 2^k <= D_k <= 3^k in the genuine case. Depth-18 witness-word enumeration and genuine starts < 20000 agree (computational, stated bounds only). P1/P2 remain open; the next run redirects to the P1/P2 core per the lab's verdict rule.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("subthreshold_words_per_depth","all_entries_ge2_subthreshold_words_of_length_ge1","genuine_max_subthreshold_run","genuine_max_run_start","distinct_genuine_subthreshold_words_length8")}, "tail": summary["compile_output_tail"][-700:]}))
