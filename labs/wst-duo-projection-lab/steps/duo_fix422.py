#!/usr/bin/env python3
"""Step 421: (1) termination_by syntax probes for WF bMin; (2) fuel v2:
bMinF_add stability via strong induction, core-only tactics (no set/obtain/
push_neg), bounds spelled with ((k+1)/2); install if standalone rc 0;
(3) seg350 context dump; (4) combined recompile + axioms; receipts."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 422}

def run_lean(path, timeout=900):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

probe = LAB / "lean/probe422.lean"

# --- termination syntax probes
term_variants = {
  "term_plain": "termination_by k",
  "term_arrow": "termination_by k => k",
  "term_measure": "termination_by k => k",
}
for name, tline in term_variants.items():
    src = ("namespace DuoProj\n"
           "def bMinW (k : Nat) : Nat :=\n"
           "  if k <= 1 then 0 else bMinW ((k + 1) / 2) + 1\n"
           f"{tline}\n"
           "decreasing_by\n"
           "  have h1 : 2 <= k := by omega\n"
           "  exact Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)\n"
           "theorem w2 : bMinW 2 = 1 := by decide\n"
           "end DuoProj\n")
    probe.write_text(src)
    rc, out = run_lean(probe, timeout=300)
    R.setdefault("term_variants", {})[name] = {"rc": rc, "tail": out[-300:]}

# --- fuel v2 candidate
FUEL = r'''
def bMinF : Nat -> Nat -> Nat
  | 0, _ => 0
  | fuel + 1, k => if k <= 1 then 0 else bMinF fuel ((k + 1) / 2) + 1

def bMin (k : Nat) : Nat := bMinF k k

theorem bMinF_add : forall k : Nat, forall d : Nat,
    bMinF (k + d) k = bMinF k k := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro d
    by_cases hk : k <= 1
    · cases k with
      | zero => rfl
      | succ k' =>
        cases k' with
        | zero => rfl
        | succ k'' => omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
      have e1 : bMinF (k + d) k = bMinF (k + d - 1) ((k + 1) / 2) + 1 := by
        have hkd : k + d = (k + d - 1) + 1 := by omega
        conv_lhs => rw [hkd]
        show (if k <= 1 then 0 else bMinF (k + d - 1) ((k + 1) / 2) + 1) = _
        rw [if_neg hk]
      have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
        have hkk : k = (k - 1) + 1 := by omega
        conv_lhs => rw [hkk]
        show (if k <= 1 then 0 else bMinF (k - 1) ((k + 1) / 2) + 1) = _
        rw [if_neg hk]
      have g1 : bMinF (k + d - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
        ih ((k + 1) / 2) hmk (k + d - 1 - (k + 1) / 2)
      have g1' : bMinF ((k + 1) / 2 + (k + d - 1 - (k + 1) / 2)) ((k + 1) / 2)
          = bMinF (k + d - 1) ((k + 1) / 2) := by
        have hrw : (k + 1) / 2 + (k + d - 1 - (k + 1) / 2) = k + d - 1 := by omega
        rw [hrw]
      have g2 : bMinF (k - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) :=
        ih ((k + 1) / 2) hmk (k - 1 - (k + 1) / 2)
      have g2' : bMinF ((k + 1) / 2 + (k - 1 - (k + 1) / 2)) ((k + 1) / 2)
          = bMinF (k - 1) ((k + 1) / 2) := by
        have hrw : (k + 1) / 2 + (k - 1 - (k + 1) / 2) = k - 1 := by omega
        rw [hrw]
      rw [e1, e2, g1'.symm ▸ g1, g2'.symm ▸ g2]

theorem bMin_eq : forall k : Nat, 2 <= k ->
    bMin k = bMin ((k + 1) / 2) + 1 := by
  intro k hk
  have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
  have e2 : bMinF k k = bMinF (k - 1) ((k + 1) / 2) + 1 := by
    have hkk : k = (k - 1) + 1 := by omega
    conv_lhs => rw [hkk]
    show (if k <= 1 then 0 else bMinF (k - 1) ((k + 1) / 2) + 1) = _
    rw [if_neg (by omega : ¬ k <= 1)]
  have g : bMinF (k - 1) ((k + 1) / 2) = bMinF ((k + 1) / 2) ((k + 1) / 2) := by
    have h := bMinF_add ((k + 1) / 2) (k - 1 - (k + 1) / 2)
    have hrw : (k + 1) / 2 + (k - 1 - (k + 1) / 2) = k - 1 := by omega
    rw [hrw] at h
    exact h
  show bMinF k k = bMinF ((k + 1) / 2) ((k + 1) / 2) + 1
  rw [e2, g]

theorem bMin_small : forall k : Nat, k <= 1 -> bMin k = 0 := by
  intro k hk
  cases k with
  | zero => rfl
  | succ k' =>
    cases k' with
    | zero => rfl
    | succ k'' => omega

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
      · rw [bMin_small k hk]; exact Nat.le_trans (by omega) (Nat.one_le_two_pow)
      · intro h; omega
    · have hk2 : 2 <= k := by omega
      have hmk : (k + 1) / 2 < k := Nat.div_lt_self (show 0 < k by omega) (show 1 < 2 by omega)
      have h2m : k <= 2 * ((k + 1) / 2) ∧ 2 * ((k + 1) / 2) <= k + 1 := by
        constructor <;> omega
      have ihS : (k + 1) / 2 <= 2 ^ (bMin ((k + 1) / 2)) := (ih ((k + 1) / 2) hmk).1
      have ihN : 2 <= (k + 1) / 2 -> 2 ^ (bMin ((k + 1) / 2) - 1) < (k + 1) / 2 :=
        (ih ((k + 1) / 2) hmk).2
      have hbm : bMin k = bMin ((k + 1) / 2) + 1 := bMin_eq k hk2
      constructor
      · rw [hbm, Nat.pow_succ]
        have hle : k <= 2 * 2 ^ (bMin ((k + 1) / 2)) :=
          le_trans h2m.1 (Nat.mul_le_mul_left 2 ihS)
        omega
      · intro _
        rw [hbm]
        have hsub : bMin ((k + 1) / 2) + 1 - 1 = bMin ((k + 1) / 2) := by omega
        rw [hsub]
        by_cases hm2 : 2 <= (k + 1) / 2
        · have hN := ihN hm2
          have hbm1 : 1 <= bMin ((k + 1) / 2) := by
            have e := bMin_eq ((k + 1) / 2) hm2
            omega
          have hpow : 2 ^ (bMin ((k + 1) / 2)) = 2 * 2 ^ (bMin ((k + 1) / 2) - 1) := by
            rw [← Nat.pow_succ']
            congr 1
            omega
          omega
        · have hm_eq : (k + 1) / 2 = 1 := by omega
          rw [hm_eq]; decide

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
    by_cases hle0 : bMin b <= bMin a
    · exact hle0
    · exfalso
      have hlt : bMin b < bMin a := not_le.mp hle0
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
# piecewise: compile cumulative prefixes at each theorem boundary
marks = [m.start() for m in re.finditer(r"\ntheorem ", FUEL)]
pieces = []
bounds_list = marks + [len(FUEL)]
for i in range(len(bounds_list)):
    pieces.append(FUEL[:bounds_list[i]])
R["piece_rcs"] = []
for i, piece in enumerate(pieces):
    probe.write_text("namespace DuoProj\n" + piece + "\nend DuoProj\n")
    prc, pout = run_lean(probe)
    R["piece_rcs"].append({"piece": i, "rc": prc, "tail": pout[-500:]})
    if prc != 0:
        (LAB / "results/step422_piece_fail.txt").write_text(pout)
        break
probe.write_text("namespace DuoProj\n" + FUEL + "\nend DuoProj\n")
rc, out = run_lean(probe)
R["fuel_v3"] = {"rc": rc, "tail": out[-1400:]}
(LAB / "results/step422_fuel.txt").write_text(out)

p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
body348 = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
header348 = t348[:t348.find("*/") + 2] if t348.lstrip().startswith("/*") else ""
if rc == 0:
    idx = body348.find("def bMin")
    if idx < 0: idx = body348.find("def log2ceil")
    p348.write_text(header348 + body348[:idx] + FUEL.strip() + "\n")
    R["step348_action"] = "fuel v2 bMin installed (standalone rc 0)"
    R["step348_sha_after"] = hashlib.sha256(p348.read_text().encode()).hexdigest()
else:
    R["step348_action"] = "fuel v2 failed standalone; segment 348 unchanged"

# seg350 context
hits350 = sorted((LAB / "lean").glob("step350_*.lean"))
if hits350:
    lines = hits350[0].read_text().splitlines()
    R["seg350_ctx"] = [f"{i+1}: {lines[i]}" for i in range(50, min(85, len(lines)))]

# seg350: h.2.2.1 -> h.2.2 (third conjunct is the equality itself)
if hits350:
    p350 = hits350[0]; t350 = p350.read_text()
    b350 = hashlib.sha256(t350.encode()).hexdigest()
    t350n = t350.replace("exact absurd h.2.2.1 (by decide)", "exact absurd h.2.2 (by decide)")
    if t350n != t350:
        p350.write_text(t350n)
    R["step350_patch"] = {"sha_before": b350, "sha_after": hashlib.sha256(t350n.encode()).hexdigest(), "changed": t350n != t350}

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
(LAB / "results/step422_errors.txt").write_text(out2)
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
(LAB / "results/step422_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "compile_rc", "axiom_rc", "math_disk_mb", "error_count", "step348_action", "seg350_ctx")}
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
summ["term_rcs"] = {k: v["rc"] for k, v in R.get("term_variants", {}).items()}
summ["fuel_v2_rc"] = R["fuel_v3"]["rc"]
summ["fuel_v2_tail"] = R["fuel_v3"]["tail"][-700:]
summ["error_segments"] = sorted(by_seg.keys())
(LAB / "results/step422_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "fuel_v2_rc", "term_rcs", "error_segments")}))
