#!/usr/bin/env python3
"""Step 416: core-only repair of segments 348/349 + queue recompile.
Probes Lean 4.35.0 core lemma names, tries candidate proof scripts for
the failing theorems standalone until one compiles, patches the segment
files in place (sha recorded), then recompiles the combined queue file
(step415 header-strip logic) and axiom-inspects. Receipt:
results/step416_compile_receipt.json + small summary json."""
import hashlib, json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 416}

def run_lean(path, timeout=1200):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

# ---- full step415 error list
try:
    r415 = json.loads((LAB / "results/step415_compile_receipt.json").read_text())
    R["step415_compile_errors_full"] = r415.get("compile_errors", [])
    R["step415_axiom_bad"] = r415.get("axiom_bad_lines", [])[:10]
except Exception as e:
    R["step415_read_error"] = str(e)

# ---- probe lemma names
names = ["Nat.pow_log2_le", "Nat.pow_log2_le_self", "Nat.log2_mono_right",
         "Nat.log2_le_log2", "Nat.lt_pow_succ_log2", "Nat.pow_le_pow_right",
         "Nat.log2_lt_pow_succ", "Nat.pow_succ_log2_le"]
probe = LAB / "lean/probe416.lean"
avail = {}
for nm in names:
    probe.write_text(f"#check @{nm}\n")
    rc, out = run_lean(probe, timeout=120)
    avail[nm] = (rc == 0)
R["lemma_available"] = avail

# ---- candidate proofs for segment 348 theorems
HEADER = """namespace DuoProj
def bMin (k : Nat) : Nat := if k <= 1 then 0 else Nat.log2 (k - 1) + 1
"""
SUF_A = """theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) := by
  intro k
  unfold bMin
  split
  · rename_i h
    rcases (by omega : k = 0 ∨ k = 1) with rfl | rfl <;> decide
  · rename_i h
    have hlt := Nat.lt_pow_succ_log2 (show 0 < k - 1 by omega)
    omega
"""
SUF_B = """theorem bMin_suffices : forall k : Nat, k <= 2 ^ (bMin k) := by
  intro k
  unfold bMin
  split
  · rename_i h
    rcases (by omega : k = 0 ∨ k = 1) with rfl | rfl <;> decide
  · rename_i h
    have hlt := Nat.lt_pow_succ_log2 (show 0 < k - 1 by omega)
    rw [Nat.succ_eq_add_one] at hlt
    omega
"""
NEC_A = """theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k := by
  intro k hk
  unfold bMin
  have h1 : ¬ k <= 1 := by omega
  rw [if_neg h1]
  have hle : 2 ^ Nat.log2 (k - 1) <= k - 1 := Nat.pow_log2_le (k - 1)
  have hpow : 2 ^ (Nat.log2 (k - 1) + 1 - 1) = 2 ^ Nat.log2 (k - 1) := by
    congr 1; omega
  rw [hpow]
  omega
"""
NEC_B = """theorem bMin_necessary : forall k : Nat, 2 <= k ->
    2 ^ (bMin k - 1) < k := by
  intro k hk
  unfold bMin
  have h1 : ¬ k <= 1 := by omega
  rw [if_neg h1]
  have hle : 2 ^ Nat.log2 (k - 1) <= k - 1 := Nat.pow_log2_le_self (k - 1) (by omega)
  have hpow : 2 ^ (Nat.log2 (k - 1) + 1 - 1) = 2 ^ Nat.log2 (k - 1) := by
    congr 1; omega
  rw [hpow]
  omega
"""
MONO_A = """theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · unfold bMin; rw [if_pos ha]; exact Nat.zero_le _
  · by_cases hb : b <= 1
    · omega
    · unfold bMin; rw [if_neg ha, if_neg hb]
      have hmono : Nat.log2 (a - 1) <= Nat.log2 (b - 1) :=
        Nat.log2_mono_right (by omega)
      omega
"""
MONO_B = """theorem bMin_mono : forall {a b : Nat}, a <= b -> bMin a <= bMin b := by
  intro a b hab
  by_cases ha : a <= 1
  · unfold bMin; rw [if_pos ha]; exact Nat.zero_le _
  · by_cases hb : b <= 1
    · omega
    · unfold bMin; rw [if_neg ha, if_neg hb]
      by_contra hcon
      push_neg at hcon
      have h1 : Nat.log2 (b - 1) + 1 <= Nat.log2 (a - 1) := by omega
      have h2 : 2 ^ (Nat.log2 (b - 1) + 1) <= 2 ^ Nat.log2 (a - 1) :=
        Nat.pow_le_pow_right (by norm_num) h1
      have h3 : b - 1 < 2 ^ (Nat.log2 (b - 1) + 1) := by
        have := Nat.lt_pow_succ_log2 (show 0 < b - 1 by omega)
        rwa [Nat.succ_eq_add_one] at this
      have h4 : 2 ^ Nat.log2 (a - 1) <= a - 1 := Nat.pow_log2_le (a - 1)
      omega
"""
def try_candidate(label, code):
    p = LAB / "lean/probe416.lean"
    p.write_text(HEADER + code + "\nend DuoProj\n")
    rc, out = run_lean(p, timeout=300)
    R.setdefault("candidate_results", {})[label] = {"rc": rc, "tail": out[-400:]}
    return rc == 0

suf = SUF_A if try_candidate("suffices_A", SUF_A) else (SUF_B if try_candidate("suffices_B", SUF_B) else None)
nec = NEC_A if try_candidate("necessary_A", NEC_A) else (NEC_B if try_candidate("necessary_B", NEC_B) else None)
mono = MONO_A if try_candidate("mono_A", MONO_A) else (MONO_B if try_candidate("mono_B", MONO_B) else None)
R["chosen"] = {"suffices": bool(suf), "necessary": bool(nec), "mono": bool(mono)}

# ---- patch segment 348 (replace the three theorem blocks)
p348 = sorted((LAB / "lean").glob("step348_*.lean"))[0]
t348 = p348.read_text()
R["step348_sha_before"] = hashlib.sha256(t348.encode()).hexdigest()
def replace_thm(txt, name, newcode):
    m = re.search(r"theorem " + name + r"\b", txt)
    if not m: return txt, False
    start = m.start()
    nxt = txt.find("\ntheorem ", start + 1)
    end = nxt if nxt >= 0 else len(txt)
    return txt[:start] + newcode.rstrip() + "\n\n" + txt[end+1:] if nxt >= 0 else txt[:start] + newcode, True
patched = []
if suf:
    t348, ok = replace_thm(t348, "bMin_suffices", suf); patched.append(("suffices", ok))
if nec:
    t348, ok = replace_thm(t348, "bMin_necessary", nec); patched.append(("necessary", ok))
if mono:
    t348, ok = replace_thm(t348, "bMin_mono", mono); patched.append(("mono", ok))
R["patched348"] = patched
if suf and nec and mono:
    p348.write_text(t348)
    R["step348_sha_after"] = hashlib.sha256(t348.encode()).hexdigest()
    # verify standalone: header-stripped segment alone in namespace
    body = t348[t348.find("*/") + 2:] if t348.lstrip().startswith("/*") else t348
    probe.write_text("namespace DuoProj\n" + body + "\nend DuoProj\n")
    rc, out = run_lean(probe, timeout=300)
    R["step348_standalone_rc"] = rc; R["step348_standalone_tail"] = out[-600:]

# ---- patch segment 349 min_le_left/right -> (by omega)
hits349 = sorted((LAB / "lean").glob("step349_*.lean"))
if hits349:
    p349 = hits349[0]; t349 = p349.read_text()
    R["step349_sha_before"] = hashlib.sha256(t349.encode()).hexdigest()
    n1 = t349.count("min_le_left"); n2 = t349.count("min_le_right")
    t349 = t349.replace("min_le_left", "(by omega)").replace("min_le_right", "(by omega)")
    if n1 + n2 > 0:
        p349.write_text(t349)
    R["step349_replacements"] = {"min_le_left": n1, "min_le_right": n2}
    R["step349_sha_after"] = hashlib.sha256(t349.encode()).hexdigest()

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
          "headers_stripped": stripped, "theorems_extracted": len(theorems),
          "theorems_body_stripped_count": len(re.findall(r"^theorem\s+\S+", re.sub(r"/\*.*?\*/", "", body, flags=re.S), flags=re.M)),
          "sorry_admit_wordboundary_body_stripped": bool(re.search(r"\b(sorry|admit)\b", re.sub(r"/\*.*?\*/", "", body, flags=re.S))),
          "compile_rc": rc,
          "compile_errors": [ln for ln in out.splitlines() if "error" in ln][:40],
          "compile_tail": out[-1200:]})
ax = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax)
R["axiom_rc"] = arc
R["axiom_bad_lines"] = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:20]
R["axiom_output_tail"] = aout[-1200:]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    R["math_disk_mb"] = int(du.stdout.split()[0])
except Exception as e:
    R["math_disk_error"] = str(e)
(LAB / "results/step416_compile_receipt.json").write_text(json.dumps(R, indent=1))
summ = {k: R.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted",
        "theorems_body_stripped_count", "sorry_admit_wordboundary_body_stripped",
        "compile_rc", "axiom_rc", "math_disk_mb", "chosen", "lemma_available",
        "step348_standalone_rc", "step349_replacements")}
summ["compile_errors"] = R.get("compile_errors", [])[:15]
summ["axiom_bad_count"] = len(R.get("axiom_bad_lines", []))
(LAB / "results/step416_summary.json").write_text(json.dumps(summ, indent=1))
print(json.dumps({k: summ[k] for k in ("segments_found", "compile_rc", "axiom_rc", "chosen")}))
