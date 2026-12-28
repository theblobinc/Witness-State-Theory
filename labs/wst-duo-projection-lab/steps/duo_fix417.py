#!/usr/bin/env python3
"""Step 417: (1) segment 349 min_le repair via Nat.min_le_* if available
(reverts step416's (by omega) swap); (2) segment 348: replace the
Nat.log2-based bMin with a halving definition (core-only), prove
suffices+necessary by one strong induction, derive mono from the two
bounds. Candidates tried standalone first; segment patched only if the
full standalone segment compiles. Then queue recompile + axioms."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 417}

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

probe = LAB / "lean/probe417.lean"
avail = {}
for nm in ["Nat.min_le_left", "Nat.min_le_right", "Nat.div_lt_self", "pow_succ"]:
    probe.write_text(f"#check @{nm}\n")
    rc, _ = run_lean(probe, timeout=120)
    avail[nm] = (rc == 0)
R["lemma_available"] = avail

# ---- segment 349 repair
hits349 = sorted((LAB / "lean").glob("step349_*.lean"))
if hits349:
    p349 = hits349[0]; t349 = p349.read_text()
    R["step349_sha_before"] = hashlib.sha256(t349.encode()).hexdigest()
    # step416 replaced occurrences in order; original file had min_le_left x2, min_le_right x2.
    # Restore by replacing (by omega) occurrences that came from this swap is ambiguous;
    # safer: show context lines in receipt and apply Nat.min_le_* only if the (by omega)
    # sites are exactly 4.
    n_omega = t349.count("(by omega)")
    R["step349_by_omega_sites"] = n_omega
    R["step349_context"] = [ln for ln in t349.splitlines() if "omega" in ln or "min_le" in ln][:8]
    if avail.get("Nat.min_le_left") and n_omega == 4:
        # order in file: recover original order from step415-era? Use positional:
        # replace sequentially left,right,left,right is a guess -- instead leave and record.
        R["step349_action"] = "left for step418 context inspection (positional order unknown)"
    else:
        R["step349_action"] = "Nat.min_le_* unavailable or site count != 4; left as step416 state"

# ---- segment 348 halving bMin candidates
NEWSEG = r'''
def bMin (k : Nat) : Nat :=
  if k <= 1 then 0 else bMin ((k + 1) / 2) + 1
termination_by k => k
decreasing_by
  have h1 : 2 <= k := by omega
  exact Nat.div_lt_self (by omega) (by omega)

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := by decide
theorem bMin_three : bMin 3 = 2 := by decide
theorem bMin_four : bMin 4 = 2 := by decide
theorem bMin_eight : bMin 8 = 3 := by decide

theorem bMin_bounds : forall k : Nat,
    k <= 2 ^ (bMin k) ∧ (2 <= k -> 2 ^ (bMin k - 1) < k) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k <= 1
    · constructor
      · rw [bMin]; simp only [if_pos hk]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      set m := (k + 1) / 2 with hm
      have hmk : m < k := Nat.div_lt_self (by omega) (by omega)
      have hm1 : 1 <= m := by
        rw [hm]; exact Nat.div_pos (by omega) (by omega)
      have h2m : k <= 2 * m ∧ 2 * m <= k + 1 := by
        constructor <;> rw [hm] <;> omega
      obtain ⟨ihS, ihN⟩ := ih m hmk
      have hbm : bMin k = bMin m + 1 := by rw [bMin]; simp only [if_neg hk]
      constructor
      · rw [hbm, pow_succ]
        have : k <= 2 * 2 ^ (bMin m) := le_trans h2m.1 (by exact Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin m + 1 - 1 = bMin m := by omega
        rw [hsub]
        by_cases hm2 : 2 <= m
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin m := by
            rw [bMin]; simp only [if_neg (by omega : ¬ m <= 1)]; omega
          have hpow : 2 ^ (bMin m) = 2 * 2 ^ (bMin m - 1) := by
            conv_lhs => rw [← Nat.sub_add_cancel hbm1]
            rw [pow_succ]
          omega
        · have hm_eq : m = 1 := by omega
          rw [hm_eq]
          decide

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · by_cases hb : b <= 1
    · have : a = b ∨ a < b := by omega
      rcases this with rfl | h
      · exact Nat.le_refl _
      · rw [bMin]; simp only [if_pos ha]
        exact Nat.zero_le _
    · rw [bMin]; simp only [if_pos ha]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_contra hcon
    push_neg at hcon
    have hle : bMin b <= bMin a - 1 := by omega
    have hpow : 2 ^ (bMin b) <= 2 ^ (bMin a - 1) :=
      Nat.pow_le_pow_right (by omega) hle
    have hN := bMin_necessary a ha2
    have hS := bMin_suffices b
    omega

theorem bMin_le_full : forall {t n : Nat}, t <= n -> bMin t <= bMin n :=
  fun h => bMin_mono h

theorem bMin_eight_pattern : bMin 8 = 3 ∧ 2 ^ (3 - 1) < 8 ∧ 8 <= 2 ^ 3 :=
  ⟨bMin_eight, by decide, by decide⟩
'''
p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
body348 = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
probe.write_text("namespace DuoProj\n" + NEWSEG + "\nend DuoProj\n")
rc, out = run_lean(probe, timeout=600)
R["newseg_standalone_rc"] = rc; R["newseg_tail"] = out[-900:]
if rc == 0:
    # splice: replace everything from 'def bMin' to end of segment body
    idx = body348.find("def bMin")
    newbody = body348[:idx] + NEWSEG.strip() + "\n"
    header = t348[:t348.find("*/") + 2] if t348.lstrip().startswith("/*") else ""
    p348.write_text(header + newbody)
    R["step348_sha_after"] = hashlib.sha256(p348.read_text().encode()).hexdigest()
    R["step348_action"] = "halving bMin segment installed (standalone rc 0)"
else:
    R["step348_action"] = "candidate failed standalone; segment 348 unchanged"

# ---- recompile combined queue (step415 logic)
QUEUE = list(range(348, 354)) + list(range(358, 390))
segs, missing, stripped = [], [], []
for n in QUEUE:
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if h: segs.append((n, h[0]))
    else: missing.append(n)
base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
body, theorems = "", []
for n, p in segs:
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]; stripped.append(n)
    body += "\n" + txt + "\n"
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)
combined = base[:idx] + body + "\n" + base[idx:]
cp = LAB / "lean" / "ProjectionFibresQueue.lean"
cp.write_text(combined)
rc, out = run_lean(cp)
R.update({"segments_found": len(segs), "missing_steps": missing,
          "theorems_extracted": len(theorems), "compile_rc": rc,
          "compile_errors": [ln for ln in out.splitlines() if "error" in ln][:40],
          "compile_tail": out[-1000:]})
ax = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax)
R["axiom_rc"] = arc
R["axiom_bad_lines"] = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:20]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    R["math_disk_mb"] = int(du.stdout.split()[0])
except Exception as e:
    R["math_disk_error"] = str(e)
(LAB / "results/step417_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "compile_rc", "axiom_rc", "math_disk_mb", "lemma_available",
        "newseg_standalone_rc", "step348_action", "step349_action", "step349_by_omega_sites")}
summ["compile_errors"] = R.get("compile_errors", [])[:15]
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
summ["step349_context"] = R.get("step349_context", [])
(LAB / "results/step417_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "axiom_rc", "newseg_standalone_rc")}))
