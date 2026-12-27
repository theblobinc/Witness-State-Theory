import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_083_mixed_chains_A_growth", "date": "2026-12-21", "run": 97, "driver": "v3_block083c"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def word_params(word):
    P = 3 ** len(word); D = 1 << sum(word); S = 0; Aj = 0
    for j, aj in enumerate(word):
        S += (3 ** (len(word) - 1 - j)) * (1 << Aj); Aj += aj
    return D, P, S

# ---- A: genuine starts < 50000 ----
BOUND = 50000
stab_inst = 0; lift_checks = 0; lift_viol = 0
for n0 in range(3, BOUND, 2):
    n = n0; word = []
    while True:
        if n <= 1: break
        a = v2(3 * n + 1); word.append(a); n = (3 * n + 1) >> a
        D, P, S = word_params(word)
        if D > P: break
        if 2 * D > n0 and n > 1:
            stab_inst += 1; lift_checks += 1
            aa = v2(3 * n + 1)
            D2, P2, S2 = word_params(word + [aa])
            R2 = residue_realizer(D2, P2, S2)
            M = 2 * D
            if (R2 - n0) % M != 0: lift_viol += 1
            elif not (0 <= (R2 - n0) // M < (1 << aa)): lift_viol += 1

# ---- B: abstract mixed chains from stabilized base words ----
bases = []
stack = [(1, 1, 0, ())]
while stack:
    D, P, S, word = stack.pop()
    k = len(word)
    if k >= 1:
        R = residue_realizer(D, P, S)
        if 2 * D > R: bases.append((D, P, S, word, R))
    if k == 8: continue
    a = 1
    while True:
        D2 = D << a; P2 = P * 3; S2 = 3 * S + D
        if D2 > P2 and k >= 4: break
        stack.append((D2, P2, S2, word + (a,)))
        a += 1
        if a > 6: break
chain_nodes = 0; mixed_nodes = 0; mod_checks = 0; mod_viol = 0
jump_checks = 0; jump_viol = 0; step_checks = 0; step_viol = 0
cross_total = 0; cross_nd = 0; cap_viol = 0; cross_excl = 0; jzj_checks = 0; jzj_viol = 0
for (D0, P0, S0, w0, R0) in bases:
    M0 = 2 * D0
    # state: D,P,S,word,R, jumps, steps, Aextra, seen_zero_since_jump, prev_was_jump_then_zero pattern track
    frontier = [(D0, P0, S0, w0, R0, 0, 0, 0, 0)]  # last field: phase 0=start,1=jumped,2=jumped+zero
    depth = 0
    while frontier and depth < 5:
        nxt = []
        for (D, P, S, w, R, jumps, steps, Aextra, phase) in frontier:
            M = 2 * D
            for a in range(1, 5):
                D2 = D << a; P2 = P * 3; S2 = 3 * S + D
                R2 = residue_realizer(D2, P2, S2)
                if (R2 - R) % M != 0: mod_viol += 1; continue
                t = (R2 - R) // M
                mod_checks += 1
                if not (0 <= t < (1 << a)): mod_viol += 1
                j2 = jumps + (1 if t >= 1 else 0)
                s2 = steps + 1; A2 = Aextra + a
                chain_nodes += 1
                if j2 >= 1 and s2 > j2: mixed_nodes += 1
                # mixed jump bound: R2 >= j2 * M0 whenever j2>=1? R is >= base residue; jumps add >= current modulus >= M0 each
                if j2 >= 1:
                    jump_checks += 1
                    if R2 < j2 * M0: jump_viol += 1
                # modulus growth: final modulus M0 * 2^A2 >= M0 * 2^s2 and > M0 * s2
                step_checks += 1
                Mf = M0 << A2
                if not (A2 >= s2 and Mf >= (M0 << s2) and Mf > M0 * s2): step_viol += 1
                ph2 = phase
                if t >= 1 and phase == 2:
                    jzj_checks += 1
                    if not (R2 >= 2 * M0): jzj_viol += 1
                if t >= 1: ph2 = 1
                elif phase == 1: ph2 = 2
                if D2 > P2:
                    cross_total += 1
                    c = D2 - P2
                    if R2 * c <= S2:
                        cross_nd += 1
                        if j2 >= 1 and not (j2 * M0 * c <= S2): cap_viol += 1
                    else:
                        if j2 >= 1 and j2 * M0 * c > S2: cross_excl += 1
                else:
                    nxt.append((D2, P2, S2, w + (a,), R2, j2, s2, A2, ph2))
        frontier = nxt; depth += 1
out = {"genuine_odd_starts_lt": BOUND, "stabilized_instances_genuine": stab_inst,
  "lift_checks_genuine": lift_checks, "lift_violations_genuine": lift_viol,
  "stabilized_base_words_abstract": len(bases), "chain_nodes_abstract": chain_nodes,
  "mixed_nodes_with_zero_steps_and_jumps": mixed_nodes,
  "modulus_lift_checks": mod_checks, "modulus_lift_violations": mod_viol,
  "jump_bound_checks_R_ge_jumps_M0": jump_checks, "jump_bound_violations": jump_viol,
  "step_A_growth_checks": step_checks, "step_A_growth_violations": step_viol,
  "jump_zero_jump_checks": jzj_checks, "jump_zero_jump_violations": jzj_viol,
  "crossings_from_chains": cross_total, "crossing_nondescending_cases": cross_nd,
  "crossing_excluded_by_mixed_bound": cross_excl, "cap_violations": cap_viol,
  "classification": "computationally verified within stated bounds: abstract mixed t=0/jump chains from stabilized base words (depth <= 8, extensions a in 1..4 up to 5 steps) satisfy R >= jumps * M0, final modulus M0*2^A >= M0*2^steps > M0*steps (A >= steps), the jump-zero-jump >= 2*M0 bound, and every non-descending crossing reached satisfies jumps*M0*c <= S (typed U_Q form). NOT a proof; P1/P2 open."}
assert lift_viol == 0 and mod_viol == 0 and jump_viol == 0 and step_viol == 0 and jzj_viol == 0 and cap_viol == 0
assert mod_checks > 100 and jump_checks > 0 and mixed_nodes > 0
open(os.path.join(LAB, "data", "collatz_mixed_083_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 083 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block083c.txt", os.path.join(lean_dir, "block083c.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "jumpchain_package082" in src, "082 missing"
assert "mixed_package083" not in src, "083 already present"
blocks_txt = open(os.path.join(lean_dir, "block083c.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work083c.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work083c.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_083_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["pow2_mono083", "pow2_gt083", "mixed_mod083", "mixed_jzj083", "mixed_cap083", "mixed_cap_excl083", "mixed_package083"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check083c.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check083c.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_083_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 083 mixed t=0/jump chains (pow2 monotone and > index; mixed modulus M*2^A >= M*2^L > M*L for A >= L; jump-zero-jump >= 2M; general mixed cap j*(M*c) <= S) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 082 all-jump chains beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 083 receipt (2026-12-21, run 97, mixed t=0/jump chains bounded via A_k growth, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: pow2_mono083 (2^L <= 2^A for L <= A, induction on A), pow2_gt083 (L < 2^L), mixed_mod083 (final modulus M*2^A >= M*2^L and > M*L when A >= L), mixed_jzj083 (jump, t=0 step, jump at non-shrinking moduli lands at or above 2*M), mixed_cap083 (j jumps with R >= j*M and R*c <= S force j*(M*c) <= S), mixed_cap_excl083, mixed_package083.",
      "- Computational (data/collatz_mixed_083_summary.json): genuine odd starts < %d: stabilized instances %d, lift checks %d (violations %d); abstract stabilized base words %d, chain nodes %d, mixed nodes (jumps and t=0 steps both present) %d, modulus lift checks %d (violations %d), jump-bound checks R >= jumps*M0 %d (violations %d), step/A-growth checks %d (violations %d), jump-zero-jump checks %d (violations %d), crossings from chains %d, non-descending crossings %d, crossings excluded by the mixed bound %d, cap violations %d." % (BOUND, stab_inst, lift_checks, lift_viol, len(bases), chain_nodes, mixed_nodes, mod_checks, mod_viol, jump_checks, jump_viol, step_checks, step_viol, jzj_checks, jzj_viol, cross_total, cross_nd, cross_excl, cap_viol),
      "- Verdict: CONDITIONAL -- mixed chains close the t=0-step gap left by 082: total steps L are bounded via A growth against any fixed modulus cap (M*L < final modulus), and j interleaved jumps still force j*(M0*c) <= S at a non-descending crossing (criterion (d), arbitrary irregular sequences); but no hypothesis was discharged and P1/P2 are unchanged -- open-hypothesis stack level. Next: push the first-crossing lift enumeration deeper, or attack the stabilized-continuation core directly (whether a non-descending continuation can avoid both jumps and crossings indefinitely).",
      "- summary data/lean_083_summary.json; block lean/block083c.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 97): Lean 083, mixed t=0/jump chains via A_k growth\nLean 083 bounds total steps, not just jumps: every step has a >= 1, so L steps give A >= L and final modulus M*2^A > M*L; t=0 steps preserve the realizer while the modulus grows, so interleaved jumps still cost a full current modulus each (jump-zero-jump >= 2M; j jumps force j*(M0*c) <= S at a non-descending crossing). Computational distributions are in data/collatz_mixed_083_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("modulus_lift_checks", "jump_bound_checks_R_ge_jumps_M0", "mixed_nodes_with_zero_steps_and_jumps", "jump_zero_jump_checks", "crossings_from_chains", "crossing_nondescending_cases")}, "tail": summary["compile_output_tail"][-700:]}))
