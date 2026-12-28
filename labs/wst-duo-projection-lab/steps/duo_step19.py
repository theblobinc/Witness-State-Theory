#!/usr/bin/env python3
"""DUO Lab step 19 (2026-12-20, STAGED LOCALLY — not deployed while
step 11 is BLOCKED-RECONCILIATION; deploy in order 11 -> 12 -> 13
-> 14 -> 15 -> 16 -> 17 -> 18 -> 19): dim Lean 023 DUO typed
composition laws TESTED (identity projection + witness recovers
the state exactly — the identity law for typed outcomes; a
constant witness adds no refinement — witnessed equality under a
constant witness is exactly plain projection equality, the
annihilation/no-information law), WL020 finite witness lower
bound in Lean (2^4 = 16 < 27 <= 32 = 2^5 for the Pi_2 box fibre,
plus positivity of capacities 2^k), finite checks for both.
Idempotent; files restored on compile failure. Core Lean 4.35.0,
no sorry/admit. NOTE: WL020b uses Nat.pow_pos from core Lean —
first thing to check at deploy; the script restores on failure."""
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

# ---- Dimensional Lean 023 (DUO typed composition laws, tested) ----
DIM_ADD = r'''
/-- Theorem 023a (typed identity law): under the identity
projection, witnessed equality recovers exact state equality —
the identity projection composed with any witness loses
nothing. Typed composition with the identity is the identity
on distinctions. -/
theorem typed_id_recovers {α : Type u} {γ : Type w} (W : α → γ)
    {a b : α}
    (h : Witnessed (fun x : α => x) W a =
         Witnessed (fun x : α => x) W b) : a = b :=
  congrArg Prod.fst h

/-- Theorem 023b (constant-witness law, tested both directions):
a constant witness refines nothing — witnessed equality under
the constant witness is exactly plain projection equality. A
witness carrying no information has zero refinement effect;
its cost buys no distinction. -/
theorem typed_const_witness {α : Type u} {β : Type v}
    (P : α → β) (c : Nat) {a b : α} :
    Witnessed P (fun _ : α => c) a = Witnessed P (fun _ : α => c) b ↔
      P a = P b := by
  constructor
  · intro h
    exact congrArg Prod.fst h
  · intro h
    show (P a, c) = (P b, c)
    rw [h]
'''
src = rd("lean/ProjectionFibres.lean"); orig = src
if "typed_id_recovers" not in src:
    w("lean/ProjectionFibres.lean", src.replace("\nend DuoProj", DIM_ADD + "\nend DuoProj"))
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.typed_id_recovers
#print axioms DuoProj.typed_const_witness
"""
w("lean/AxiomCheck16.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck16.lean")
if rc != 0:
    w("lean/ProjectionFibres.lean", orig); lean_run("lean/ProjectionFibres.lean")
    R["dim023_status"] = "FAILED-restored"
else:
    R["dim023_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2; R["dim_axiom_out"] = out2[:900]
R["dim_lean_err"] = out[:600]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step19_dim_lean_output.txt", f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---- Lie Lean WL020 (finite witness lower bound) ----
WL_ADD = r'''
/-- WL020a (finite witness lower bound, concrete Pi_2 box):
the largest Pi_2 fibre on [-2,2]^3 has 27 states; 4 supplementary
bits distinguish at most 2^4 = 16 < 27 states, so 4 bits are
insufficient, while 2^5 = 32 >= 27, so 5 bits meet the counting
bound. ceil(log2 27) = 5, in Lean arithmetic. -/
theorem wl020_bit_bound_27 :
    (2 : Nat) ^ 4 = 16 ∧ (2 : Nat) ^ 5 = 32 ∧ 16 < 27 ∧ 27 ≤ 32 :=
  ⟨rfl, rfl, by decide, by decide⟩

/-- WL020b (capacity positivity): every fixed-length bit budget
k has positive capacity 2^k >= 1 — the counting bound is never
vacuous; insufficiency at small k is a genuine counting fact,
not an artefact of an empty code space. -/
theorem wl020_capacity_positive (k : Nat) : 0 < (2 : Nat) ^ k :=
  Nat.pow_pos (by decide) k
'''
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
if "wl020_bit_bound_27" not in lsrc:
    body = lsrc.rstrip()
    if body.endswith("end WitnessedLie"):
        body = body[: -len("end WitnessedLie")].rstrip() + "\n"
    w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
lbase = rd("lean/WitnessedLie/Foundations.lean")
lchk = lbase + """
#print axioms WitnessedLie.wl020_bit_bound_27
#print axioms WitnessedLie.wl020_capacity_positive
"""
w("lean/WitnessedLie/AxiomCheckWL020.lean", lchk)
lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL020.lean")
if lrc != 0:
    w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
    R["wl020_status"] = "FAILED-restored"
else:
    R["wl020_status"] = "proved"
R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:900]
R["wl_lean_err"] = lout[:600]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
w("results/lie_algebra/step19_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")

# ---- Finite checks: typed laws + witness counting bound ----
tests = []
def check(name, cond): tests.append((name, bool(cond)))
import itertools
states = list(itertools.product(range(-2, 3), repeat=3))
def fibres(key):
    d = {}
    for s in states: d.setdefault(key(s), []).append(s)
    return d
check("identity projection: every fibre is a singleton (identity law, finite form)",
      all(len(v) == 1 for v in fibres(lambda s: s).values()))
plain = fibres(lambda s: tuple(x % 2 for x in s))
constw = fibres(lambda s: (tuple(x % 2 for x in s), 0))
check("constant witness refines nothing: fibre-size multiset equals the plain one",
      sorted(map(len, plain.values())) == sorted(map(len, constw.values())))
realw = fibres(lambda s: (tuple(x % 2 for x in s), s))
check("full witness refines to singletons (contrast with the constant witness)",
      all(len(v) == 1 for v in realw.values()))
maxf = max(map(len, plain.values()))
check("Pi_2 box max fibre is 27", maxf == 27)
check("counting bound: 2^4 = 16 < 27 <= 32 = 2^5, so the minimum fixed length is 5 bits",
      2 ** 4 == 16 and 16 < maxf and maxf <= 32 and 2 ** 5 == 32)
check("capacity is positive and strictly increasing in k for k = 0..8",
      all(0 < 2 ** k < 2 ** (k + 1) for k in range(9)))
# explicit 5-bit matching construction on the largest fibre
big = max(plain.values(), key=len)
enc = {s: i for i, s in enumerate(sorted(big))}
check("matching construction: 5-bit fibre index encodes and decodes the largest fibre exactly",
      all(i < 32 and sorted(big)[i] == s for s, i in enc.items()) and len(enc) == 27)
npass = sum(1 for _, c in tests if c)
R["step19_tests"] = {"pass": npass, "fail": len(tests) - npass,
                     "detail": {n: c for n, c in tests}}
w("results/step19_checks.json", json.dumps(R["step19_tests"], indent=2))
w("tests/test_step19_checks.py",
  "# generated by duo_step19.py; counts in results/step19_checks.json\n"
  + "\n".join(f"# {'PASS' if c else 'FAIL'} {n}" for n, c in tests) + "\n")

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 16 — 2026-12-20 (run 20, step 19; DATE/TIME filled at deploy)
- Dimensional Lean 023: typed_id_recovers (023a, identity
  projection + any witness recovers exact state equality — the
  typed identity law), typed_const_witness (023b, BOTH
  directions: a constant witness refines nothing, witnessed
  equality under it is exactly plain projection equality).
  Status: {R['dim023_status']}; compile rc {R['dim_lean_rc']},
  axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output:
  {R['dim_axiom_out'][:300]}
- Lie Lean WL020: bit_bound_27 (2^4 = 16 < 27 <= 32 = 2^5 —
  the finite witness lower bound for the Pi_2 box fibre, in
  Lean), capacity_positive (2^k > 0 for all k). Status:
  {R['wl020_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Finite checks: {npass}/{len(tests)} PASS
  (results/step19_checks.json): identity fibres singleton,
  constant witness fibre sizes identical to plain, full witness
  singletons, max fibre 27, counting bound 16 < 27 <= 32,
  capacity monotone, explicit 5-bit matching construction —
  computationally verified within these finite bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- NOTE: Rev numbering assumes steps 11 (Rev 08), 12 (Rev 09),
  13 (Rev 10), 14 (Rev 11), 15 (Rev 12), 16 (Rev 13), 17
  (Rev 14) and 18 (Rev 15) landed first; deploy in order after
  step 11 reconciliation.
- Next: dimensional Lean 024+ (typed composition associativity
  for DUO outcomes), WL021+ (reflection under injectivity on
  the residual domain); S54.1 still UNRESOLVED.
"""
if "## Rev 16" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step19_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
