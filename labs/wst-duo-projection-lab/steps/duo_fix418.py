#!/usr/bin/env python3
"""Step 418: (1) read step417 newseg_tail; (2) seg348 halving-bMin candidate
battery (pow-lemma + instance-proof variants), install first standalone-green;
(3) seg349: Nat.min_le_left/right per-theorem repair + le_total/min_eq core
names; standalone test base+348+349; (4) combined recompile with error->segment
line mapping; axiom inspection; receipts."""
import hashlib, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 418}

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

try:
    prev = json.loads((LAB / "results/step417_compile_receipt.json").read_text())
    R["step417_newseg_tail"] = prev.get("newseg_tail", "")[-900:]
except Exception as e:
    R["step417_receipt_error"] = str(e)

probe = LAB / "lean/probe418.lean"
avail = {}
for nm in ["Nat.min_le_left", "Nat.min_le_right", "Nat.le_total", "le_total",
           "Nat.min_eq_left", "Nat.min_eq_right", "min_eq_left", "min_eq_right",
           "Nat.pow_succ", "pow_succ", "pow_succ'", "Nat.pow_le_pow_right"]:
    probe.write_text(f"#check @{nm}\n")
    rc, _ = run_lean(probe, timeout=120)
    avail[nm] = (rc == 0)
R["lemma_available"] = avail

POW = "Nat.pow_succ" if avail.get("Nat.pow_succ") else ("pow_succ" if avail.get("pow_succ") else "pow_succ'")

def make_seg(inst):
    return r'''
def bMin (k : Nat) : Nat :=
  if k <= 1 then 0 else bMin ((k + 1) / 2) + 1
termination_by k => k
decreasing_by
  have h1 : 2 <= k := by omega
  exact Nat.div_lt_self (by omega) (by omega)

theorem bMin_zero : bMin 0 = 0 := rfl
theorem bMin_one : bMin 1 = 0 := rfl
theorem bMin_two : bMin 2 = 1 := INST
theorem bMin_three : bMin 3 = 2 := INST
theorem bMin_four : bMin 4 = 2 := INST
theorem bMin_eight : bMin 8 = 3 := INST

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
      · rw [hbm, POWLEM]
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
            rw [POWLEM]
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
'''.replace("INST", inst).replace("POWLEM", POW)

p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
body348 = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
header348 = t348[:t348.find("*/") + 2] if t348.lstrip().startswith("/*") else ""

chosen = None
R["candidate_results"] = []
for inst in ["by decide", "by native_decide", "by rfl"]:
    seg = make_seg(inst)
    probe.write_text("namespace DuoProj\n" + seg + "\nend DuoProj\n")
    rc, out = run_lean(probe, timeout=600)
    R["candidate_results"].append({"inst": inst, "rc": rc, "tail": out[-500:]})
    if rc == 0:
        chosen = seg; R["candidate_chosen"] = inst; break
if chosen:
    idx = body348.find("def bMin")
    p348.write_text(header348 + body348[:idx] + chosen.strip() + "\n")
    R["step348_action"] = "halving bMin installed (standalone rc 0)"
    R["step348_sha_after"] = hashlib.sha256(p348.read_text().encode()).hexdigest()
else:
    R["step348_action"] = "all halving candidates failed standalone; segment 348 unchanged"

# ---- segment 349 repair (per-theorem, from current prod4 text)
hits349 = sorted((LAB / "lean").glob("step349_*.lean"))
R349 = {}
if hits349:
    p349 = hits349[0]; t = p349.read_text()
    R349["sha_before"] = hashlib.sha256(t.encode()).hexdigest()
    def fix_block(txt, thm, repl_pairs):
        i = txt.find("theorem " + thm)
        if i < 0: return txt
        j = txt.find("\ntheorem ", i + 1)
        blk = txt[i:] if j < 0 else txt[i:j]
        for a, b in repl_pairs:
            blk = blk.replace(a, b)
        return txt[:i] + blk + ("" if j < 0 else txt[j:])
    ML = "Nat.min_le_left" if avail.get("Nat.min_le_left") else "min_le_left"
    MR = "Nat.min_le_right" if avail.get("Nat.min_le_right") else "min_le_right"
    for pat in ["bMin_mono ((by omega) a b)", "bMin_mono (min_le_left a b)", f"bMin_mono ({ML} a b)"]:
        pass
    t = fix_block(t, "bMin_opt_le_left", [("bMin_mono ((by omega) a b)", f"bMin_mono ({ML} a b)"),
                                         ("bMin_mono (min_le_left a b)", f"bMin_mono ({ML} a b)")])
    t = fix_block(t, "bMin_opt_le_right", [("bMin_mono ((by omega) a b)", f"bMin_mono ({MR} a b)"),
                                           ("bMin_mono (min_le_right a b)", f"bMin_mono ({MR} a b)")])
    LT = "Nat.le_total" if avail.get("Nat.le_total") else "le_total"
    t = t.replace("rcases le_total a b", f"rcases {LT} a b")
    if not avail.get("min_eq_left") and avail.get("Nat.min_eq_left"):
        t = t.replace("rw [min_eq_left h]", "rw [Nat.min_eq_left h]")
    if not avail.get("min_eq_right") and avail.get("Nat.min_eq_right"):
        t = t.replace("rw [min_eq_right h]", "rw [Nat.min_eq_right h]")
    p349.write_text(t)
    R349["sha_after"] = hashlib.sha256(t.encode()).hexdigest()
    R349["remaining_by_omega_sites"] = t.count("(by omega)")
R["step349"] = R349

# ---- combined recompile with line->segment mapping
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
errs = [ln for ln in out.splitlines() if "error" in ln]
def seg_of(line):
    m = re.search(r":(\d+):\d+:", line)
    if not m: return None
    ln = int(m.group(1))
    for a, b, n in seg_ranges:
        if a <= ln <= b: return n
    return "base"
R.update({"segments_found": len(segs), "missing_steps": missing,
          "theorems_extracted": len(theorems), "compile_rc": rc,
          "compile_errors": errs[:40],
          "error_segments": sorted({str(seg_of(e)) for e in errs}),
          "compile_tail": out[-800:]})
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
(LAB / "results/step418_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "compile_rc", "axiom_rc", "math_disk_mb", "lemma_available",
        "candidate_chosen", "step348_action")}
summ["compile_errors"] = R.get("compile_errors", [])[:15]
summ["error_segments"] = R.get("error_segments", [])
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
summ["step349"] = R349
summ["candidate_rcs"] = [(c["inst"], c["rc"]) for c in R.get("candidate_results", [])]
(LAB / "results/step418_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "axiom_rc", "candidate_rcs", "error_segments")}))
