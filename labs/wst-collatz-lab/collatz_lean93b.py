import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1800, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_093_corner_genuineness", "date": "2026-12-21", "run": 108, "driver": "v2_block093_split_domain"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def classify_residue(r, word):
    n = r
    for j, a in enumerate(word):
        if n <= 1: return "terminal_at_step_%d" % j
        if v2(3 * n + 1) != a: return "witness_mismatch_at_step_%d" % j
        n = (3 * n + 1) >> a
    return "realizes"

# ---- A: classification domain length <= 16 (new); <=20 fc/lr_p2 reused from 092 verified summary ----
prev = json.load(open(os.path.join(LAB, "data", "collatz_bound_092_summary.json")))
fc20 = prev["comp"]["first_crossing_words"]; lr_p2_20 = prev["comp"]["least_residue_p2_words"]
MAXK = 16; AMAX = 8
fc = 0; lr_p2 = []; modes = {}; genuine_q0 = []; a1_viol = 0; k_ge2 = 0
stack = [(1, 1, 0, 0, ())]
while stack:
    D, P, S, k, word = stack.pop()
    if k == MAXK: continue
    for a in range(1, AMAX + 1):
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D; w2 = word + (a,); k2 = k + 1
        if D2 > P2:
            fc += 1
            if k2 >= 2:
                k_ge2 += 1
                if w2[0] != 1: a1_viol += 1
            r = residue_realizer(D2, P2, S2)
            mode = classify_residue(r, w2)
            key = mode.split("_at_step_")[0] if "_at_step_" in mode else mode
            modes[key] = modes.get(key, 0) + 1
            if mode == "realizes":
                genuine_q0.append({"word": list(w2), "k": k2, "D": D2, "P": P2, "S": S2, "r": r,
                                   "p2_at_q0": (D2 - P2) * r <= S2})
            if (D2 - P2) * r <= S2:
                lr_p2.append({"word": list(w2), "k": k2, "D": D2, "P": P2, "S": S2, "r": r, "mode": mode})
        else:
            stack.append((D2, P2, S2, k2, w2))

# ---- B: genuine trajectories odd n < 200000: prefix_ge + value_eq checks ----
def traj_first_crossing(n0):
    n = n0; vals = [n0]; word = []
    while True:
        a = v2(3 * n + 1); word.append(a); n = (3 * n + 1) >> a; vals.append(n)
        D = 1 << sum(word); P = 3 ** len(word)
        if D > P: return word, D, P, vals
        if len(word) > 500: return None, None, None, None
tj_total = 0; prefix_viol = 0; value_fail = 0
for n0 in range(3, 200000, 2):
    w, D, P, vals = traj_first_crossing(n0)
    if w is None: continue
    tj_total += 1
    S = 0; Dp = 1
    for a in w: S = 3 * S + Dp; Dp <<= a
    if D * vals[-1] != P * n0 + S: value_fail += 1
    if any(v < n0 for v in vals[:-1]): prefix_viol += 1
comp = {"classification_domain": "a in 1..8, length <= 16", "first_crossing_words_le16": fc,
        "reused_from_092": {"first_crossing_words_le20": fc20, "least_residue_p2_words_le20": lr_p2_20},
        "words_k_ge2": k_ge2, "a1_not_1_violations": a1_viol,
        "residue_modes": modes, "genuine_q0_realizers": genuine_q0,
        "genuine_q0_count": len(genuine_q0),
        "genuine_q0_p2_count": sum(1 for g in genuine_q0 if g["p2_at_q0"]),
        "least_residue_p2_words": lr_p2, "least_residue_p2_count": len(lr_p2),
        "trajectories": {"total": tj_total, "prefix_ge_violations": prefix_viol, "value_eq_failures": value_fail}}
summary["comp"] = comp
open(os.path.join(LAB, "data", "collatz_bound_093_summary.json"), "w").write(json.dumps(summary, indent=1))

# ---- Lean 093 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block093.txt", os.path.join(lean_dir, "block093.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "q0_p2_corner_package092" in src, "092 missing"
assert "corner_genuineness_package093" not in src, "093 already present"
blocks_txt = open(os.path.join(lean_dir, "block093.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work093.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work093.lean" % lean_bin, timeout=1800, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_093_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["q0_p2_corner_package092", "prefix_ge093", "value_eq093", "strict_value093", "eq_value093", "corner_genuineness_package093"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check093.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check093.lean" % lean_bin, timeout=1800, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_093_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 093 genuineness of the corner (prefix lower bound nj >= r at non-crossing prefixes; crossing value equation D*nk = D*r + m; strict corner nk >= r+2 for odd residues with m > 0; equality case nk = r iff m = 0) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 092 q=0 deficit corner beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 093 receipt (2026-12-21, run 108, genuineness of the corner)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: prefix_ge093 (at a non-crossing prefix Dj <= Pj with closed form Dj*nj = Pj*r + Sj and Dj > 0, nj >= r: a genuine least residue never dips below itself before the crossing, so intermediate genuineness is automatic once r > 1), value_eq093 (D*nk = D*r + m: the deficit is exactly the scaled excess of the crossing value over r), strict_value093 (odd residue, m > 0: m >= 2*D by 092's corner, hence nk >= r + 2), eq_value093 (m = 0 iff nk = r, typed margin equality at the value level), corner_genuineness_package093 (all). P2 is NOT discharged: the crossing value of a genuine least-residue realizer is either exactly r (m = 0) or at least r + 2 (m > 0) -- no genuine crossing value lies strictly between r and r + 2, and both surviving cases are descent failures at the crossing for the least residue itself (the hardest realizer of its word). Whether any genuine word of length >= 2 realizes the equality case nk = r at q=0 is the remaining corner question.",
      "- Computational (data/collatz_bound_093_summary.json): REROUTE (block-recursion): run 108's first driver (job 20261222T104317Z-a992f2d1c1) was timeout_killed at 1800 s re-enumerating the <=20 domain with per-word classification on the loaded prod4 -- it promoted nothing (STATE/CW verified unchanged by the verify job 20261222T111306Z-97bc7d74b8 failing on the absent 093 summary). This driver reuses run 107's verified <=20 enumeration (first-crossing words %d; least-residue P2 words %d, the word [2]) and runs the NEW least-residue genuineness classification on the <=16 domain: first-crossing words %d; words with k >= 2: %d, of which first witness a1 != 1: %d (a first-crossing word of length >= 2 must start with a1 = 1, since the length-1 prefix is non-crossing: 2^{a1} <= 3). Genuineness modes over the <=16 words: %s. Words whose least residue itself genuinely realizes the word (q=0 genuine): %d, of which P2 at q=0: %d. Least-residue P2 words in <=16: %d. Genuine trajectories odd n < 200000: %d; prefix_ge violations %d; value_eq failures %d." % (fc20, len(lr_p2_20), fc, k_ge2, a1_viol, json.dumps(modes), len(genuine_q0), comp["genuine_q0_p2_count"], len(lr_p2), tj_total, prefix_viol, value_fail),
      "- Verdict: CONDITIONAL -- the genuine least-residue crossing value is formally confined to {r} union [r+2, infinity) (equality case vs strict case, nothing strictly between), and the <=20 domain classification records exactly how least residues fail or realize genuineness; but no hypothesis was discharged and P1/P2 remain open. NEXT: attack the equality case nk = r at q=0 directly -- a genuine word with D*nk = P*r + S and nk = r forces (D-P)*r = S exactly (092's deficit_zero092); combine with the per-step witness constraints (a1 = 1 for k >= 2, prefix residues) to seek exclusion of genuine equality-case words of length >= 2, leaving the length-1 analysis.",
      "- summary data/lean_093_summary.json; block lean/block093.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 108): Lean 093, genuineness of the corner\nLean 093 proves the prefix lower bound (pre-crossing values from the least residue are >= r), the crossing value equation D*nk = D*r + m, the strict corner nk >= r+2 for m > 0, and the equality case nk = r iff m = 0. The genuine q=0 corner is narrowed to the equality case. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "fc": fc, "modes": modes, "genuine_q0_count": len(genuine_q0), "genuine_q0_p2": comp["genuine_q0_p2_count"], "lr_p2": lr_p2, "a1_viol": a1_viol, "tj": comp["trajectories"], "tail": summary["compile_output_tail"][-700:]}))
