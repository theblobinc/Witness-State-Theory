#!/usr/bin/env python3
"""DUO Lab step 15 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15): dim Lean 019 DUO interpretation compatibility (the
numerical interpretation of a witnessed projection is exactly the
plain projection; distinct typed/witnessed outcomes can share one
numerical interpretation while remaining distinct as witnessed
values), WL016 finite witness lower bound + matching construction
(concrete capacity facts: 2 one-bit labels cannot separate a
4-state fibre — Prod.fst on Bool x Bool is not injective — while
2 bits give capacity 4), finite witness-cost check over Z (sl2
coefficient box [-2,2]^3 under Pi_2: max fibre 27, ceil(log2 27)
= 5 bits lower bound, and an explicit 5-bit fibre-index encoding
that reconstructs exactly — the matching construction).
Idempotent; files restored on compile failure. Core Lean 4.35.0,
no sorry/admit."""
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

# ---- Dimensional Lean 019 (DUO interpretation compatibility) ----
DIM_ADD = r'''
/-- Theorem 019a (interpretation compatibility): the numerical
interpretation of a witnessed projection — its first component —
is exactly the plain projection. The DUO/witness layer refines
the numerical layer without altering it. -/
theorem duo_interp_compat {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (x : α) :
    Prod.fst (Witnessed P W x) = P x :=
  rfl

/-- Theorem 019b (distinct typed outcomes, one numerical value):
with `P = Prod.fst` and `W = Prod.snd` on `Bool × Bool`, the
states `(true, false)` and `(true, true)` have witnessed values
whose numerical interpretations agree, yet the witnessed values
themselves are distinct. Typed outcomes sharing a numerical
interpretation are NOT thereby the same outcome. -/
theorem typed_outcomes_share_numerical :
    Prod.fst (Witnessed Prod.fst Prod.snd (true, false)) =
      Prod.fst (Witnessed Prod.fst Prod.snd (true, true)) ∧
    Witnessed Prod.fst Prod.snd (true, false) ≠
      Witnessed Prod.fst Prod.snd (true, true) :=
  ⟨rfl, by decide⟩
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "duo_interp_compat" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.duo_interp_compat
#print axioms DuoProj.typed_outcomes_share_numerical
"""
w("lean/AxiomCheck12.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck12.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim019_status"] = "FAILED-restored"
else:
    R["dim019_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step15_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL016 (finite witness lower bound / matching) ----
WL_ADD = r'''
/-- WL016a (capacity arithmetic, concrete): two bits distinguish
at most 2^2 = 4 labels, and one bit gives 2^1 = 2 < 4 labels —
the counting facts behind the finite witness lower bound
ceil(log2 (max fibre cardinality)) and its matching construction. -/
theorem wl016_bit_capacity :
    (2 : Int) ^ 2 = 4 ∧ (2 : Int) ^ 1 < 4 :=
  ⟨rfl, by decide⟩

/-- WL016b (one bit insufficient for a 4-state fibre): no single
Bool label separates the four states of `Bool × Bool` under
`Prod.fst`: `(true, false)` and `(true, true)` collide. A
supplementary witness for this fibre needs more than one bit;
two bits (the full second coordinate) match the bound. -/
theorem wl016_one_bit_insufficient :
    ¬ Function.Injective (Prod.fst : Bool × Bool → Bool) := by
  intro h
  have h2 := h (a₁ := (true, false)) (a₂ := (true, true)) rfl
  exact Bool.noConfusion (congrArg Prod.snd h2)
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl016_one_bit_insufficient" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl016_bit_capacity
#print axioms WitnessedLie.wl016_one_bit_insufficient
"""
w("lean/WitnessedLie/AxiomCheckWL016.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL016.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl016_status"] = "FAILED-restored"
else:
    R["wl016_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step15_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite witness-cost check over Z (Pi_2 on [-2,2]^3) ----
import math
tests = []
def check(name, cond): tests.append((name, bool(cond)))
box = [(a, b, c) for a in range(-2, 3) for b in range(-2, 3) for c in range(-2, 3)]
fibres = {}
for s in box:
    fibres.setdefault(tuple(x % 2 for x in s), []).append(s)
maxf = max(len(v) for v in fibres.values())
check("max Pi_2 fibre on [-2,2]^3 is 27", maxf == 27)
lb = math.ceil(math.log2(maxf))
check("ceil(log2(max fibre)) = 5 witness bits (lower bound)", lb == 5)
check("4 bits insufficient: 2^4 = 16 < 27", 2 ** 4 < maxf <= 2 ** 5)
# Matching construction: witness = index of the state inside its
# sorted fibre, a 5-bit fixed-length value (< 32); decoding looks
# the index up in the fibre of the observed residue triple.
def encode(s):
    f = sorted(fibres[tuple(x % 2 for x in s)])
    return f.index(s)
def decode(res, idx):
    return sorted(fibres[res])[idx]
check("5-bit fibre-index witness reconstructs exactly on the box",
      all(decode(tuple(x % 2 for x in s), encode(s)) == s for s in box)
      and all(encode(s) < 32 for s in box))
check("witness cost is fibre-relative: smallest fibre has 8 states (3 bits)",
      min(len(v) for v in fibres.values()) == 8)
npass = sum(1 for _, c in tests if c)
R["witness_tests"] = {"pass": npass, "fail": len(tests) - npass,
                      "max_fibre": maxf, "lower_bound_bits": lb,
                      "detail": {n: c for n, c in tests}}
w("results/step15_witness_cost.json", json.dumps(R["witness_tests"], indent=2))
w("tests/test_step15_witness_cost.py",
  "# generated by duo_step15.py; counts in results/step15_witness_cost.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 12 — 2026-12-20 (run 16, step 15; DATE/TIME filled at deploy)
- Dimensional Lean 019: duo_interp_compat (019a, numerical
  interpretation of a witnessed projection is the plain
  projection), typed_outcomes_share_numerical (019b, distinct
  witnessed outcomes, one numerical interpretation). Status:
  {R['dim019_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL016: bit_capacity (2 bits = 4 labels, 1 bit < 4),
  one_bit_insufficient (Prod.fst on Bool x Bool not injective).
  Status: {R['wl016_status']}; compile rc {R['wl_lean_rc']},
  axiom rc {R['wl_axiom_rc']}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom output: {R['wl_axiom_out'][:300]}
- Finite witness-cost check over Z: {npass}/{len(tests)} PASS
  (results/step15_witness_cost.json): max Pi_2 fibre on
  [-2,2]^3 is 27, lower bound ceil(log2 27) = 5 bits, explicit
  5-bit fibre-index encoding reconstructs exactly (matching
  construction) — computationally verified within this finite box.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10) and 14 (Rev 11) landed first; deploy in order after
  step 11 reconciliation.
- Next: dimensional Lean 020+ (typed composition conditions),
  WL017+ (ideals / quotient bracket well-definedness);
  S54.1 still UNRESOLVED.
"""
if "## Rev 12" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step15_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
