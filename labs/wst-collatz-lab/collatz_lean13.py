import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_013", "date": "2026-12-20"}
lean_dir = os.path.join(LAB, "lean")
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "prefix_dvd" not in src, "013 already present"
tail = "end CollatzLab"
assert src.rstrip().endswith(tail), "unexpected file ending"
body = src.rstrip()[: -len(tail)].rstrip() + "\n"
SECTION = r'''
/-- Lean 013: abstract witness prefixes as data. cumAOf and SsumOf
    replay the closed-form accumulators over an ARBITRARY witness
    sequence a : Nat -> Nat, not over a trajectory. A_0 = cumAOf a 0
    is the typed initial condition (the empty accumulation), not a
    bare zero. -/
def cumAOf (a : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 => cumAOf a k + a k

/-- Abstract S_k: SsumOf a (k+1) = 3 * SsumOf a k + 2^(cumAOf a k),
    the same recursion the trajectory Ssum satisfies. -/
def SsumOf (a : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | k + 1 => 3 * SsumOf a k + 2 ^ (cumAOf a k)

/-- cumAOf depends only on the values of the prefix. -/
theorem cumAOf_congr {a b : Nat -> Nat} (h : forall i, a i = b i) :
    forall k, cumAOf a k = cumAOf b k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf a k + a k = cumAOf b k + b k
    rw [ih, h k]

/-- SsumOf depends only on the values of the prefix. -/
theorem SsumOf_congr {a b : Nat -> Nat} (h : forall i, a i = b i) :
    forall k, SsumOf a k = SsumOf b k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show 3 * SsumOf a k + 2 ^ (cumAOf a k)
        = 3 * SsumOf b k + 2 ^ (cumAOf b k)
    rw [ih, cumAOf_congr h k]

/-- The trajectory accumulators are the abstract ones evaluated at
    the trajectory's own witness sequence. -/
theorem cumA_traj (n : Nat) :
    forall k, cumAOf (fun i => aOf (oddIt i n)) k = cumA k n := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf (fun i => aOf (oddIt i n)) k + aOf (oddIt k n)
        = cumA k n + aOf (oddIt k n)
    rw [ih]

theorem Ssum_traj (n : Nat) :
    forall k, SsumOf (fun i => aOf (oddIt i n)) k = Ssum k n := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show 3 * SsumOf (fun i => aOf (oddIt i n)) k
          + 2 ^ (cumAOf (fun i => aOf (oddIt i n)) k)
        = 3 * Ssum k n + 2 ^ (cumA k n)
    rw [ih, cumA_traj n k]

/-- Admissible prefixes (every witness >= 1, as for odd n) have
    A_k >= k: the contraction exponent grows at least linearly. -/
theorem cumAOf_ge {a : Nat -> Nat} (ha : forall i, 1 <= a i) :
    forall k, k <= cumAOf a k := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    show k + 1 <= cumAOf a k + a k
    have h1 := ha k
    omega

/-- Abstract realizability congruence: if the trajectory of n
    realizes the abstract prefix a through length k (its step
    witnesses agree with a), then n satisfies the closed-form
    congruence of that prefix: 2^(A_k) divides 3^k * n + S_k, with
    A_k and S_k computed from a alone. This is the (1)->(3) bridge
    at finite length: the prefix constrains its realizers to one
    residue class modulo 2^(A_k). -/
theorem prefix_dvd (a : Nat -> Nat) (n : Nat)
    (h : forall i, aOf (oddIt i n) = a i) (k : Nat) :
    2 ^ (cumAOf a k) ∣ 3 ^ k * n + SsumOf a k := by
  have hA : cumAOf a k = cumA k n := by
    have e := cumA_traj n k
    rw [<- e]
    exact (cumAOf_congr h k).symm
  have hS : SsumOf a k = Ssum k n := by
    have e := Ssum_traj n k
    rw [<- e]
    exact (SsumOf_congr h k).symm
  rw [hA, hS]
  exact closed_form_dvd k n

/-- Endpoint uniqueness: two realizers of the same abstract prefix
    with the same length-k endpoint are equal. The prefix plus the
    endpoint determine the originating integer. -/
theorem prefix_unique_endpoint (a : Nat -> Nat) (n n' : Nat)
    (h : forall i, aOf (oddIt i n) = a i)
    (h' : forall i, aOf (oddIt i n') = a i)
    (k : Nat) (hend : oddIt k n = oddIt k n') : n = n' := by
  have e1 := closed_form k n
  have e2 := closed_form k n'
  have hA1 : cumA k n = cumAOf a k := by
    rw [<- cumA_traj n k]; exact cumAOf_congr h k
  have hA2 : cumA k n' = cumAOf a k := by
    rw [<- cumA_traj n' k]; exact cumAOf_congr h' k
  have hS1 : Ssum k n = SsumOf a k := by
    rw [<- Ssum_traj n k]; exact SsumOf_congr h k
  have hS2 : Ssum k n' = SsumOf a k := by
    rw [<- Ssum_traj n' k]; exact SsumOf_congr h' k
  rw [hA1, hS1] at e1
  rw [hA2, hS2, <- hend] at e2
  omega

/-- The all-ones prefix: A_k = k exactly. -/
theorem cumAOf_ones : forall k, cumAOf (fun _ => 1) k = k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show cumAOf (fun _ => 1) k + 1 = k + 1
    rw [ih]

/-- The all-ones S_k in closed form: S_k + 2^k = 3^k, i.e.
    S_k = 3^k - 2^k (typed: stated as the sum identity, no bare
    truncated subtraction in the statement). -/
theorem SsumOf_ones : forall k,
    SsumOf (fun _ => 1) k + 2 ^ k = 3 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have hA : cumAOf (fun _ => 1) k = k := cumAOf_ones k
    show 3 * SsumOf (fun _ => 1) k + 2 ^ (cumAOf (fun _ => 1) k)
          + 2 ^ (k + 1) = 3 ^ (k + 1)
    rw [hA]
    have e2 : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by
      show 2 ^ k * 2 = 2 ^ k + 2 ^ k; omega
    have e3 : 3 ^ (k + 1) = 3 * 3 ^ k := by
      show 3 ^ k * 3 = 3 * 3 ^ k
      rw [Nat.mul_comm]
    rw [e2, e3]
    omega

/-- Finite all-ones realizers, divisibility form: any n realizing
    the all-ones prefix of length k satisfies 2^k | 3^k * (n + 1).
    This is the finite shadow of the 2-adic anchor: the condition
    tightens with k, and no fixed positive integer meets it for
    every k (allOnes_impossible, file 001). -/
theorem ones_prefix_dvd (n : Nat)
    (h : forall i, aOf (oddIt i n) = 1) (k : Nat) :
    2 ^ k ∣ 3 ^ k * (n + 1) := by
  have hdvd := prefix_dvd (fun _ => 1) n h k
  rw [cumAOf_ones k] at hdvd
  have hsum : SsumOf (fun _ => 1) k + 2 ^ k = 3 ^ k := SsumOf_ones k
  have e : 3 ^ k * (n + 1)
      = (3 ^ k * n + SsumOf (fun _ => 1) k) + 2 ^ k := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  rw [e]
  exact Nat.dvd_add hdvd (dvd_refl _)

'''
new_src = body + SECTION + "\nend CollatzLab\n"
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
    open(os.path.join(LAB, "data", "lean_013_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found"
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_013_summary.json"), "w").write(json.dumps(summary, indent=1))
tail_clean = summary["compile_output_tail"][-400:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 013 receipt (2026-12-20, run 12, Stage 4)\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s version: %s\n"
    "- compile output tail: %s\n"
    "- Abstract witness prefixes as data: cumAOf/SsumOf replay the\n"
    "  closed-form accumulators over an arbitrary a : Nat -> Nat.\n"
    "  Proved (core-only, no Mathlib, no sorry): cumAOf_congr and\n"
    "  SsumOf_congr (prefix determined by its values); cumA_traj and\n"
    "  Ssum_traj (trajectory accumulators are the abstract ones at\n"
    "  the trajectory witness sequence); cumAOf_ge (a_i >= 1 gives\n"
    "  A_k >= k); prefix_dvd (ABSTRACT REALIZABILITY CONGRUENCE:\n"
    "  a realizer of prefix a satisfies 2^(A_k) | 3^k*n + S_k with\n"
    "  A_k, S_k from a alone); prefix_unique_endpoint (prefix +\n"
    "  endpoint determine n); cumAOf_ones (A_k = k); SsumOf_ones\n"
    "  (S_k + 2^k = 3^k); ones_prefix_dvd (finite all-ones realizer\n"
    "  satisfies 2^k | 3^k*(n+1), the finite shadow of the 2-adic\n"
    "  anchor allOnes_impossible).\n"
    "- summary data/lean_013_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 013 %s. Open: existence half of\n"
    "  realizability (every abstract prefix with a_i >= 1 has a\n"
    "  realizer -- CRT/Hensel lift, needs a core-Lean inverse of\n"
    "  3^k modulo 2^(A_k)); Stage 3 uniform bound open in parallel.\n"
    "  Not a proof of Collatz.\n"
    % (h, len(new_src), summary.get("compile_rc"), summary["lean_version"][:120],
       tail_clean, du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-700:]}))
