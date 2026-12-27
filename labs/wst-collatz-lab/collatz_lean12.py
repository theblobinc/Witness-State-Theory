import json, hashlib, os, subprocess, glob, shutil

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")

SECTION = r'''
/-- ===== Lean 012 additions: realizability congruence (Nat form)
    and L2 over Int. ===== -/

/-- Realizability congruence, Nat form: the closed form forces exact
    divisibility -- 2^(A_k) divides 3^k * n + S_k, with quotient the
    realized next state oddIt k n. This is the congruence every
    realizer of the length-k witness prefix of n must satisfy. -/
theorem closed_form_dvd (k n : Nat) :
    2 ^ (cumA k n) ∣ 3 ^ k * n + Ssum k n :=
  ⟨oddIt k n, (closed_form k n).symm⟩

example : 2 ^ (cumA 5 7) ∣ 3 ^ 5 * 7 + Ssum 5 7 := closed_form_dvd 5 7

/-- The closed form over Int, where subtraction is honest. -/
theorem closed_form_int (k n : Nat) :
    (2 : Int) ^ (cumA k n) * (oddIt k n : Int)
      = (3 : Int) ^ k * (n : Int) + (Ssum k n : Int) := by
  have h := closed_form k n
  have hc : ((2 ^ (cumA k n) * oddIt k n : Nat) : Int)
      = ((3 ^ k * n + Ssum k n : Nat) : Int) := by rw [h]
  simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_add, Nat.cast_ofNat] at hc
  exact hc

/-- L2 over Int, generic form: if X * m = Y * n + S with Y < X and
    S < (X - Y) * n, then m < n. No Nat truncated subtraction. -/
theorem descent_int_aux {X Y S n m : Int} (hX : 0 < X) (hXY : Y < X)
    (heq : X * m = Y * n + S) (hS : S < (X - Y) * n) : m < n := by
  have key : (X - Y) * n = X * n - Y * n := sub_mul X Y n
  have hlt : X * m < X * n := by omega
  by_contra hcon
  have hle : n ≤ m := le_of_not_gt hcon
  have hmono : X * n ≤ X * m :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hX)
  omega

/-- L2 over Int for the Collatz closed form: above threshold
    (3^k < 2^(A_k)) with the L2 bound on S_k, step k descends. -/
theorem descent_of_int (k n : Nat)
    (hX : 0 < (2 : Int) ^ (cumA k n))
    (hXY : (3 : Int) ^ k < (2 : Int) ^ (cumA k n))
    (hS : (Ssum k n : Int)
      < ((2 : Int) ^ (cumA k n) - (3 : Int) ^ k) * (n : Int)) :
    (oddIt k n : Int) < (n : Int) :=
  descent_int_aux hX hXY (closed_form_int k n) hS

'''

def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)

summary = {"stage": "lean_012", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
os.makedirs(lean_dir, exist_ok=True)
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
body = src.rstrip()
marker = "end CollatzLab"
assert body.endswith(marker), "namespace end not found at file tail"
new_src = body[: -len(marker)] + SECTION + "\n" + marker + "\n"
open(dst, "w").write(new_src)
open(SRC, "w").write(new_src)
h = hashlib.sha256(new_src.encode()).hexdigest()[:16]
summary["lean_file_sha256_16"] = h
summary["lean_file_bytes"] = len(new_src)

elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
if lean_bin:
    rc, out = sh("%s CollatzWitness.lean" % lean_bin, timeout=900, cwd=lean_dir)
    summary["compile_rc"] = rc
    summary["compile_output_tail"] = out[-1800:]
    open(os.path.join(LAB, "data", "lean_012_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found"
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_012_summary.json"), "w").write(json.dumps(summary, indent=1))
tail_clean = summary["compile_output_tail"][-400:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 012 receipt (2026-12-20, run 11, Stage 4)\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s version: %s\n"
    "- compile output tail: %s\n"
    "- extends lean_011 (base sha %s, all contents retained). New in 012\n"
    "  (core-only, no sorry): closed_form_dvd (realizability congruence,\n"
    "  Nat form: 2^(A_k) divides 3^k*n + S_k with quotient oddIt k n);\n"
    "  closed_form_int (closed form over Int); descent_int_aux (generic\n"
    "  L2 over Int: X*m = Y*n + S, Y < X, S < (X-Y)*n gives m < n);\n"
    "  descent_of_int (L2 over Int for the Collatz closed form).\n"
    "- summary data/lean_012_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 012 %s. Open: abstract-prefix\n"
    "  realizability (prefix as data, residue class mod 2^(A_k) with\n"
    "  3^k inverse); Stage 3 uniform bound open in parallel.\n"
    "  Not a proof of Collatz.\n"
    % (h, len(new_src), summary.get("compile_rc"), summary["lean_version"][:120],
       tail_clean, summary["base_sha256_16"], du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-600:]}))
