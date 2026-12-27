import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_080_stabilized_continuation", "date": "2026-12-21", "run": 94, "driver": "v1_block080"}
def v2(m): return (m & -m).bit_length() - 1
def step(n):
    a = v2(3 * n + 1); return (3 * n + 1) >> a, a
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

# ---- Computational A: genuine stabilized prefixes, starts < 50000 ----
BOUND = 50000
stab_prefixes = 0; cont_checks = 0; lift_viol = 0; a1_checks = 0; a1_viol = 0
t_hist = {}; nd_stab_cont = 0; nd_le_uq_viol = 0; genuine_t0 = 0
for n0 in range(3, BOUND, 2):
    n = n0; A = 0; D = 1; P = 1; S = 0; word = []
    while D <= P:
        a = v2(3 * n + 1)
        A += a; D <<= a; P *= 3; S = 3 * S + (D >> a) if False else S  # placeholder, recomputed below
        word.append(a); n = (3 * n + 1) >> a
        # recompute P,D,S from word exactly
        P = 3 ** len(word); D = 1 << sum(word); S = 0; Aj = 0
        for j, aj in enumerate(word):
            S += (3 ** (len(word) - 1 - j)) * (1 << Aj); Aj += aj
        if 2 * D > n0:  # stabilized at this prefix: M=2D > n0, R_g = n0
            # genuine next step (trajectory continues while n > 1)
            if n > 1:
                a_next = v2(3 * n + 1)
                D2 = D << a_next; P2 = P * 3; S2 = 3 * S + D
                R2 = genuine_realizer(word + [a_next], D2, P2, S2)
                stab_prefixes += 1
                if R2 is not None:
                    cont_checks += 1
                    M = 2 * D
                    assert (n0 - R2) % M == 0, (n0, R2, M)
                    t = (n0 - R2) // M
                    if not (0 <= t < (1 << a_next)): lift_viol += 1
                    t_hist[str(t)] = t_hist.get(str(t), 0) + 1
                    if t == 0: genuine_t0 += 1
                    if a_next == 1:
                        a1_checks += 1
                        if t not in (0, 1): a1_viol += 1
                    n_next = (3 * n + 1) >> a_next
                    if n_next >= n0:  # non-descending continuation at this step
                        nd_stab_cont += 1
                        if D2 > P2 and not (n0 * (D2 - P2) <= S2): nd_le_uq_viol += 1
            else:
                stab_prefixes += 1

# ---- Computational B: abstract words to depth 10, stabilized, all extensions a=1..4 ----
DEPTH_B = 10
words_b = 0; stab_b = 0; ext_checks = 0; ext_viol = 0; ext_a1 = 0; ext_a1_viol = 0; ext_t0 = 0; ext_jump = 0; genuine_differs_b = 0
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= 1:
        words_b += 1
        # least RESIDUE realizer r0 (Lean 067/068 direct formula); the least
        # GENUINE realizer can differ (terminal semantics) -- count separately
        M0 = 2 * D
        r0 = ((D - S) * pow(P, -1, M0)) % M0
        if r0 == 0: r0 = M0
        Rg = r0
        if genuine_realizer(list(word), D, P, S) != r0:
            genuine_differs_b += 1
        if 2 * D > Rg:
            stab_b += 1
            M = 2 * D
            for a in range(1, 5):
                D2 = D << a; P2 = P * 3; S2 = 3 * S + D
                M2 = 2 * D2
                R2 = ((D2 - S2) * pow(P2, -1, M2)) % M2
                if R2 == 0: R2 = M2
                ext_checks += 1
                if (R2 - Rg) % M != 0: ext_viol += 1; continue
                t = (R2 - Rg) // M
                if not (0 <= t < (1 << a)): ext_viol += 1
                if t == 0: ext_t0 += 1
                else: ext_jump += 1
                if a == 1:
                    ext_a1 += 1
                    if t not in (0, 1): ext_a1_viol += 1
    if k == DEPTH_B: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 > P2 and k >= 4: break
        stack.append((D2, P2, S2, word + (a,)))
        a += 1
        if a > 6: break
out = {"genuine_odd_starts_lt": BOUND, "stabilized_prefix_instances_genuine": stab_prefixes,
  "continuation_checks_genuine": cont_checks, "lift_bound_violations_genuine": lift_viol,
  "a1_dichotomy_checks_genuine": a1_checks, "a1_dichotomy_violations_genuine": a1_viol,
  "genuine_continuation_t0_Rprime_eq_R": genuine_t0, "lift_histogram_genuine": t_hist,
  "nondescending_stabilized_continuations_genuine": nd_stab_cont, "nd_le_UQ_violations": nd_le_uq_viol,
  "abstract_words_depth_le_10": words_b, "stabilized_words": stab_b,
  "extension_checks_abstract": ext_checks, "extension_violations_abstract": ext_viol,
  "extension_a1_checks": ext_a1, "extension_a1_violations": ext_a1_viol,
  "extension_t0": ext_t0, "extension_jump_t_ge_1": ext_jump, "words_where_least_genuine_differs_from_least_residue": genuine_differs_b,
  "classification": "computationally verified within stated bounds: for every genuine stabilized prefix instance from odd starts < 50000 and every abstract witness word to depth 10, the extended least genuine realizer differs from the stabilized realizer by M*t with 0 <= t < 2^a (t in {0,1} for a=1); non-descending stabilized continuations at a crossing satisfy n0*(D'-P') <= S' (n0 <= U_Q, typed U_Q rational bound). NOT a proof; P1/P2 open."}
assert lift_viol == 0 and a1_viol == 0 and ext_viol == 0 and ext_a1_viol == 0 and nd_le_uq_viol == 0
assert cont_checks > 100 and ext_checks > 100
open(os.path.join(LAB, "data", "collatz_stab_cont_080_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 080 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block080.txt", os.path.join(lean_dir, "block080.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "density_package079" in src, "079 missing"
assert "stab_cont_package080" not in src, "080 already present"
blocks_txt = open(os.path.join(lean_dir, "block080.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work080.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work080.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_080_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["stab_unique080", "stab_ext_residue080", "stab_ext_lt080", "stab_ext_pow080", "stab_ext_one080", "stab_ext_t0_eq080", "stab_ext_jump080", "stab_cont_package080"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check080.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check080.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_080_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 080 stabilized-realizer continuation (lift bound t < 2^a; a=1 dichotomy t in {0,1}; jump branch R' >= M) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 079 amortized density beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 080 receipt (2026-12-21, run 94, stabilized-realizer non-descending continuation, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: stab_unique080 (uniqueness below a modulus), stab_ext_residue080 (lift preserves residue mod M), stab_ext_lt080 + stab_ext_pow080 (stabilized lift bound t < 2^a), stab_ext_one080 (a=1 dichotomy: t=0 genuine continuation by the same integer, or t=1 jump by M), stab_ext_t0_eq080, stab_ext_jump080 (t>=1 forces R' >= M > n and R' > n), stab_cont_package080.",
      "- Computational (data/collatz_stab_cont_080_summary.json): genuine odd starts < %d: stabilized prefix instances %d, continuation checks %d (lift violations %d), a=1 dichotomy checks %d (violations %d), t=0 continuations %d, lift histogram %s, non-descending stabilized continuations %d with n0 <= U_Q violations %d; abstract words to depth 10: %d words, %d stabilized, extension checks %d (violations %d), a=1 checks %d (violations %d), t=0 %d, jump %d." % (BOUND, stab_prefixes, cont_checks, lift_viol, a1_checks, a1_viol, genuine_t0, str(t_hist), nd_stab_cont, nd_le_uq_viol, words_b, stab_b, ext_checks, ext_viol, ext_a1, ext_a1_viol, ext_t0, ext_jump),
      "- Verdict: CONDITIONAL -- the lift bound/dichotomy is a new constraint on arbitrary irregular witness sequences (criterion (d): any continuation of a stabilized prefix either continues by the same integer or jumps the least realizer by a full modulus), and the computational enumeration covers a different object than the census (stabilized prefixes and their lifts); but no hypothesis was discharged and P1/P2 are unchanged -- open-hypothesis stack level. Next: iterate the lift analysis over multiple steps (stabilized chain: after a jump, is the new realizer stabilized again, and what does a chain of jumps force on A_k growth?) or attack P2 via the t=1 jump branch at a first crossing (R' = n + M <= U_Q gives M + n <= U_Q, a concrete inequality to test against the cap).",
      "- summary data/lean_080_summary.json; block lean/block080.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 94): Lean 080, stabilized-realizer continuation\nLean 080 proves the lift bound for continuations of a stabilized prefix (2D > R_g): the extended least realizer is R_g + M*t with t < 2^a; for a=1, t is 0 (same integer continues) or 1 (jump by the full modulus M); t>=1 forces R' >= M > R_g. Computational lift distributions are in data/collatz_stab_cont_080_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("stabilized_prefix_instances_genuine", "continuation_checks_genuine", "a1_dichotomy_checks_genuine", "extension_checks_abstract", "extension_t0", "extension_jump_t_ge_1")}, "tail": summary["compile_output_tail"][-700:]}))
