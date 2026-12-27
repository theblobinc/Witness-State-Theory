#!/usr/bin/env python3
import json, pathlib, re, subprocess, zipfile
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "453"}

ENGINE = r'''"""Numerical observability (adopted directive B.7 successor).
Declared precision rule: exact Gramian G = O^T O over Fractions; singular
values are sqrt(eigenvalues of G) computed in float via cyclic Jacobi
rotations (tolerance 1e-10 on off-diagonals, declared); effective dimension
at tolerance tol counts singular values > tol. Floats appear ONLY in the
spectrum step, under this declared tolerance; all rank / plateau claims
are exact-Fraction. Effective dimension is a tolerance-relative quantity,
never conflated with exact rank.
"""
import math
from fractions import Fraction


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def matpow(A, e):
    n = len(A)
    R = [[Fraction(int(i == j)) for j in range(n)] for i in range(n)]
    for _ in range(e):
        R = matmul(R, A)
    return R


def observability_stack(A, P, k):
    Af = [[Fraction(x) for x in r] for r in A]
    O = []
    for e in range(k):
        O.extend(matmul([[Fraction(x) for x in r] for r in P], matpow(Af, e)))
    return O


def gramian(O):
    n = len(O[0])
    return [[sum(O[r][i] * O[r][j] for r in range(len(O))) for j in range(n)] for i in range(n)]


def jacobi_eigenvalues(M, tol=1e-10):
    n = len(M)
    A = [[float(M[i][j]) for j in range(n)] for i in range(n)]
    for _ in range(200):
        off, p, q = 0.0, 0, 0
        for i in range(n):
            for j in range(i + 1, n):
                if abs(A[i][j]) > off:
                    off, p, q = abs(A[i][j]), i, j
        if off < tol or n < 2:
            break
        app, aqq, apq = A[p][p], A[q][q], A[p][q]
        theta = 0.5 * math.atan2(2 * apq, aqq - app) if aqq != app else math.pi / 4
        c, s = math.cos(theta), math.sin(theta)
        for k in range(n):
            akp, akq = A[k][p], A[k][q]
            A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
        for k in range(n):
            apk, aqk = A[p][k], A[q][k]
            A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted((max(A[i][i], 0.0) for i in range(n)), reverse=True)


def singular_values(O):
    return [math.sqrt(x) for x in jacobi_eigenvalues(gramian(O))]


def effective_dimension(svs, tol):
    """Count of singular values strictly above the declared tolerance."""
    return sum(1 for s in svs if s > tol)


def exact_rank(M):
    rows = [[Fraction(x) for x in r] for r in M]
    if not rows:
        return 0
    nc = len(rows[0])
    r = 0
    for c in range(nc):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        pv = rows[r][c]
        rows[r] = [x / pv for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        r += 1
        if r >= len(rows):
            break
    return r
'''

TEST = r'''import json, math, random, sys
sys.path.insert(0, "src")
from numerical_observability import (observability_stack, gramian,
    singular_values, effective_dimension, exact_rank)
from fractions import Fraction

random.seed(453)
fails = 0
trials = 0
for t in range(300):
    trials += 1
    n = random.randint(1, 4)
    m = random.randint(1, 2)
    A = [[random.randint(-2, 2) for _ in range(n)] for _ in range(n)]
    P = [[random.randint(-2, 2) for _ in range(n)] for _ in range(m)]
    prev = -1
    for k in range(1, 6):
        O = observability_stack(A, P, k)
        G = gramian(O)
        # exact identity: trace(G) == sum of squares of O entries
        if sum(G[i][i] for i in range(n)) != sum(x * x for row in O for x in row):
            fails += 1
        svs = singular_values(O)
        if not (effective_dimension(svs, 0.5) <= effective_dimension(svs, 0.1)
                <= effective_dimension(svs, 0.01)):
            fails += 1
        d = effective_dimension(svs, 0.1)
        if d > n or d < prev:
            fails += 1
        prev = d
        # at a tolerance below every positive singular value, eff dim == exact rank
        pos = [s for s in svs if s > 1e-6]
        if pos and effective_dimension(svs, min(pos) / 2) != exact_rank(O):
            fails += 1
# PERMANENT REGRESSION PAIR (B.7): LTI plateau vs time-varying plateau break.
A = [[0, 1], [0, 0]]
P = [[1, 0]]
lti_ranks = [exact_rank(observability_stack(A, P, k)) for k in range(1, 6)]
lti_plateau = lti_ranks == [1, 2, 2, 2, 2]
seq = [[Fraction(1), Fraction(0), Fraction(0)],
       [Fraction(1), Fraction(0), Fraction(0)],
       [Fraction(0), Fraction(1), Fraction(0)]]
tv_ranks = [exact_rank(seq[:k]) for k in range(1, 4)]
tv_break = tv_ranks == [1, 1, 2]
if not (lti_plateau and tv_break):
    fails += 1
out = {"trials": trials, "failures": fails, "lti_ranks": lti_ranks,
       "lti_plateau": lti_plateau, "tv_break_ranks": tv_ranks,
       "tv_plateau_break": tv_break}
print(json.dumps(out))
assert fails == 0, out
'''

LEANSEG = r'''/-
Step 453: numerical observability, abstract layer (adopted directive B.7
successor). Core Lean 4.35.0 only; no Mathlib, no custom axioms.
Content: the effective-dimension counting function on a scaled-integer
spectrum (singular values represented as naturals at a declared scale):
it is bounded by the spectrum length, antitone in the tolerance, zero on
the empty spectrum, and additive over concatenation up to the sum bound.
The float spectrum computation itself is computationally verified in the
engine (results/step453_numerical_observability.json), not claimed here.
-/

namespace DuoProj453

/-- Effective dimension: count of spectral entries strictly above tol. -/
def effDim : List Nat -> Nat -> Nat
  | [], _ => 0
  | s :: rest, tol => (if tol < s then 1 else 0) + effDim rest tol

theorem effDim_nil (tol : Nat) : effDim [] tol = 0 := rfl

theorem effDim_le_length : forall (sv : List Nat) (tol : Nat),
    effDim sv tol <= sv.length := by
  intro sv
  induction sv with
  | nil => intro tol; simp [effDim]
  | cons s rest ih =>
    intro tol
    simp only [effDim, List.length_cons]
    split <;> simp_all <;> omega

theorem effDim_antitone : forall (sv : List Nat) {t1 t2 : Nat},
    t1 <= t2 -> effDim sv t2 <= effDim sv t1 := by
  intro sv
  induction sv with
  | nil => intro t1 t2 _; simp [effDim]
  | cons s rest ih =>
    intro t1 t2 h
    simp only [effDim]
    have hr := ih h
    split
    next h2 =>
      split
      next h1 => omega
      next h1 =>
        have : t2 < s := h2
        have : t1 < s := lt_of_le_of_lt h this
        exact absurd this h1
    next h2 =>
      split
      next => omega
      next => omega

theorem effDim_append_le : forall (a b : List Nat) (tol : Nat),
    effDim (a ++ b) tol <= effDim a tol + effDim b tol := by
  intro a
  induction a with
  | nil => intro b tol; simp [effDim]
  | cons s rest ih =>
    intro b tol
    simp only [List.cons_append, effDim]
    have hr := ih b tol
    split <;> omega

theorem effDim_pos_of_mem : forall (sv : List Nat) (tol s : Nat),
    s ∈ sv -> tol < s -> 1 <= effDim sv tol := by
  intro sv
  induction sv with
  | nil => intro tol s hm; simp at hm
  | cons x rest ih =>
    intro tol s hm hlt
    simp only [effDim]
    rcases List.mem_cons.mp hm with rfl | hm2
    · rw [if_pos hlt]; omega
    · have hr := ih tol s hm2 hlt
      split <;> omega

end DuoProj453
'''

(LAB / "src/numerical_observability.py").write_text(ENGINE)
(LAB / "tests/test_numerical_observability.py").write_text(TEST)
seg_path = LAB / "lean" / "NumericalObservability.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

trc, tout = run(["python3", "tests/test_numerical_observability.py"], cwd=LAB)
R["engine_rc"] = trc
m = re.search(r"\{.*\}", tout.strip().splitlines()[-1] if tout.strip() else "")
eng = json.loads(m.group(0)) if m else {"raw_tail": tout[-500:]}
R["engine"] = eng
(LAB / "results/step453_numerical_observability.json").write_text(json.dumps(eng, indent=1))

crc, cout = run([LEAN, "lean/NumericalObservability.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "NumericalObservabilityAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj453.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/NumericalObservabilityAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]
ok = (trc == 0 and eng.get("failures") == 0 and crc == 0 and arc == 0
      and not R["lean_sorry_admit_code"] and "sorryAx" not in aout)
R["ok"] = ok

state = (LAB / "STATE.md").read_text()
revs = [int(x) for x in re.findall(r"Rev (\d+)", state)]
newrev = max(revs) + 1 if revs else 181
R["new_rev"] = newrev
head = f"""## CURRENT STATE (head v12, installed step 453, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged per ledger (B.11 at step 451, Rev 179); B.6 successor at step 452 (Rev 180).
- B.7 SUCCESSOR (step 453): numerical observability integrated on prod4 -- src/numerical_observability.py (exact-Fraction Gramian; float singular values via Jacobi rotations at declared tolerance 1e-10; effective dimension at declared tolerances) + tests/test_numerical_observability.py ({eng.get('trials')} random systems x stacks k=1..5, failures {eng.get('failures')}; permanent regression pair: LTI plateau ranks {eng.get('lti_ranks')} vs time-varying plateau break {eng.get('tv_break_ranks')}) + lean/NumericalObservability.lean ({len(theorems)} theorems: effDim bounded by length, antitone in tolerance, append bound, positivity from membership; compile rc {crc}, axiom rc {arc}).
- Verdict (step 453): EXTENDING (B.7 successor; serves the priority temporal-reconstruction theorem / M(P,X,C)).

"""
if "head v12" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v12" in (LAB / "STATE.md").read_text()
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
rel.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(rel, "w", zipfile.ZIP_DEFLATED) as z:
    for p in LAB.rglob("*"):
        if p.is_file() and rel != p and ".git" not in p.parts and p.suffix not in {".olean"}:
            z.write(p, p.relative_to(LAB))
R["release"] = str(rel)
R["release_bytes"] = rel.stat().st_size
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
R["disk_mb"] = du.stdout.split()[0] if du.stdout else None
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 453, B.7 successor: numerical observability on prod4)\n- Engine src/numerical_observability.py + tests: {eng} (results/step453_numerical_observability.json). Lean lean/NumericalObservability.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: Gramian trace identity, tolerance monotonicity, effective-dimension monotonicity in k, eff-dim == exact rank below the smallest positive singular value, and the LTI-plateau vs time-varying-break regression pair computationally verified within stated bounds (float spectra at declared 1e-10 Jacobi tolerance); abstract effDim facts formally proved (Lean). Release: releases/duo-projection-lab-rev{newrev}.zip ({R['release_bytes']} bytes). Disk {R['disk_mb']} MB. Verdict: EXTENDING (B.7 successor; priority temporal-reconstruction theorem).\n")
(LAB / "results/step453_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
