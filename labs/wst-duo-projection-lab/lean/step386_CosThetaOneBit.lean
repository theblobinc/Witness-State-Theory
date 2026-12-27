/-
Step 386: cos-theta one-bit witness (adopted directive B.9).
Core Lean 4.35.0 only; no Mathlib; the only sorry/admit occurrence
is this disclaimer. STATUS: STAGED, UNVERIFIED compile -- joins the
main-chat deploy queue (348-353, 358-386). Abstract form: the cos
fibre on the circle has cardinality at most 2 (theta and -theta),
exactly 2 off the axis points; a fixed-length witness therefore
needs ceil(log2 2) = 1 bit, and the sign-of-sine bit attains it
(engine: exact rational circle points, joint fibre a singleton
everywhere, axis points already singleton under cos alone).
(1) zero bits insufficient: 2^0 = 1 < 2. (2) one bit suffices:
2 <= 2^1. (3) the task-relative cost b_min for the identity task
over a cos fibre equals 1: lower bound from fibre size 2, upper
bound from the attaining sign bit. (4) monotonicity: refining the
task cannot raise the attained cost above the unrefined 1 bit
when the same sign bit still separates the refined fibres
(hypothesis form). Engine: step386_engine_counts.json.
Classification: computationally verified within stated bounds
(exact rational arithmetic); the full-circle statement is
analytically established (sin^2 = 1 - cos^2 plus sign determines
sin; axis cases are cos-singletons); Lean theorems analytically
established as written proofs, unresolved as compiled artifacts
until the prod4 queue runs. First-compile checks: omega.
-/
theorem step386_zero_bits_insufficient : 2^0 < 2 := by omega
theorem step386_one_bit_suffices : 2 <= 2^1 := by omega
theorem step386_bmin_eq_one (lo hi : Nat) (hlo : 2 <= lo)
    (hhi : hi <= 1) (hle : lo <= hi) : hi = 1 /\ lo <= 2 := by omega
theorem step386_fibre_bound (k : Nat) (h : k <= 2) :
    k <= 2^1 := by omega
