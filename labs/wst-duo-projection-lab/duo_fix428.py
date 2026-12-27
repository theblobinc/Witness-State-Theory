#!/usr/bin/env python3
"""Step 423: fuel v3 for seg348 bMin.
Fixes vs v2 (step422 receipt): no conv_lhs (unknown tactic in core Lean),
no Nat.strong_induction_on (unknown constant), no Nat.div_lt_self for
(k+1)/2 (omega instead), no not_le.mp; pairwise fuel-stability by plain
induction on fuel; fuel-indexed bounds; corrected bMin_mono direction.
Install only if standalone rc 0. Combined recompile + axioms + receipts.
Also excerpts step422 errors_by_segment for non-348 segments."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 428}

def run_lean(path, timeout=900):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

try:
    r422 = json.loads((LAB / "results/step426_compile_receipt.json").read_text())
    R["step426_errors_by_segment"] = {k: v[:4] for k, v in r422.get("errors_by_segment", {}).items() if k != "348"}
except Exception as e:
    R["step426_read_error"] = str(e)

FUEL = r'''
def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_succ (f k : Nat) :
    bMinF (f + 1) k = if k <= 1 then 0 else bMinF f ((k + 1) / 2) + 1 := rfl

theorem bMinF_small : forall (f k : Nat), k <= 1 -> bMinF f k = 0 := by
  intro f k hk
  cases f with
  | zero => rfl
  | succ f' => rw [bMinF_succ, if_pos hk]

theorem bMinF_stable_pair : forall (f f' k : Nat),
    k <= f -> k <= f' -> bMinF f k = bMinF f' k := by
  intro f
  induction f with
  | zero =>
    intro f' k hk _
    have hk0 : k = 0 := by omega
    rw [hk0]
    cases f' with
    | zero => rfl
    | succ f'' =>
      rw [bMinF_small (f'' + 1) 0 (by omega : (0 : Nat) <= 1)]
      exact rfl
  | succ f ih =>
    intro f' k hkf hkf'
    cases f' with
    | zero =>
      have hk0 : k = 0 := by omega
      rw [hk0, bMinF_small (f + 1) 0 (by omega : (0 : Nat) <= 1)]
      exact rfl
    | succ f'' =>
      by_cases hk : k <= 1
      · rw [bMinF_succ, if_pos hk, bMinF_succ, if_pos hk]
      · have hmk : (k + 1) / 2 < k := by omega
        rw [bMinF_succ, if_neg hk, bMinF_succ, if_neg hk,
            ih f'' ((k + 1) / 2) (by omega) (by omega)]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := by omega
  have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
    have h := bMinF_succ (k - 1) k
    rw [Nat.sub_add_cancel (by omega : 1 <= k)] at h
    rw [h, if_neg (by omega : ¬ k <= 1)]
  have g : bMinF (k - 1) ((k + 1) / 2)
      = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
    bMinF_stable_pair (k - 1) ((k + 1) / 2) ((k + 1) / 2) (by omega) (Nat.le_refl _)
  show bMinF k k = bMinF ((k + 1) / 2) ((k + 1) / 2) + 1
  rw [e2, g]

theorem bMin_small : forall k : Nat, k <= 1 -> bMin k = 0 :=
  fun k hk => bMinF_small k k hk

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := by decide
theorem bMin_three : bMin 3 = 2 := by decide
theorem bMin_four : bMin 4 = 2 := by decide
theorem bMin_eight : bMin 8 = 3 := by decide

theorem bMinF_bounds : forall (f k : Nat), k <= f ->
    k <= 2 ^ (bMinF f k) ∧ (2 <= k -> 2 ^ (bMinF f k - 1) < k) := by
  intro f
  induction f with
  | zero =>
    intro k hk
    have hk0 : k = 0 := by omega
    rw [hk0]
    constructor
    · decide
    · intro h; omega
  | succ f ih =>
    intro k hkf
    by_cases hk : k <= 1
    · have e : bMinF (f + 1) k = 0 := bMinF_small (f + 1) k hk
      rw [e]
      constructor
      · have h1 : (2 : Nat) ^ 0 = 1 := rfl
        omega
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := by omega
      have e : bMinF (f + 1) k = bMinF f ((k + 1) / 2) + 1 := by
        rw [bMinF_succ, if_neg hk]
      have ihS := (ih ((k + 1) / 2) (by omega)).1
      have ihN := (ih ((k + 1) / 2) (by omega)).2
      have h2m : k <= 2 * ((k + 1) / 2) ∧ 2 * ((k + 1) / 2) <= k + 1 := by
        constructor <;> omega
      rw [e]
      constructor
      · rw [Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMinF f ((k + 1) / 2)) :=
          Nat.le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        have hsub : bMinF f ((k + 1) / 2) + 1 - 1 = bMinF f ((k + 1) / 2) := by omega
        rw [hsub]
        by_cases hm2 : 2 <= (k + 1) / 2
        · have hN := ihN hm2
          by_cases hb0 : bMinF f ((k + 1) / 2) = 0
          · rw [hb0]
            have h20 : (2 : Nat) ^ 0 = 1 := rfl
            rw [h20]; omega
          · have hpow : 2 ^ (bMinF f ((k + 1) / 2))
                = 2 * 2 ^ (bMinF f ((k + 1) / 2) - 1) := by
              rw [← Nat.pow_succ']
              congr 1
              omega
            omega
        · have hm_eq : (k + 1) / 2 = 1 := by omega
          have es : bMinF f ((k + 1) / 2) = 0 := by
            rw [hm_eq]; exact bMinF_small f 1 (Nat.le_refl 1)
          rw [es]
          have h20 : (2 : Nat) ^ 0 = 1 := rfl
          rw [h20]; omega

theorem bMin_bounds : forall k : Nat,
    k <= 2 ^ (bMin k) ∧ (2 <= k -> 2 ^ (bMin k - 1) < k) :=
  fun k => bMinF_bounds k k (Nat.le_refl k)

theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) :=
  fun k => (bMin_bounds k).1

theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k :=
  fun k hk => (bMin_bounds k).2 hk

theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · rw [bMin_small a ha]; exact Nat.zero_le _
  · have ha2 : 2 <= a := by omega
    by_cases h : bMin a <= bMin b
    · exact h
    · exfalso
      have hpow : 2 ^ (bMin b) <= 2 ^ (bMin a - 1) :=
        Nat.pow_le_pow_right (by omega) (by omega)
      have hN := bMin_necessary a ha2
      have hS := bMin_suffices b
      omega

theorem bMin_le_full : forall {t n : Nat}, t <= n -> bMin t <= bMin n :=
  fun h => bMin_mono h

theorem bMin_eight_pattern : bMin 8 = 3 ∧ 2 ^ (3 - 1) < 8 ∧ 8 <= 2 ^ 3 :=
  ⟨bMin_eight, by decide, by decide⟩
'''
probe = LAB / "lean/probe428.lean"
marks = [m.start() for m in re.finditer(r"\ntheorem ", FUEL)]
pieces, bounds_list = [], marks + [len(FUEL)]
for i in range(len(bounds_list)):
    pieces.append(FUEL[:bounds_list[i]])
R["piece_rcs"] = []
for i, piece in enumerate(pieces):
    probe.write_text("namespace DuoProj\n" + piece + "\nend DuoProj\n")
    prc, pout = run_lean(probe)
    R["piece_rcs"].append({"piece": i, "rc": prc, "tail": pout[-450:]})
    if prc != 0:
        (LAB / "results/step428_piece_fail.txt").write_text(pout)
        break
probe.write_text("namespace DuoProj\n" + FUEL + "\nend DuoProj\n")
rc, out = run_lean(probe)
R["fuel_v3"] = {"rc": rc, "tail": out[-1400:]}
(LAB / "results/step428_fuel.txt").write_text(out)

p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
body348 = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
header348 = t348[:t348.find("*/") + 2] if t348.lstrip().startswith("/*") else ""
if rc == 0:
    idx = body348.find("def bMin")
    if idx < 0: idx = body348.find("def log2ceil")
    p348.write_text(header348 + body348[:idx] + FUEL.strip() + "\n")
    R["step348_action"] = "fuel v3 bMin installed (standalone rc 0)"
    R["step348_sha_after"] = hashlib.sha256(p348.read_text().encode()).hexdigest()
else:
    R["step348_action"] = "fuel v3 failed standalone; segment 348 unchanged"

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
rc2, out2 = run_lean(cp)
(LAB / "results/step428_errors.txt").write_text(out2)
errs = [ln for ln in out2.splitlines() if "error" in ln]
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
          "theorems_extracted": len(theorems), "compile_rc": rc2,
          "error_count": len(errs), "errors_by_segment": by_seg,
          "compile_tail": out2[-600:]})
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
(LAB / "results/step428_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "compile_rc", "axiom_rc", "math_disk_mb", "error_count", "step348_action")}
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
summ["fuel_v3_rc"] = R["fuel_v3"]["rc"]
summ["fuel_v3_tail"] = R["fuel_v3"]["tail"][-700:]
summ["error_segments"] = sorted(by_seg.keys())
summ["n_pieces_ok"] = sum(1 for p in R["piece_rcs"] if p["rc"] == 0)
(LAB / "results/step428_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "fuel_v3_rc", "n_pieces_ok", "error_segments")}))
