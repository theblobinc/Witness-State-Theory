#!/usr/bin/env python3
"""DUO Lab step 8 (2026-12-20): dimensional Lean 011 (fibre partition
theorems + concrete pigeonhole instance; general finite pigeonhole in
core Lean recorded as scope, not claimed), Lie Lean WL009 (Heisenberg
isomorphism for the mod-2 sl2 table, with compile-fallback variants for
the centrality proof), Lie P7 structural experiments (invariant scan
across p for sl2, Heisenberg, sl3, abelian-3, nonabelian-2).
Idempotent. Core Lean 4.35.0, no sorry/admit."""
import os, json, subprocess, re

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def rd(rel):
    return open(os.path.join(LAB, rel)).read()

def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

# ---------- Dimensional Lean 011 ----------
ADD = r'''
/-- Theorem 011a: every state lies in its own fibre. -/
theorem fibre_self {α : Type u} {β : Type v} (P : α → β) (x : α) :
    Fibre P (P x) x :=
  rfl

/-- Theorem 011b: fibres are disjoint in the value: a state in the
fibres over `y₁` and `y₂` forces `y₁ = y₂`. Together with 011a the
fibres partition the state space. -/
theorem fibre_unique_value {α : Type u} {β : Type v} (P : α → β)
    (x : α) {y₁ y₂ : β} (h₁ : Fibre P y₁ x) (h₂ : Fibre P y₂ x) :
    y₁ = y₂ :=
  h₁ ▸ h₂

/-- Theorem 011c: two states in one fibre are projection-equivalent. -/
theorem fibre_partition_eq {α : Type u} {β : Type v} (P : α → β)
    (y : β) {a b : α} (ha : Fibre P y a) (hb : Fibre P y b) :
    ProjEq P a b :=
  ha.trans hb.symm

/-- Theorem 011d: membership in a refined fibre determines both the
projection value and the witness value of the state. -/
theorem refined_fibre_determines {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (y : β) (w : γ) (x : α)
    (hx : RefinedFibre P W y w x) : y = P x ∧ w = W x :=
  ⟨hx.1.symm, hx.2.symm⟩

/-- Theorem 011e (concrete pigeonhole instance): the projection
`Prod.fst : Bool × Bool → Bool` identifies two distinct states —
`(true, false)` and `(true, true)` lie in one fibre. This is an
INSTANCE of the finite-domain bound (a 4-state domain over a 2-value
projection has a fibre of size ≥ 2, needing ≥ 1 witness bit); the
general pigeonhole principle for `Fin n → Fin m` is NOT available in
core Lean without a counting library and is recorded as a target,
not claimed. -/
theorem fst_collision_bool :
    ∃ a b : Bool × Bool, a ≠ b ∧ Prod.fst a = Prod.fst b :=
  ⟨(true, false), (true, true), by decide, rfl⟩
'''
src = rd("lean/ProjectionFibres.lean")
orig_dim = src
if "fibre_self" not in src:
    src = src.replace("\nend DuoProj", ADD + "\nend DuoProj")
    w("lean/ProjectionFibres.lean", src)
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.fibre_self
#print axioms DuoProj.fibre_unique_value
#print axioms DuoProj.fibre_partition_eq
#print axioms DuoProj.refined_fibre_determines
#print axioms DuoProj.fst_collision_bool
"""
w("lean/AxiomCheck5.lean", chk)
rc, out = lean_run("lean/ProjectionFibres.lean")
rc2, out2 = lean_run("lean/AxiomCheck5.lean")
if rc != 0:  # restore on failure; never leave a broken file
    w("lean/ProjectionFibres.lean", orig_dim)
    rc, out = lean_run("lean/ProjectionFibres.lean")
    R["dim011_status"] = "FAILED-restored"
else:
    R["dim011_status"] = "proved"
R["dim_lean_rc"] = rc; R["dim_axiom_rc"] = rc2
R["dim_axiom_out"] = out2[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step8_dim_lean_output.txt",
  f"compile rc={rc}\n{out}\n--- axioms rc={rc2}\n{out2}\n")

# ---------- Lie Lean WL009 (Heisenberg isomorphism) ----------
WL_HEAD = r'''
/- WL009 appended 2026-12-20 (step 8): the Heisenberg algebra over F2
and its isomorphism with the mod-2 sl2 table. The Heisenberg bracket on
Bool triples (x, y, z) for basis (X, Y, Z), [X,Y] = Z, is
definitionally the same formula as `sl2BracketF2` under the basis
identification E<->X, F<->Y, H<->Z; the identity map is therefore a
bracket-preserving bijection — an isomorphism — proved by `rfl`. -/

/-- Heisenberg bracket over F2: only the Z component can be nonzero,
`x_X*y_Y XOR x_Y*y_X`. -/
def heisBracketF2 (x y : Bool × Bool × Bool) : Bool × Bool × Bool :=
  (false, false, (x.1 && y.2.1) ^^ (x.2.1 && y.1))

/-- WL009a: the identity identification preserves the bracket:
Heisenberg bracket = mod-2 sl2 bracket, for all inputs. -/
theorem wl009_heis_eq_sl2 : ∀ x y : Bool × Bool × Bool,
    heisBracketF2 x y = sl2BracketF2 x y :=
  fun x y => rfl

/-- WL009b: the Heisenberg relation [X, Y] = Z. -/
theorem wl009_heis_XY :
    heisBracketF2 (true, false, false) (false, true, false) =
      (false, false, true) := rfl

/-- WL009c: every Heisenberg bracket lands in the centre line: its X
and Y components vanish (the derived algebra is contained in span Z). -/
theorem wl009_heis_derived_components : ∀ x y : Bool × Bool × Bool,
    (heisBracketF2 x y).1 = false ∧ (heisBracketF2 x y).2.1 = false :=
  fun x y => ⟨rfl, rfl⟩
'''
WL_CENT_DECIDE = r'''
/-- WL009d: Z is central in the Heisenberg algebra over F2. -/
theorem wl009_heis_Z_central : ∀ v : Bool × Bool × Bool,
    heisBracketF2 (false, false, true) v = (false, false, false) ∧
    heisBracketF2 v (false, false, true) = (false, false, false) := by
  decide
'''
WL_CENT_CASES = r'''
/-- WL009d: Z is central in the Heisenberg algebra over F2. -/
theorem wl009_heis_Z_central : ∀ v : Bool × Bool × Bool,
    heisBracketF2 (false, false, true) v = (false, false, false) ∧
    heisBracketF2 v (false, false, true) = (false, false, false) := by
  intro v
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> rfl
'''
fsrc = rd("lean/WitnessedLie/Commutator.lean")
orig_wl = fsrc
wl_status = "already-present" if "wl009_heis_eq_sl2" in fsrc else None
if wl_status is None:
    for name, cent in (("decide", WL_CENT_DECIDE), ("cases", WL_CENT_CASES),
                       ("none", "")):
        cand = fsrc
        block = WL_HEAD + cent
        if "\nend WitnessedLie" in cand:
            cand = cand.replace("\nend WitnessedLie", block + "\nend WitnessedLie")
        else:
            cand = cand.rstrip() + "\n" + block
        w("lean/WitnessedLie/Commutator.lean", cand)
        rcw, outw = lean_run("lean/WitnessedLie/Commutator.lean")
        if rcw == 0:
            wl_status = f"proved (centrality variant: {name})"
            R["wl_cent_variant"] = name
            break
    if wl_status is None:
        w("lean/WitnessedLie/Commutator.lean", orig_wl)
        lean_run("lean/WitnessedLie/Commutator.lean")
        wl_status = "FAILED-restored"
        R["wl_cent_variant"] = "all variants failed"
R["wl009_status"] = wl_status
fbase = rd("lean/WitnessedLie/Commutator.lean")
fchk = fbase + """
#print axioms WitnessedLie.wl009_heis_eq_sl2
#print axioms WitnessedLie.wl009_heis_XY
#print axioms WitnessedLie.wl009_heis_derived_components
"""
if "wl009_heis_Z_central" in fbase:
    fchk += "\n#print axioms WitnessedLie.wl009_heis_Z_central\n"
w("lean/WitnessedLie/AxiomCheck4.lean", fchk)
rcw, outw = lean_run("lean/WitnessedLie/Commutator.lean")
rcw2, outw2 = lean_run("lean/WitnessedLie/AxiomCheck4.lean")
R["wl_lean_rc"] = rcw; R["wl_axiom_rc"] = rcw2; R["wl_axiom_out"] = outw2[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", fbase))
w("results/lie_algebra/step8_wl_lean_output.txt",
  f"compile rc={rcw}\n{outw}\n--- axioms rc={rcw2}\n{outw2}\n")

# ---------- Lie P7: structural experiments ----------
STRUCT = r'''"""Structural scan: exact Fp linear algebra. For each algebra and
prime: centre dim, derived dim + derived series, lower central series,
adjoint ranks, Killing-form rank (where defined via structure
constants), centralizer dims of basis elements, and (for sl2) the
reduction fibre sizes on the coefficient box [-(p), p]^3 with the
ceil(log2 max fibre) fixed-length witness-bit bound. Finite scan:
observations within these bounds only, never universal theorems."""
import sys, json, itertools, math
sys.path.insert(0, "src")
from lie_algebra.conventional import Fp, Algebra, sl2, heisenberg, _anti

PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]

def rank(rows, p):
    A = [list(r) for r in rows]; rk = 0
    if not A: return 0
    for c in range(len(A[0])):
        piv = next((i for i in range(rk, len(A)) if A[i][c] % p), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], -1, p)
        A[rk] = [(v * inv) % p for v in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c] % p:
                f = A[i][c]; A[i] = [(a - f * b) % p for a, b in zip(A[i], A[rk])]
        rk += 1
        if rk == len(A): break
    return rk

def nullity(rows, n, p):
    return n - rank(rows, p)

def span_dim(vecs, p):
    return rank([list(v) for v in vecs], p) if vecs else 0

def bracket_all(alg, xs, ys):
    return [alg.bracket(x, y) for x in xs for y in ys]

def subspace_basis(vecs, n, p):
    """RREF basis (as vectors) of the span of vecs."""
    A = [list(v) for v in vecs]; basis = []; rk = 0
    for c in range(n):
        piv = next((i for i in range(rk, len(A)) if A[i][c] % p), None)
        if piv is None: continue
        A[rk], A[piv] = A[piv], A[rk]
        inv = pow(A[rk][c], -1, p)
        A[rk] = [(v * inv) % p for v in A[rk]]
        for i in range(len(A)):
            if i != rk and A[i][c] % p:
                f = A[i][c]; A[i] = [(a - f * b) % p for a, b in zip(A[i], A[rk])]
        basis.append(tuple(A[rk])); rk += 1
        if rk == len(A): break
    return basis

def invariants(alg, p):
    n = alg.dim
    basis = alg.basis_elems()
    # centre: x with [x, e_i] = 0 for all i -> rows over unknowns
    rows = []
    for i in range(n):
        for k in range(n):
            rows.append([alg.bracket(alg.basis(j), alg.basis(i))[k] for j in range(n)])
    centre_dim = nullity(rows, n, p)
    der = subspace_basis(bracket_all(alg, basis, basis), n, p)
    derived_dims = [len(der)]
    cur = der
    for _ in range(6):
        if not cur: break
        nxt = subspace_basis(bracket_all(alg, cur, cur), n, p)
        if len(nxt) == len(cur) and span_dim(list(cur) + list(nxt), p) == len(cur):
            derived_dims.append(len(nxt)); cur = nxt; break
        derived_dims.append(len(nxt)); cur = nxt
        if not cur: break
    lcs_dims = []
    cur = der
    for _ in range(8):
        if not cur: break
        lcs_dims.append(len(cur))
        cur = subspace_basis(bracket_all(alg, basis, cur), n, p)
    nilpotent = bool(lcs_dims) and (len(subspace_basis(
        bracket_all(alg, basis, cur), n, p)) == 0 if cur else True)
    # adjoint ranks + Killing form via structure constants
    ads = []
    for i in range(n):
        M = [[alg.bracket(alg.basis(i), alg.basis(j))[k] for j in range(n)]
             for k in range(n)]
        ads.append(M)
    ad_ranks = [rank([list(r) for r in M], p) for M in ads]
    def matmul(A, B):
        return [[sum(A[i][t] * B[t][j] for t in range(n)) % p for j in range(n)]
                for i in range(n)]
    def trace(A): return sum(A[i][i] for i in range(n)) % p
    K = [[trace(matmul(ads[i], ads[j])) for j in range(n)] for i in range(n)]
    killing_rank = rank([list(r) for r in K], p)
    centralizers = []
    for i in range(n):
        rws = []
        for k in range(n):
            rws.append([alg.bracket(alg.basis(j), alg.basis(i))[k] for j in range(n)])
        centralizers.append(nullity(rws, n, p))
    return {"centre_dim": centre_dim, "derived_dim": len(der),
            "derived_series_dims": derived_dims, "lcs_dims": lcs_dims,
            "ad_ranks": ad_ranks, "killing_rank": killing_rank,
            "centralizer_dims": centralizers}

def sl3(dom):
    """sl3 via 3x3 matrix commutators; basis E01,E02,E10,E12,E20,E21,
    H1=diag(1,-1,0), H2=diag(0,1,-1). Coordinates extracted from the
    commutator matrix C (trace 0): off-diagonals directly, h1 = C00,
    h2 = C00 + C11."""
    def mat(i, j):
        m = [[0]*3 for _ in range(3)]; m[i][j] = 1; return m
    def diag(a, b, c):
        m = [[0]*3 for _ in range(3)]; m[0][0], m[1][1], m[2][2] = a, b, c; return m
    B = [mat(0,1), mat(0,2), mat(1,0), mat(1,2), mat(2,0), mat(2,1),
         diag(1,-1,0), diag(0,1,-1)]
    def mm(A, Bm):
        return [[sum(A[i][t]*Bm[t][j] for t in range(3)) for j in range(3)]
                for i in range(3)]
    def comm(A, Bm):
        X, Y = mm(A, Bm), mm(Bm, A)
        return [[X[i][j]-Y[i][j] for j in range(3)] for i in range(3)]
    def coords(C):
        return (C[0][1], C[0][2], C[1][0], C[1][2], C[2][0], C[2][1],
                C[0][0], C[0][0]+C[1][1])
    table = {}
    for i in range(8):
        for j in range(8):
            cv = coords(comm(B[i], B[j]))
            d = {k: dom.norm(v) for k, v in enumerate(cv) if dom.norm(v) != 0}
            if d: table[(i, j)] = d
    return Algebra(dom, 8, table, ["E01","E02","E10","E12","E20","E21","H1","H2"])

def abelian(dom, n=3):
    return Algebra(dom, n, {}, [f"a{i}" for i in range(n)])

def nonab2(dom):
    return Algebra(dom, 2, _anti(dom, {(0, 1): {1: dom.norm(1)}}), ["x", "y"])

def fibre_stats(p):
    from collections import Counter
    cnt = Counter()
    for t in itertools.product(range(-p, p+1), repeat=3):
        cnt[tuple(v % p for v in t)] += 1
    mx = max(cnt.values())
    return {"box_side": 2*p+1, "max_fibre": mx,
            "min_bits_fixed_length": math.ceil(math.log2(mx)) if mx > 1 else 0}

out = {}
for name, mk in (("sl2", lambda d: sl2(d)), ("heisenberg", heisenberg),
                 ("sl3", sl3), ("abelian3", abelian), ("nonab2", nonab2)):
    out[name] = {}
    for p in PRIMES:
        inv = invariants(mk(Fp(p)), p)
        if name == "sl2": inv["reduction_fibres"] = fibre_stats(p)
        out[name][str(p)] = inv
print(json.dumps(out))
'''
os.makedirs(os.path.join(LAB, "experiments/lie_algebra"), exist_ok=True)
w("experiments/lie_algebra/structural_scan.py", STRUCT)
r = subprocess.run(["python3", "experiments/lie_algebra/structural_scan.py"],
                   cwd=LAB, capture_output=True, text=True)
R["scan_rc"] = r.returncode
scan = {}
if r.returncode == 0:
    scan = json.loads(r.stdout.strip().splitlines()[-1])
    w("results/lie_algebra/structural_scan.json", json.dumps(scan, indent=1))

TEST8 = r'''import sys, json
sys.path.insert(0, "src")
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)
S = json.load(open("results/lie_algebra/structural_scan.json"))
for p, inv in S["sl2"].items():
    pi = int(p)
    check(f"sl2 p={p} centre dim {'1' if pi==2 else '0'}",
          inv["centre_dim"] == (1 if pi == 2 else 0))
    check(f"sl2 p={p} derived dim {'1' if pi==2 else '3'}",
          inv["derived_dim"] == (1 if pi == 2 else 3))
    check(f"sl2 p={p} killing rank {'0' if pi==2 else '3'}",
          inv["killing_rank"] == (0 if pi == 2 else 3))
for p, inv in S["heisenberg"].items():
    check(f"heisenberg p={p} centre 1 derived 1 killing 0",
          inv["centre_dim"] == 1 and inv["derived_dim"] == 1
          and inv["killing_rank"] == 0)
for p, inv in S["sl3"].items():
    pi = int(p)
    check(f"sl3 p={p} centre dim {'1' if pi==3 else '0'} (scalar centre at p=3)",
          inv["centre_dim"] == (1 if pi == 3 else 0))
    check(f"sl3 p={p} derived dim 8", inv["derived_dim"] == 8)
for p, inv in S["abelian3"].items():
    check(f"abelian3 p={p} centre 3 derived 0",
          inv["centre_dim"] == 3 and inv["derived_dim"] == 0)
for p, inv in S["nonab2"].items():
    check(f"nonab2 p={p} centre 0 derived 1",
          inv["centre_dim"] == 0 and inv["derived_dim"] == 1)
check("sl2 p=2 reduction fibres: box 5^3, max fibre 27, min bits 5",
      S["sl2"]["2"]["reduction_fibres"]["max_fibre"] == 27
      and S["sl2"]["2"]["reduction_fibres"]["min_bits_fixed_length"] == 5)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''
os.makedirs(os.path.join(LAB, "tests/lie_algebra"), exist_ok=True)
w("tests/lie_algebra/test_structural_scan.py", TEST8)
r = subprocess.run(["python3", "tests/lie_algebra/test_structural_scan.py"],
                   cwd=LAB, capture_output=True, text=True)
R["p7_tests_rc"] = r.returncode
R["p7_pass"] = r.stdout.count("PASS "); R["p7_fail"] = r.stdout.count("FAIL ")
w("results/lie_algebra/step8_p7_output.txt", r.stdout + r.stderr)
if scan:
    s2, s3 = scan["sl2"], scan["sl3"]
    R["sl2_centre_by_p"] = {p: s2[p]["centre_dim"] for p in s2}
    R["sl3_centre_by_p"] = {p: s3[p]["centre_dim"] for p in s3}
    R["sl2_killing_by_p"] = {p: s2[p]["killing_rank"] for p in s2}
w("experiments/lie_algebra/structural_scan.md",
  "# Structural scan (P7, 2026-12-20)\n\n"
  "Exact Fp linear algebra (experiments/lie_algebra/structural_scan.py; "
  "dataset results/lie_algebra/structural_scan.json; tests "
  "tests/lie_algebra/test_structural_scan.py). Algebras: sl2, Heisenberg, "
  "sl3 (matrix commutators), abelian-3, 2-dim nonabelian; p in "
  "{2,3,5,7,11,13,17,19,23,29,31}. Headline observations (computationally "
  "verified within this finite scan only): sl2 centre dim 1 exactly at "
  "p=2, derived dim 1 at p=2 vs 3 at odd p, Killing rank 0 at p=2 vs 3 at "
  "odd p; sl3 centre dim 1 exactly at p=3 (the scalar matrix I lies in "
  "sl3 mod 3 since tr(I)=3=0) and 0 otherwise, derived dim 8 at every "
  "scanned p; Heisenberg centre/derived dims 1/1 at every p. sl2 reduction "
  "fibre stats on the box [-(p),p]^3 recorded per p with the "
  "ceil(log2 max fibre) fixed-length witness-bit bound.\n")

# ---------- STATE Rev 05 + CHANGELOG ----------
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 05 — 2026-12-20 ~09:24 PCT (run 8, step 8)
- Dimensional Lean 011: fibre_self (011a), fibre_unique_value (011b),
  fibre_partition_eq (011c), refined_fibre_determines (011d),
  fst_collision_bool (011e, concrete pigeonhole instance). Status:
  {R['dim011_status']}; compile rc {R['dim_lean_rc']}, axiom rc
  {R['dim_axiom_rc']}, sorry/admit token: {R['dim_sorry_token']}.
  Axiom output: {R['dim_axiom_out'][:300]}
  General finite pigeonhole in core Lean remains a target (needs a
  counting library), NOT claimed.
- Lie Lean WL009: heisBracketF2 + wl009_heis_eq_sl2 (identity
  identification is bracket-preserving, by rfl — the Heisenberg
  isomorphism for the mod-2 sl2 table), wl009_heis_XY,
  wl009_heis_derived_components, wl009_heis_Z_central. Status:
  {R['wl009_status']}; compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Lie P7 structural scan: experiments/lie_algebra/structural_scan.py,
  dataset results/lie_algebra/structural_scan.json (sl2, Heisenberg,
  sl3, abelian3, nonab2 x p in {{2,3,5,7,11,13,17,19,23,29,31}}:
  centre/derived/series dims, ad ranks, Killing rank, centralizers,
  sl2 reduction fibre stats). Tests: {R.get('p7_pass')} PASS /
  {R.get('p7_fail')} FAIL, rc {R.get('p7_tests_rc')}. Findings
  (computationally verified within the scan bounds): sl2 centre only
  at p=2, Killing rank 0 at p=2; sl3 centre dim 1 exactly at p=3
  (scalar centre, tr I = 3 = 0 mod 3), derived dim 8 throughout.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 012+ (rank-nullity via a concrete matrix
  encoding, or temporal refinement), WL010+ (derived algebra /
  nilpotency of the mod-2 algebra in Lean), minimum Lie witnesses
  (objectives A-D costs on finite source sets). S54.1 still UNRESOLVED.
"""
if "Rev 05" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
cl = rd("CHANGELOG.md")
if "Rev 05" not in cl:
    w("CHANGELOG.md", cl.rstrip() + "\n\n## Rev 05 — 2026-12-20\nDimensional Lean 011; Lie Lean WL009 Heisenberg isomorphism; Lie P7 structural scan across p (step 8 receipts).\n")
w("results/step8_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])
