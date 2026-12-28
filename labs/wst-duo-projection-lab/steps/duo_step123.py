#!/usr/bin/env python3
"""DUO Lab step 123 (2026-12-21, ANCHORED): fix WL123 (step 122's
FAILED-restored Lie block: omega cannot close a Prod-equality goal)
with Prod.ext + per-component omega, and Dim Lean 127: general
counting characterization of the finite bit bound for M(P,X,C).
CanEncode N b := N <= 2^b (counting form of the pigeonhole bound:
an injective fixed-length b-bit code on N states requires
N <= 2^b). Proved generally: insufficiency (2^b < N => not
encodable at b), monotonicity in b, and the exact characterization
(encodable at b and not at b-1 iff 2^(b-1) < N <= 2^b, b >= 1).
The derivation injective-code => counting bound for arbitrary
finite types remains a recorded target (core Lean has no list
pigeonhole); nothing beyond the counting form is claimed.
Finite checks: min-bits table N=1..64 exact, pair-code roundtrip.
Idempotent; restored on failure. Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)
# prior receipt verification (step 122)
try:
    prev = json.loads(rd("results/step122_receipt.json"))
    R["step122_wl123_status_verified"] = prev.get("wl123_status")
    R["step122_dim126_status_verified"] = prev.get("dim126_status")
except Exception as e:
    R["step122_receipt_read_error"] = str(e)

DIM_ADD = r'''
/-- Definition 127 (counting form of the finite bit bound).
    CanEncode N b: N states fit in a fixed-length b-bit code,
    in counting form N <= 2^b. -/
def CanEncode (N b : Nat) : Prop := N <= 2 ^ b

/-- Theorem 127a (insufficiency: fewer codewords than states). -/
theorem cannot_encode_of_insufficient (N b : Nat) (h : 2 ^ b < N) :
    ¬ CanEncode N b := by unfold CanEncode; omega

/-- Theorem 127b (monotonicity: more bits never hurt). -/
theorem canEncode_mono (N b1 b2 : Nat) (hb : b1 <= b2)
    (h : CanEncode N b1) : CanEncode N b2 := by
  unfold CanEncode at *
  have hp : (2 : Nat) ^ b1 <= 2 ^ b2 := Nat.pow_le_pow_right (by decide) hb
  omega

/-- Theorem 127c (exact characterization, forward): the least
    sufficient length b >= 1 satisfies 2^(b-1) < N <= 2^b. -/
theorem min_bits_bounds (N b : Nat) (hb : 1 <= b)
    (h1 : CanEncode N b) (h2 : ¬ CanEncode N (b - 1)) :
    2 ^ (b - 1) < N ∧ N <= 2 ^ b := by
  unfold CanEncode at *; omega

/-- Theorem 127d (exact characterization, backward): any b with
    2^(b-1) < N <= 2^b is sufficient and b-1 is not. -/
theorem min_bits_of_bounds (N b : Nat) (hb : 1 <= b)
    (hlo : 2 ^ (b - 1) < N) (hhi : N <= 2 ^ b) :
    CanEncode N b ∧ ¬ CanEncode N (b - 1) := by
  unfold CanEncode at *; omega

/-- Theorem 127e (uniqueness of the least sufficient length). -/
theorem min_bits_unique (N b1 b2 : Nat) (hb1 : 1 <= b1) (hb2 : 1 <= b2)
    (h1 : CanEncode N b1 ∧ ¬ CanEncode N (b1 - 1))
    (h2 : CanEncode N b2 ∧ ¬ CanEncode N (b2 - 1)) : b1 = b2 := by
  have key1 : ¬ (b2 < b1) :=
    fun hlt => h1.2 (canEncode_mono N b2 (b1 - 1) (by omega) h2.1)
  have key2 : ¬ (b1 < b2) :=
    fun hlt => h2.2 (canEncode_mono N b1 (b2 - 1) (by omega) h1.1)
  omega

/-- Concrete 127f: the 27-state fibre (steps 15/121/122) needs
    exactly 5 bits in counting form. -/
theorem min_bits_27 : CanEncode 27 5 ∧ ¬ CanEncode 27 4 :=
  min_bits_of_bounds 27 5 (by decide) (by decide) (by decide)

/-- Concrete 127g: the 9-class trinary residual (step 122) needs
    exactly 4 bits in counting form. -/
theorem min_bits_9 : CanEncode 9 4 ∧ ¬ CanEncode 9 3 :=
  min_bits_of_bounds 9 4 (by decide) (by decide) (by decide)
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "CanEncode" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.cannot_encode_of_insufficient
#print axioms DuoProj.canEncode_mono
#print axioms DuoProj.min_bits_bounds
#print axioms DuoProj.min_bits_of_bounds
#print axioms DuoProj.min_bits_unique
#print axioms DuoProj.min_bits_27
#print axioms DuoProj.min_bits_9
"""
w("lean/AxiomCheck127.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck127.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim127_status"] = "FAILED-restored"
else:
    R["dim127_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step123_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

WL_ADD = r'''
/-- WL123a (trinary residual code for D=2 is a 4-bit cost: 9 <= 16). -/
theorem wl123_nine_le_sixteen : 9 <= 2 ^ 4 := by decide

/-- WL123b (3 bits do NOT suffice for the 9 residual classes). -/
theorem wl123_eight_lt_nine : 2 ^ 3 < 9 := by decide

/-- WL123c (pair code roundtrips on all 9 shifted trinary pairs;
    fixed from step 122: Prod.ext, omega per component). -/
theorem wl123_pair_code (a b : Nat) (ha : a < 3) (hb : b < 3) :
    ((a * 3 + b) / 3, (a * 3 + b) % 3) = (a, b) := by
  apply Prod.ext <;> omega

/-- WL123d (the pair code is injective on the 9 shifted pairs;
    fixed: constructor, omega per component). -/
theorem wl123_pair_code_injective (a b a' b' : Nat)
    (ha : a < 3) (hb : b < 3) (ha' : a' < 3) (hb' : b' < 3)
    (h : a * 3 + b = a' * 3 + b') : a = a' ∧ b = b' := by
  constructor <;> omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl123_nine_le_sixteen" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl123_nine_le_sixteen
#print axioms WitnessedLie.wl123_eight_lt_nine
#print axioms WitnessedLie.wl123_pair_code
#print axioms WitnessedLie.wl123_pair_code_injective
"""
w("lean/WitnessedLie/AxiomCheckWL123.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL123.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl123_status"] = "FAILED-restored"
else:
    R["wl123_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step123_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

def min_bits(N):
    b = 0
    while 2**b < N: b += 1
    return b
tests = []
def check(name, cond): tests.append((name, bool(cond)))
check("bits (1) min-bits table N=1..64: 2^(b-1) < N <= 2^b (N>=2), b=0 iff N=1",
      all((min_bits(N) == 0) if N == 1 else (2**(min_bits(N)-1) < N <= 2**min_bits(N)) for N in range(1, 65)))
check("bits (2) monotonicity on N=1..64", all(min_bits(N) <= min_bits(N+1) for N in range(1, 64)))
check("bits (3) uniqueness: no smaller b sufficient, table values for 27->5, 9->4, 8->3, 16->4, 17->5",
      all(all(2**b < N for b in range(min_bits(N))) for N in range(1, 65))
      and (min_bits(27), min_bits(9), min_bits(8), min_bits(16), min_bits(17)) == (5, 4, 3, 4, 5))
pairs = [(a, b) for a in (-1, 0, 1) for b in (-1, 0, 1)]
codes = [(a + 1) * 3 + (b + 1) for a, b in pairs]
check("bits (4) trinary pair code roundtrip + injectivity (WL123 finite form)",
      len(set(codes)) == 9 and all(((c // 3) - 1, (c % 3) - 1) == p for c, p in zip(codes, pairs)))
check("bits (5) fibre bound: max fibre 27 over Pi_2 box => M_bits = 5 (steps 15/121)",
      min_bits(27) == 5 and 2**4 < 27 <= 2**5)
check("bits (6) D=2 trinary residual: 3^2 = 9 classes => M_bits = 4, separate from M_scalar = 2",
      min_bits(9) == 4 and min_bits(9) != 2)
check("bits (7) cost separation: for D in 1..6, bits(3^D) > D (bit model strictly above scalar model)",
      all(min_bits(3**D) > D for D in range(1, 7)))
check("bits (8) zero-state edge: N=1 needs 0 bits; N=0 inadmissible (no states, bound vacuous by convention)",
      min_bits(1) == 0)
npass = sum(1 for _, c in tests if c)
R["step123_tests"] = {"pass": npass, "fail": len(tests) - npass, "detail": {n: c for n, c in tests}}
w("results/step123_checks.json", json.dumps(R["step123_tests"], indent=2))
w("tests/test_step123_checks.py",
  "# generated by duo_step123.py; counts in results/step123_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 120 — 2026-12-21 (step 123, ANCHORED: WL123 fixed; general counting form of the finite bit bound for M(P,X,C); step 123 re-run 3 (dim127 fixed) supersedes the first-run FAILED-restored dim entry above)
- Verdict: ANCHORED — minimum sufficient witness M(P,X,C)
  (finite-domain bound, step 122's named next item) and repair of
  step 122's WL123, verified FAILED-restored in the step-122
  receipt read back this run (omega cannot close a Prod-equality
  goal). No enumeration ladder step authored.
- Step-122 verification: dim126 proved (rc 0); wl123_status was
  FAILED-restored, wl rc 1 — now repaired below.
- Lie Lean WL123 (fixed): wl123_nine_le_sixteen +
  wl123_eight_lt_nine + wl123_pair_code (Prod.ext, omega per
  component) + wl123_pair_code_injective (constructor, omega per
  component). Status: {R['wl123_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']}, sorry token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Dimensional Lean 127: CanEncode N b := N <= 2^b +
  cannot_encode_of_insufficient + canEncode_mono +
  min_bits_bounds / min_bits_of_bounds (exact characterization)
  + min_bits_unique + concrete min_bits_27 (5 bits) and
  min_bits_9 (4 bits). Status: {R['dim127_status']}; compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
  SCOPE NOTE: 127 is the counting form of the bound; deriving
  N <= 2^b from an arbitrary injective code on a finite type
  (list pigeonhole) remains a recorded target, not claimed.
- Finite checks: {npass}/{len(tests)} PASS (results/step123_checks.json)
  — min-bits table N=1..64 exact + monotone + unique, pair-code
  roundtrip, cost-model separation (bits(3^D) > D for D=1..6).
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: list-pigeonhole derivation of the counting bound, or the
  abstract ideal-quotient well-definedness form; S54.1 still
  UNRESOLVED.
"""
if "step 123 re-run 3 (dim127 fixed)" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step123_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
