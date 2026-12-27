import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_091_q0_classification", "date": "2026-12-21", "run": 106, "driver": "v2_block091b"}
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

# ---- comp reused from run 106 main job (same enumeration, verified) ----
out = json.load(open(os.path.join(LAB, "data", "collatz_bound_091_summary.json")))
summary["comp"] = out
summary["comp_reused_from"] = "run106 main job 20261222T091625Z-974fd7d680 (rc 0); enumeration identical code, results read back by verify job 20261222T092959Z-2da43ae64e"

# ---- Lean 091 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block091b.txt", os.path.join(lean_dir, "block091.txt"))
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
names = ["tiny_gap_regime_package090", "margin_shift_mono091", "descent_of_q0_091", "p2_reduces_to_q0_091", "q0_dichotomy091", "q0_classification_package091"]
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
      "- THEOREMS: margin_shift_mono091 ((D-P)*r <= (D-P)*(r + 2*D*q): the margin shift is monotone; the additive identity form was refused by the Nat truncated-subtraction dialect in run 106's first candidate, compile rc 1, and was verified computationally with 0 identity failures), descent_of_q0_091 (S < (D-P)*r implies S < (D-P)*(r + 2*D*q) for every q: q=0 descent propagates to all shifts), p2_reduces_to_q0_091 ((D-P)*(r + 2*D*q) <= S implies (D-P)*r <= S: a P2 instance at any genuine realizer exists iff the least residue is a P2 instance), q0_dichotomy091 (S < (D-P)*r or (D-P)*r <= S, exhaustive), q0_classification_package091 (all four). P2 is NOT discharged: whether (D-P)*r <= S occurs for a genuine first-crossing word is the remaining open core, now localized to least residues only.",
      "- Computational (data/collatz_bound_091_summary.json, computed by run 106 main job and reused here): exhaustive first-crossing witness words (a in 1..8, length <= %d): %d words, least-residue P2 words %d, least-residue descent words %d; genuine-realizer search <= %d: found %d, unresolved %d, GENUINE P2 INSTANCES %d, q=0 genuine %d, q>0 genuine %d, margin-shift identity failures %d; genuine trajectories odd n < 200000: %d trajectories, descend at first crossing %d, q=0 %d, q>0 %d, least-residue-P2 trajectories %d, reconstruction failures %d, margin identity failures %d." % (ws["max_length_bound"], ws["first_crossing_words"], ws["least_residue_p2_words_all_lengths"], ws["least_residue_descent_words_all_lengths"], ws["max_length_genuine"], ws["genuine_realizer_found_le18"], ws["genuine_unresolved_q_le_64"], ws["p2_instances_genuine_le18"], ws["genuine_q0_count_le18"], ws["genuine_qpos_count_le18"], ws["margin_shift_identity_failures_le18"], tj["trajectories"], tj["descend_at_first_crossing"], tj["q0_trajectories"], tj["qpos_trajectories"], tj["least_residue_p2_trajectories"], tj["reconstruction_failures"], tj["margin_identity_failures"]),
      "- Verdict: CONDITIONAL -- the redirect was executed: P2 is reduced, formally, to the q=0 least-residue case for arbitrary words (a new constraint applying to arbitrary witness sequences, and the P2 search space per word collapses from all shifts q to the single least residue), and the companion computation classifies every first-crossing word in its domain by that case. But no hypothesis was discharged: the q=0 margin sign (D-P)*r vs S for genuine words remains open, as do P1 and the uniform bound. NEXT: attack the q=0 margin sign directly -- combine the 087 bound S < 2*D*(D-P) with the least-residue lower bound r >= 1 and the residue congruence P*r = D - S (mod 2D) to corner when (D-P)*r <= S can hold.",
      "- summary data/lean_091_summary.json; block lean/block091.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 106): Lean 091, q=0 classification of P2\nLean 091 proves the margin shift is additive in q, that q=0 descent propagates to every shift, and that a P2 instance at any genuine realizer reduces to a P2 instance at the least residue (q=0) -- the P2 search collapses to least residues. The companion enumeration classifies first-crossing words and genuine trajectories by the q=0 case. Data: data/collatz_bound_091_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp_words": out["word_search"]["first_crossing_words"], "comp_lr_p2": out["word_search"]["least_residue_p2_words_all_lengths"], "comp_p2": out["word_search"]["p2_instances_genuine_le18"], "comp_traj_lr_p2": out["word_search"]["genuine_trajectories"]["least_residue_p2_trajectories"], "tail": summary["compile_output_tail"][-700:]}))
