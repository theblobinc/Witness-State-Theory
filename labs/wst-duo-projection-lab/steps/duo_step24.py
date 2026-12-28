#!/usr/bin/env python3
"""DUO Lab step 24 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22 -> 23 -> 24):
dim Lean 028 typed composition conditions COMPLETED as a
characterization pair (a factoring witness admits no strictly-
refining pair, and a strictly-refining pair proves the witness
does NOT factor through the projection — the two directions
026/027 joined; the converse 'no separation => a factoring
exists' is NOT claimed: constructing the factor map on the
image needs a choice/section principle, recorded honestly),
WL025 matching construction in Lean (5-bit codes fit every
state of the 27-fibre: every code index below 27 is below
2^5 = 32, and the bound is tight since 27 > 2^4), finite
checks for both including an explicit encode/decode roundtrip.
Idempotent; files restored on compile failure. Core Lean
4.35.0, no sorry/admit."""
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

# ---- Dimensional Lean 028 (characterization pair) ----
DIM_ADD = r'''
/-- Theorem 028a (factoring excludes strict refinement): if the
witness factors through the projection, no pair identified by
the projection is separated by the witness — there is no
strictly-refining pair. Joins 026a with the negation of the
027b criterion. -/
theorem typed_factor_no_strict {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (V : β → δ) (W : α → δ)
    (hW : ∀ a : α, W a = V (P a)) {a b : α}
    (hP : P a = P b) : ¬ (W a ≠ W b) := by
  intro hne
  exact hne (typed_factor_witness P V W hW hP)

/-- Theorem 028b (strict refinement excludes factoring): if
some pair is identified by the projection but separated by
the witness, then the witness does NOT factor through the
projection — no V with W = V ∘ P exists. This is the exact
obstruction direction of the characterization; the converse
(no separated pair => a factor map exists) is NOT claimed
here: building V on the image of P is a section/choice
construction, kept as a separate recorded target. -/
theorem typed_strict_not_factor {α : Type u} {β : Type v}
    {δ : Type w} (P : α → β) (W : α → δ) {a b : α}
    (hP : P a = P b) (hW : W a ≠ W b) :
    ¬ ∃ V : β → δ, ∀ x : α, W x = V (P x) := by
  rintro ⟨V, hV⟩
  exact hW (typed_factor_witness P V W hV hP)
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_strict_not_factor" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_factor_no_strict
#print axioms DuoProj.typed_strict_not_factor
"""
w("lean/AxiomCheck21.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck21.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim028_status"] = "FAILED-restored"
else:
    R["dim028_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step24_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL025 (matching construction, capacity side) ----
WL_ADD = r'''
/-- WL025a (five-bit code space size): the 5-bit fixed-length
code space has exactly 32 codes. -/
theorem wl025_five_bit_space : 2 ^ 5 = 32 := by
  omega

/-- WL025b (matching construction, fit): every index of the
27 states of the largest mod-2 sl2 fibre on [-2,2]^3 is a
valid 5-bit code index — n < 27 implies n < 2^5, so the
explicit fibre-index encoding of step 15/23 fits in 5 bits.
Together with WL024a (2^4 < 27) the bound 5 is exact:
necessary and sufficient by capacity. -/
theorem wl025_codes_fit (n : Nat) (h : n < 27) : n < 2 ^ 5 := by
  omega

/-- WL025c (tightness): 27 does not fit in the 4-bit space —
no smaller fixed length suffices, so 5 is the minimum. -/
theorem wl025_bound_tight : ¬ (27 ≤ 2 ^ 4) := by
  omega
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl025_codes_fit" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl025_five_bit_space
#print axioms WitnessedLie.wl025_codes_fit
#print axioms WitnessedLie.wl025_bound_tight
"""
w("lean/WitnessedLie/AxiomCheckWL025.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL025.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl025_status"] = "FAILED-restored"
else:
    R["wl025_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step24_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: characterization pair + matching construction ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=2))
def P(s): return s[0] + s[1]
def V(t): return t * t
def Wf(s): return V(P(s))
def Wn(s): return s[0] - s[1]
check("factoring witness admits no strictly-refining pair (028a, pointwise)",
      all(not (P(a) == P(b) and Wf(a) != Wf(b)) for a in states for b in states))
check("strict pair for Wn exists, so Wn cannot factor: every candidate V fails on the identified pair (0,0)/(1,-1) up to the P-value",
      P((0, 0)) == P((1, -1)) and Wn((0, 0)) != Wn((1, -1))
      and all(not (Wn((0, 0)) == v and Wn((1, -1)) == v) for v in range(-4, 5)))
from collections import defaultdict
def fibre_values(W):
    d = defaultdict(set)
    for s in states: d[P(s)].add(W(s))
    return d
check("characterization on this grid: Wf is constant on every P-fibre (a factor exists: V itself, Wf = V o P pointwise) while Wn is non-constant on some P-fibre (no factor can exist)",
      all(len(v) == 1 for v in fibre_values(Wf).values())
      and all(Wf(s) == V(P(s)) for s in states)
      and any(len(v) > 1 for v in fibre_values(Wn).values()))
def enc(i): return format(i, "05b")
def dec(b): return int(b, 2)
check("matching construction: explicit 5-bit fibre-index encoding decodes exactly for all 27 fibre states",
      all(dec(enc(i)) == i for i in range(27)))
check("encoding is injective and every code is a genuine 5-bit string",
      len({enc(i) for i in range(27)}) == 27 and all(len(enc(i)) == 5 and set(enc(i)) <= {"0", "1"} for i in range(27)))
check("tightness: 4 bits give only 16 distinct codes, fewer than 27, so no 4-bit encoding is injective on the fibre",
      len({format(i, "04b") for i in range(16)}) == 16 and 16 < 27)
check("capacity sandwich: 2^4 = 16 < 27 <= 32 = 2^5, minimum fixed length exactly 5",
      2 ** 4 < 27 <= 2 ** 5 and min(k for k in range(10) if 2 ** k >= 27) == 5)
npass = sum(1 for _, c in tests if c)
R["step24_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step24_checks.json", json.dumps(R["step24_tests"], indent=2))
w("tests/test_step24_checks.py",
  "# generated by duo_step24.py; counts in results/step24_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 21 — 2026-12-20 (run 25, step 24; DATE/TIME filled at deploy)
- Dimensional Lean 028: typed_factor_no_strict (028a, a
  factoring witness admits no strictly-refining pair),
  typed_strict_not_factor (028b, a strictly-refining pair
  proves NO factor map V with W = V o P exists). The
  characterization is stated in exactly these two proved
  directions; the converse (no separation => a factor exists)
  is NOT claimed — it is a section/choice construction on
  the image of P, recorded as a separate target. Status:
  {R['dim028_status']}; compile rc {R['dim_lean_rc']}, axiom
  rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL025: five_bit_space (2^5 = 32), codes_fit
  (every fibre index n < 27 satisfies n < 2^5 — the explicit
  fibre-index encoding fits in 5 bits), bound_tight
  (27 > 2^4). With WL024 the fixed-length bound 5 for the
  27-fibre is exact in Lean: necessary and sufficient by
  capacity. Status: {R['wl025_status']}; compile rc
  {R['wl_lean_rc']}, axiom rc {R['wl_axiom_rc']},
  sorry/admit token: {R['wl_sorry_token']}. Axiom output:
  {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step24_checks.json): factoring excludes strict
  pairs, strict pair obstructs every candidate factor,
  explicit 5-bit encoding decodes all 27 fibre states
  exactly, tightness at k = 5 — computationally verified
  within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14), 18 (Rev 15), 19 (Rev 16), 20 (Rev 17), 21
  (Rev 18), 22 (Rev 19) and 23 (Rev 20) landed first; deploy
  in order after step 11 reconciliation.
- Next: dimensional Lean 029+ (recursive witnessed
  composition: factoring behaviour across stages), WL026+
  (ideal quotient well-definedness, general form); S54.1
  still UNRESOLVED.
"""
if "## Rev 21" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step24_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
