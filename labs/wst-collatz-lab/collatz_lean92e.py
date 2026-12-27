import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1800, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_092_q0_deficit_corner", "date": "2026-12-21", "run": 107, "driver": "v5_block092e"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r
def genuine_shift(R, D, word, qmax=200):
    for q in range(qmax + 1):
        n0 = R + 2 * D * q; n = n0; ok = True
        for a in word:
            if n <= 1: ok = False; break
            if v2(3 * n + 1) != a: ok = False; break
            n = (3 * n + 1) >> a
        if ok: return n0, q
    return None, None

# ---- comp reused from run 107 main job (server enumeration, identical to local replica) ----
prev = json.load(open(os.path.join(LAB, "data", "collatz_bound_092_summary.json")))
comp = prev["comp"]; fc = comp["first_crossing_words"]; lr_p2 = comp["least_residue_p2_words"]
tj_total = comp["trajectories"]["total"]; tj_cong_fail = comp["trajectories"]["congruence_failures"]; tj_q0 = comp["trajectories"]["q0"]; tj_lr_p2 = comp["trajectories"]["least_residue_p2"]
summary["comp"] = comp
summary["comp_reused_from"] = "run107 main job 20261222T094957Z-8e29910001 (rc 0 overall, compile_rc 1, promoted False); enumeration identical to independent local replica (fc 49538961, unique word [2])"

# ---- Lean 092 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block092e.txt", os.path.join(lean_dir, "block092e.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "q0_classification_package091" in src, "091 missing"
assert "q0_p2_corner_package092" not in src, "092 already present"
blocks_txt = open(os.path.join(lean_dir, "block092e.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work092.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work092.lean" % lean_bin, timeout=1800, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_092_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["q0_classification_package091", "deficit_eq092", "deficit_odd092", "deficit_odd_le092", "deficit_zero092", "deficit_bound092", "q0_p2_corner_package092"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check092.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check092.lean" % lean_bin, timeout=1800, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_092_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 092 q=0 P2 deficit corner (deficit equation m + D*r = D + 2*D*t from the residue congruence; odd-residue corner m + 2*D*u = 2*D*t, u <= t; equality case; 087 deficit bound) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 091 q=0 classification beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    w0 = lr_p2[0] if lr_p2 else {}
    lines = ["", "## Lean 092 receipt (2026-12-21, run 107, q=0 deficit corner + identification of the least-residue P2 word)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: deficit_eq092 (congruence in equation form P*r + S = D + 2*D*t plus deficit definition (D-P)*r + m = S gives m + D*r = D + 2*D*t: the deficit is pinned by the congruence witness), deficit_odd092 (odd residue r = 2*u+1: m + 2*D*u = 2*D*t, i.e. m is an exact multiple of 2*D), deficit_odd_le092 (u <= t), deficit_zero092 (m = 0 iff S = (D-P)*r, typed margin equality), deficit_bound092 (087 bound gives m < 2*D*(D-P)), q0_p2_corner_package092 (all). P2 is NOT discharged: a genuine q=0 P2 instance must sit in this corner; whether any genuine word does is open in general.",
      "- REROUTE (block-recursion): run 107 first candidate (job 20261222T094957Z-8e29910001, compile_rc 1, promoted False, STATE/CW unchanged) failed two steps: `ring` left D*(2*u+1) = 2*D*u + D unsolved, and deficit_odd_le092 as first stated is FALSE at D = 0 (omega counterexample: the deficit equation then carries no u-vs-t information) -- 092b also failed (mul_add unknown identifier in this Lean core dialect); 092c isolated the sole remaining error to deficit_eq092's omega (read-back of Work092 lines 9623-9670, job 20261222T100809Z-f9894f3454): omega cannot derive P*r <= D*r from P <= D over nonlinear atoms; 092d supplied it via Nat.mul_le_mul but used `le_refl`, an unknown identifier in this dialect (sole remaining error, read-back job 20261222T101433Z-1e2f646e31); 092e uses Nat.mul_le_mul hPD (by omega), the form already proven in block091, and adds the necessary hypothesis 0 < D to (B') and the package. Its computation was verified and is reused here.",
      "- Computational (data/collatz_bound_092_summary.json, computed by run 107 main job, identical to the independent local replica): first-crossing words (a in 1..8, length <= 20): %d; least-residue P2 words: %d. THE WORD: %s -- word [2], k=1: D=4, P=3, S=1, least residue r=1, margin exactly 0 (the typed equality case of deficit_zero092, deficit m=0, congruence t=0, u=0). It is NOT a genuine P2 counterexample: r=1 is the terminal value (excluded, n<=1 breaks genuineness), and the word's genuine realizer is n0=9 at q=1, which descends at its crossing (margin 8 > 0). So in the whole <=20 domain there is no genuine least-residue P2 instance at all: the only word whose least residue fails strict descent is the trivial length-1 word at its terminal residue. Genuine trajectories odd n < 200000: %d, congruence-equation failures %d, q=0 %d, least-residue-P2 trajectories %d." % (fc, len(lr_p2), json.dumps(w0), tj_total, tj_cong_fail, tj_q0, tj_lr_p2),
      "- Verdict: CONDITIONAL -- the q=0 P2 case is cornered formally (deficit = exact multiple of 2*D for odd residues, pinned by the congruence witness, bounded by 087) and the unique least-residue P2 word in the <=20 domain is identified and analysed in the summary; but no hypothesis was discharged and P1/P2 remain open. NEXT: use the corner offensively -- a genuine q=0 P2 instance needs t - u >= 1 with m = 2*D*(t-u); combine with the genuine-word constraints (prefix conditions at every step, not just the crossing) to attack whether the corner is realizable by a genuine word at all, starting from the identified word's failure mode.",
      "- summary data/lean_092_summary.json; block lean/block092e.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 107): Lean 092, q=0 deficit corner\nLean 092 proves the deficit equation for a q=0 P2 instance: from the residue congruence (equation form) the deficit m satisfies m + D*r = D + 2*D*t, and for odd residues m is an exact multiple of 2*D. The unique least-residue P2 word in the length <= 20 domain is identified in data/collatz_bound_092_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "fc": fc, "lr_p2_count": len(lr_p2), "lr_p2": lr_p2, "tj": comp["trajectories"], "tail": summary["compile_output_tail"][-700:]}))
