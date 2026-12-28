#!/usr/bin/env python3
"""Step 419: (1) seg348 battery v2 -- unfolding-equation variants in isolation,
bounds-alone isolation, fuel-based structural-recursion candidate (full);
(2) seg358 List.Sorted -> List.Pairwise; (3) seg350 projection-chain context
recorded + named-component attempt if pattern matches; (4) combined recompile
with FULL error list saved to results/step419_errors.txt; axiom inspection."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 419}

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

probe = LAB / "lean/probe419.lean"

DEFN = r'''
def bMin (k : Nat) : Nat :=
  if k <= 1 then 0 else bMin ((k + 1) / 2) + 1
termination_by k => k
decreasing_by
  have h1 : 2 <= k := by omega
  exact Nat.div_lt_self (by omega) (by omega)
'''

# --- battery A: unfolding equation variants, each isolated
variants = {
  "unfold": "by intro k hk; unfold bMin; simp only [if_neg (by omega : ¬ k <= 1)]",
  "eq_def": "by intro k hk; rw [bMin.eq_def]; simp only [if_neg (by omega : ¬ k <= 1)]",
  "simp_bMin": "by intro k hk; simp only [bMin, if_neg (by omega : ¬ k <= 1)]",
  "rw_show": "by intro k hk; rw [bMin]; simp only [if_neg (by omega : ¬ k <= 1)]",
}
R["unfold_variants"] = {}
for name, tac in variants.items():
    probe.write_text("namespace DuoProj\n" + DEFN +
        f"\ntheorem eq_test : forall k : Nat, 2 <= k -> bMin k = bMin ((k+1)/2) + 1 := {tac}\nend DuoProj\n")
    rc, out = run_lean(probe, timeout=300)
    R["unfold_variants"][name] = {"rc": rc, "tail": out[-350:]}

# --- battery B: bounds theorem alone (isolate the line-27 unknown tactic)
BOUNDS_HEAD = r'''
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
      · rw [hbm, Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMin m) := le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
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
            rw [Nat.pow_succ]
          omega
        · have hm_eq : m = 1 := by omega
          rw [hm_eq]
          decide
'''
probe.write_text("namespace DuoProj\n" + DEFN + BOUNDS_HEAD + "\nend DuoProj\n")
rc, out = run_lean(probe, timeout=600)
R["bounds_alone"] = {"rc": rc, "full": out[-1500:]}
(LAB / "results/step419_bounds_alone.txt").write_text(out)

# --- battery C: fuel-based structural candidate (instances + eq lemma)
FUEL = r'''
def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_succ : forall (f k : Nat),
    bMinF (f + 1) k = if k <= 1 then 0 else bMinF f ((k + 1) / 2) + 1 := fun _ _ => rfl

theorem bMinF_stable : forall (f1 f2 k : Nat), k <= f1 -> f1 <= f2 ->
    bMinF f1 k = bMinF f2 k := by
  intro f1
  induction f1 with
  | zero => intro f2 k hk _; simp at hk; subst hk; rfl
  | succ f ih =>
    intro f2 k hk hle
    obtain ⟨f2', rfl⟩ : exists g, f2 = (f + g) + 1 := ⟨f2 - f - 1, by omega⟩
    by_cases hkk : k <= 1
    · simp only [bMinF, if_pos hkk]
    · have hmk : (k + 1) / 2 < k := Nat.div_lt_self (by omega) (by omega)
      have h1 : bMinF (f + 1) k = bMinF f ((k + 1) / 2) + 1 := by
        simp only [bMinF, if_neg hkk]
      have h2 : bMinF (f + g + 1) k = bMinF (f + g) ((k + 1) / 2) + 1 := by
        simp only [bMinF, if_neg hkk]
      rw [h1, h2, ih (f + g) ((k + 1) / 2) (by omega) (by omega)]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := Nat.div_lt_self (by omega) (by omega)
  unfold bMin
  rw [show k = (k - 1) + 1 by omega, bMinF_succ]
  simp only [if_neg (by omega : ¬ k <= 1)]
  congr 1
  exact bMinF_stable (k - 1) ((k + 1) / 2) ((k + 1) / 2) (by omega) (by omega)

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
      · have hz : bMin k = 0 := by
          unfold bMin
          cases k with
          | zero => rfl
          | succ k' => cases k' with
            | zero => rfl
            | succ k'' => omega
        rw [hz]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      set m := (k + 1) / 2 with hm
      have hmk : m < k := Nat.div_lt_self (by omega) (by omega)
      have h2m : k <= 2 * m ∧ 2 * m <= k + 1 := by
        constructor <;> rw [hm] <;> omega
      obtain ⟨ihS, ihN⟩ := ih m hmk
      have hbm : bMin k = bMin m + 1 := bMin_eq k hk2
      constructor
      · rw [hbm, Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMin m) := le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin m + 1 - 1 = bMin m := by omega
        rw [hsub]
        by_cases hm2 : 2 <= m
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin m := by
            have e := bMin_eq m hm2
            omega
          have hpow : 2 ^ (bMin m) = 2 * 2 ^ (bMin m - 1) := by
            conv_lhs => rw [← Nat.sub_add_cancel hbm1]
            rw [Nat.pow_succ]
          omega
        · have hm_eq : m = 1 := by omega
          rw [hm_eq]; decide

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · have hz : bMin a = 0 := by
      unfold bMin
      cases a with
      | zero => rfl
      | succ a' => cases a' with
        | zero => rfl
        | succ a'' => omega
    rw [hz]; exact Nat.zero_le _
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
probe.write_text("namespace DuoProj\n" + FUEL + "\nend DuoProj\n")
rc, out = run_lean(probe, timeout=900)
R["fuel_candidate"] = {"rc": rc, "tail": out[-1200:]}
(LAB / "results/step419_fuel.txt").write_text(out)

p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
body348 = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
header348 = t348[:t348.find("*/") + 2] if t348.lstrip().startswith("/*") else ""
if rc == 0:
    idx = body348.find("def bMin")
    if idx < 0: idx = body348.find("def log2ceil")
    p348.write_text(header348 + body348[:idx] + FUEL.strip() + "\n")
    R["step348_action"] = "fuel-based bMin installed (standalone rc 0)"
    R["step348_sha_after"] = hashlib.sha256(p348.read_text().encode()).hexdigest()
else:
    R["step348_action"] = "fuel candidate failed standalone; segment 348 unchanged"

# --- seg358 Sorted -> Pairwise
hits358 = sorted((LAB / "lean").glob("step358_*.lean"))
if hits358:
    p = hits358[0]; t = p.read_text()
    before = hashlib.sha256(t.encode()).hexdigest()
    t2 = t.replace("List.Sorted (· < ·)", "List.Pairwise (· < ·)").replace("List.Sorted (.<.)", "List.Pairwise (· < ·)")
    p.write_text(t2)
    R["step358"] = {"sha_before": before, "sha_after": hashlib.sha256(t2.encode()).hexdigest(),
                    "changed": t2 != t, "sorted_left": t2.count("List.Sorted")}

# --- seg350 context record
hits350 = sorted((LAB / "lean").glob("step350_*.lean"))
if hits350:
    lines = hits350[0].read_text().splitlines()
    ctx = []
    for i, ln in enumerate(lines):
        if re.search(r"\.2\.2\.|\.1\.2\.|\.2\.1\.", ln):
            ctx.append({"line": i + 1, "text": ln.strip()[:200],
                        "prev": lines[i-1].strip()[:160] if i else ""})
    R["step350_projection_sites"] = ctx[:12]

# --- combined recompile, FULL errors saved
QUEUE = list(range(348, 354)) + list(range(358, 390))
segs, missing = [], []
for n in QUEUE:
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if h: segs.append((n, h[0]))
    else: missing.append(n)
base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
body, theorems, seg_ranges = "", [], []
for n, p in segs:
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    start_line = base[:idx].count("\n") + body.count("\n") + 2
    body += "\n" + txt + "\n"
    seg_ranges.append((start_line, start_line + txt.count("\n"), n))
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)
combined = base[:idx] + body + "\n" + base[idx:]
cp = LAB / "lean" / "ProjectionFibresQueue.lean"
cp.write_text(combined)
rc, out = run_lean(cp)
(LAB / "results/step419_errors.txt").write_text(out)
errs = [ln for ln in out.splitlines() if "error" in ln]
def seg_of(line):
    m = re.search(r":(\d+):\d+:", line)
    if not m: return None
    ln = int(m.group(1))
    for a, b, n in seg_ranges:
        if a <= ln <= b: return n
    return "base"
by_seg = {}
for e in errs:
    by_seg.setdefault(str(seg_of(e)), []).append(e[:180])
R.update({"segments_found": len(segs), "missing_steps": missing,
          "theorems_extracted": len(theorems), "compile_rc": rc,
          "error_count": len(errs), "errors_by_segment": by_seg,
          "compile_tail": out[-600:]})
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
(LAB / "results/step419_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "compile_rc", "axiom_rc", "math_disk_mb", "error_count", "step348_action",
        "step358", "step350_projection_sites")}
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
summ["unfold_rcs"] = {k: v["rc"] for k, v in R["unfold_variants"].items()}
summ["bounds_alone_rc"] = R["bounds_alone"]["rc"]
summ["fuel_rc"] = R["fuel_candidate"]["rc"]
summ["error_segments"] = sorted(by_seg.keys())
(LAB / "results/step419_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "fuel_rc", "bounds_alone_rc", "error_segments")}))
