#!/usr/bin/env python3
"""DUO Lab step 4 (2026-12-20): H Rev 01 + STATE update; S54.1 widened search;
Lie track P0 source hashing + P1 conventional bracket reference implementation
with sl2, char-2 counterexamples, modified Jacobi, Heisenberg iso, DUO mod p+1.
Idempotent."""
import os, json, subprocess, hashlib

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def sha(p):
    try:
        return hashlib.sha256(open(p, "rb").read()).hexdigest()
    except Exception as e:
        return "ERR:" + str(e)

# ---------- S54.1 widened search ----------
hits = []
for pat in ["S54.1", "five-axis", "five axis", "FiveAxis"]:
    r = subprocess.run(["grep", "-rl", "--include=*.md", "--include=*.py", "--include=*.tex",
                        pat, MATH], capture_output=True, text=True, timeout=300)
    hits.append((pat, [l for l in r.stdout.splitlines() if "duo-projection" not in l][:20]))
r = subprocess.run(["bash", "-c", "ls -d /datastore2/xavi-wg/math/*rev5* /datastore2/xavi-wg/math/*Rev5* 2>/dev/null; ls /datastore2/xavi-wg/math | head -60"],
                   capture_output=True, text=True)
R["s54_hits"] = {p: h for p, h in hits}
R["rev5_dirs"] = r.stdout[:600]
w("references/S54-SEARCH.md",
  "# S54.1 widened search (step 4, 2026-12-20)\n\n" +
  "\n".join(f"- pattern `{p}`: {h if h else 'NO HITS'}" for p, h in hits) +
  f"\n\nrev5* dirs / math listing:\n```\n{r.stdout}\n```\n"
  "Status: S54.1 five-axis source remains UNRESOLVED if no hits above; "
  "classification adoption stays provisional. Do not redefine DUO.\n")

# ---------- Lie P0: source hashing ----------
duo_spec = "/datastore2/xavi-wg/xavi-memory/docs/DUO_MATH_NUMERALS_V0_1.md"
cands = [duo_spec]
r = subprocess.run(["bash", "-c",
    "find /datastore2/xavi-wg/math/wst-memory-stack -name 'duo*' -o -name '*DUO*' 2>/dev/null | head -30; "
    "ls /datastore2/xavi-wg/xavi-memory/docs/ 2>/dev/null | head -20"],
    capture_output=True, text=True)
R["lie_p0_listing"] = r.stdout[:800]
lines = [l for l in r.stdout.splitlines() if l.startswith("/")]
srcs = [duo_spec] + [l for l in lines if os.path.isfile(l)][:12]
w("references/LIE-SOURCES.md",
  "# Witnessed Lie track P0 — read-only input sources (hashed step 4, 2026-12-20)\n\n" +
  "\n".join(f"- `{p}` sha256 `{sha(p)}`" for p in srcs) +
  "\n\nThese inputs are READ-ONLY. The witnessed representation is never claimed to BE the field F_p.\n")
R["lie_sources"] = {p: sha(p) for p in srcs}

# ---------- Lie P1: conventional bracket implementation ----------
CONV = r'''"""Conventional Lie-bracket reference implementation (exact arithmetic).

Domains: Z (int), Q (Fraction), F_p (int mod p). A bracket is given by a
basis table: table[(i,j)] = {k: coeff} meaning [e_i, e_j] = sum_k c e_k,
extended bilinearly. Alternation, skew-symmetry and Jacobi are checked as
SEPARATE conditions. No claim is made from a finite scan beyond its bounds.
"""
from fractions import Fraction
import itertools

class Dom:
    def __init__(self, kind, p=None):
        self.kind, self.p = kind, p
    def z(self): return 0
    def norm(self, a):
        if self.kind == "Fp": return a % self.p
        if self.kind == "Q": return Fraction(a)
        return int(a)
    def add(self, a, b): return self.norm(a + b)
    def neg(self, a): return self.norm(-a)
    def mul(self, a, b): return self.norm(a * b)
    def eq(self, a, b): return self.norm(a) == self.norm(b)
    def iszero(self, a): return self.norm(a) == 0
    def __repr__(self): return f"Dom({self.kind},{self.p})"

Z = Dom("Z"); Q = Dom("Q")
def Fp(p): return Dom("Fp", p)

class Algebra:
    """Basis-indexed bilinear bracket over a domain."""
    def __init__(self, dom, dim, table, names=None):
        self.dom, self.dim, self.table = dom, dim, table
        self.names = names or [f"e{i}" for i in range(dim)]
    def basis(self, i):
        v = [self.dom.z()] * self.dim; v[i] = self.dom.norm(1); return tuple(v)
    def zero(self): return tuple(self.dom.z() for _ in range(self.dim))
    def add(self, x, y): return tuple(self.dom.add(a, b) for a, b in zip(x, y))
    def neg(self, x): return tuple(self.dom.neg(a) for a in x)
    def smul(self, c, x): return tuple(self.dom.mul(c, a) for a in x)
    def bracket(self, x, y):
        out = list(self.zero())
        for i in range(self.dim):
            for j in range(self.dim):
                if self.dom.iszero(x[i]) or self.dom.iszero(y[j]): continue
                for k, c in self.table.get((i, j), {}).items():
                    out[k] = self.dom.add(out[k], self.dom.mul(self.dom.mul(x[i], y[j]), c))
        return tuple(out)
    def is_alternating_on(self, elems):
        return all(self.bracket(x, x) == self.zero() for x in elems)
    def is_skew_on(self, elems):
        return all(self.bracket(x, y) == self.neg(self.bracket(y, x))
                   for x in elems for y in elems)
    def jacobi(self, x, y, z):
        t = self.add(self.bracket(x, self.bracket(y, z)),
                     self.bracket(y, self.bracket(z, x)))
        return self.add(t, self.bracket(z, self.bracket(x, y)))
    def jacobi_terms(self, x, y, z):
        return (self.bracket(x, self.bracket(y, z)),
                self.bracket(y, self.bracket(z, x)),
                self.bracket(z, self.bracket(x, y)))
    def basis_elems(self): return [self.basis(i) for i in range(self.dim)]
    def all_elems_small(self):
        # all coefficient vectors over {0,1} (exact for F_p checks; sample for Z/Q)
        return [tuple(self.dom.norm(b) for b in bits)
                for bits in itertools.product([0, 1], repeat=self.dim)]

def _anti(dom, pairs):
    """Build a table from (i,j)->coeffs for i<j plus self-brackets given
    explicitly with key (i,i); fills reversed pairs by negation."""
    t = {}
    for (i, j), coeffs in pairs.items():
        t[(i, j)] = dict(coeffs)
        if i != j:
            t[(j, i)] = {k: dom.neg(c) for k, c in coeffs.items()}
    return t

def sl2(dom, modified=False):
    """Basis order E=0, F=1, H=2. [H,E]=2E, [H,F]=-2F, [E,F]=H.
    Modified candidate: [H,E] := -2E (reversed consistently), others unchanged."""
    two = dom.norm(2)
    he = dom.neg(two) if modified else two
    pairs = {(0, 1): {2: dom.norm(1)},          # [E,F]=H
             (0, 2): {0: dom.neg(he)},          # [E,H] = -[H,E]
             (1, 2): {1: two}}                  # [F,H] = 2F  (since [H,F]=-2F)
    return Algebra(dom, 3, _anti(dom, pairs), ["E", "F", "H"])

def heisenberg(dom):
    """Basis X=0, Y=1, Z=2; [X,Y]=Z, all other basis brackets 0."""
    return Algebra(dom, 3, _anti(dom, {(0, 1): {2: dom.norm(1)}}), ["X", "Y", "Z"])

def counterexample1():
    """V 1-dim over F_2, [x,y] = x*y. Bilinear, skew-symmetric; alternation
    FAILS at x=1. Jacobi FAILS independently (cyclic sum = xyz)."""
    return Algebra(Fp(2), 1, {(0, 0): {0: 1}}, ["x"])

def counterexample2():
    """Basis e=0, z=1 over F_2; [e,e]=z, other basis brackets 0.
    Bilinear, skew-symmetric, Jacobi HOLDS; alternation FAILS."""
    return Algebra(Fp(2), 2, {(0, 0): {1: 1}}, ["e", "z"])

def reduce_mod(alg, p):
    """Reduce structure constants mod p (Z or Q-with-denominator-coprime-to-p
    inputs only; here used on integer tables)."""
    d = Fp(p)
    t = {k: {kk: d.norm(int(vv)) for kk, vv in v.items() if d.norm(int(vv)) != 0}
         for k, v in alg.table.items()}
    return Algebra(d, alg.dim, t, alg.names)

def centre(alg):
    """Basis of the centre over F_p (exact Gaussian elimination)."""
    assert alg.dom.kind == "Fp"
    p = alg.dom.p; n = alg.dim
    rows = []
    for j in range(n):
        for i in range(n):
            b = alg.bracket(alg.basis(i), alg.basis(j))
            rows.append(list(b))
    # unknowns x_j: sum_j x_j * [e_i, e_j] = 0 for all i -> rows are coeff rows
    M = [[rows[i * n + j][k] for j in range(n)] for i in range(n) for k in range(n)]
    # nullspace via RREF
    piv = []; r0 = 0; A = [row[:] for row in M]
    for c in range(n):
        pivrow = next((rr for rr in range(r0, len(A)) if A[rr][c] % p), None)
        if pivrow is None: continue
        A[r0], A[pivrow] = A[pivrow], A[r0]
        inv = pow(A[r0][c], -1, p)
        A[r0] = [(v * inv) % p for v in A[r0]]
        for rr in range(len(A)):
            if rr != r0 and A[rr][c] % p:
                f = A[rr][c]; A[rr] = [(a - f * b) % p for a, b in zip(A[rr], A[r0])]
        piv.append(c); r0 += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for f in free:
        v = [0] * n; v[f] = 1
        for i, c in enumerate(piv): v[c] = (-A[i][f]) % p
        basis.append(tuple(v))
    return basis

def derived_basis(alg):
    """Span of all basis brackets over F_p, returned as list of vectors."""
    vecs = [alg.bracket(alg.basis(i), alg.basis(j))
            for i in range(alg.dim) for j in range(alg.dim)]
    return [v for v in vecs if any(v)]

def duo_mod_decompose(N, p):
    """DUO Mod p+1: N = c*p + r with 1 <= r <= p (positive contract form,
    for N >= 1); pi_p(N) = r mod p. Returns (c, r, pi)."""
    assert N >= 1 and p >= 2
    c, rem = divmod(N - 1, p)
    r = rem + 1
    assert N == c * p + r and 1 <= r <= p
    return c, r, r % p

def duo_mod_reconstruct(c, r, p):
    return c * p + r
'''
os.makedirs(os.path.join(LAB, "src/lie_algebra"), exist_ok=True)
w("src/lie_algebra/__init__.py", "")
w("src/lie_algebra/conventional.py", CONV)

TEST = r'''import sys
sys.path.insert(0, "src")
from fractions import Fraction
from lie_algebra.conventional import (Z, Q, Fp, sl2, heisenberg, counterexample1,
    counterexample2, reduce_mod, centre, derived_basis, duo_mod_decompose,
    duo_mod_reconstruct)
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# Integer sl2 relations
A = sl2(Z); E, F, H = A.basis(0), A.basis(1), A.basis(2)
check("sl2/Z [H,E]=2E", A.bracket(H, E) == A.smul(2, E))
check("sl2/Z [H,F]=-2F", A.bracket(H, F) == A.smul(-2, F))
check("sl2/Z [E,F]=H", A.bracket(E, F) == H)
check("sl2/Z alternation+skew on 0/1 elems",
      A.is_alternating_on(A.all_elems_small()) and A.is_skew_on(A.all_elems_small()))
check("sl2/Z Jacobi on basis triples",
      all(A.jacobi(a, b, c) == A.zero() for a in (E, F, H) for b in (E, F, H) for c in (E, F, H)))
check("sl2/Z J(H,E,F) terms 0,2H,-2H",
      A.jacobi_terms(H, E, F) == (A.zero(), A.smul(2, H), A.smul(-2, H)))
Aq = sl2(Q)
check("sl2/Q Jacobi on basis triples",
      all(Aq.jacobi(a, b, c) == Aq.zero() for a in Aq.basis_elems() for b in Aq.basis_elems() for c in Aq.basis_elems()))

# Characteristic collapse p=2
A2 = reduce_mod(sl2(Z), 2)
E2, F2, H2 = A2.basis(0), A2.basis(1), A2.basis(2)
check("sl2/F2 [H,E]=0,[H,F]=0,[E,F]=H",
      A2.bracket(H2, E2) == A2.zero() and A2.bracket(H2, F2) == A2.zero() and A2.bracket(E2, F2) == H2)
check("sl2/F2 H central (centre dim 1, spanned by H)", centre(A2) == [H2])
check("sl2/F2 derived = span(H)", derived_basis(A2) == [H2] or set(derived_basis(A2)) == {H2})
Hb = heisenberg(Fp(2))
check("Heisenberg/F2 centre = span(Z)", centre(Hb) == [Hb.basis(2)])
# Isomorphism sl2/F2 -> Heisenberg/F2: E->X, F->Y, H->Z preserves all basis brackets
phi = {0: Hb.basis(0), 1: Hb.basis(1), 2: Hb.basis(2)}
def phi_apply(alg2, v):
    out = Hb.zero()
    for i, c in enumerate(v):
        if c: out = Hb.add(out, phi[i])
    return out
ok = True
for i in range(3):
    for j in range(3):
        lhs = phi_apply(A2, A2.bracket(A2.basis(i), A2.basis(j)))
        rhs = Hb.bracket(phi[i], phi[j])
        ok = ok and (lhs == rhs)
check("sl2/F2 isomorphic to Heisenberg/F2 (basis-bracket preserving)", ok)
check("sl2/F2 Jacobi exhaustive on all 8 elems",
      all(A2.jacobi(a, b, c) == A2.zero() for a in A2.all_elems_small() for b in A2.all_elems_small() for c in A2.all_elems_small()))
for p in (3, 5, 7):
    Ap = reduce_mod(sl2(Z), p)
    check(f"sl2/F{p} Jacobi on basis + centre trivial",
          all(Ap.jacobi(a, b, c) == Ap.zero() for a in Ap.basis_elems() for b in Ap.basis_elems() for c in Ap.basis_elems())
          and centre(Ap) == [])

# Counterexample 1: refutes skew=>alternation only; Jacobi fails independently
C1 = counterexample1(); one = C1.basis(0)
check("cex1 bilinear skew holds", C1.is_skew_on(C1.all_elems_small()))
check("cex1 alternation FAILS at x=1", not C1.is_alternating_on(C1.all_elems_small()))
check("cex1 Jacobi FAILS (cyclic sum = xyz = 1)", C1.jacobi(one, one, one) == one)
# Counterexample 2: bilinear + skew + Jacobi hold; alternation fails
C2 = counterexample2(); e, z = C2.basis(0), C2.basis(1)
check("cex2 skew holds", C2.is_skew_on(C2.all_elems_small()))
check("cex2 Jacobi HOLDS exhaustively",
      all(C2.jacobi(a, b, c) == C2.zero() for a in C2.all_elems_small() for b in C2.all_elems_small() for c in C2.all_elems_small()))
check("cex2 alternation FAILS ([e,e]=z)", C2.bracket(e, e) == z and not C2.is_alternating_on(C2.all_elems_small()))

# Modified Jacobi: J_modified(H,E,F) = 4H over Z; invisible mod 2
M = sl2(Z, modified=True)
check("modified J(H,E,F) = 4H over Z", M.jacobi(H, E, F) == M.smul(4, H))
check("modified source violates Jacobi over Z", M.jacobi(H, E, F) != M.zero())
M2 = reduce_mod(M, 2); S2 = reduce_mod(sl2(Z), 2)
same = all(M2.bracket(M2.basis(i), M2.basis(j)) == S2.bracket(S2.basis(i), S2.basis(j))
           for i in range(3) for j in range(3))
check("modified and standard tables coincide mod 2", same)
check("modified mod-2 reduction satisfies reduced Jacobi",
      all(M2.jacobi(a, b, c) == M2.zero() for a in M2.all_elems_small() for b in M2.all_elems_small() for c in M2.all_elems_small()))

# DUO Mod p+1 decomposition + reconstruction
ok = all(duo_mod_reconstruct(*duo_mod_decompose(N, p)[:2], p) == N
         and duo_mod_decompose(N, p)[2] == N % p
         for p in (2, 3, 5, 7, 11) for N in range(1, 500))
check("DUO Mod p+1 decompose/reconstruct roundtrip + pi_p(N)=N mod p", ok)

print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''
os.makedirs(os.path.join(LAB, "tests/lie_algebra"), exist_ok=True)
w("tests/lie_algebra/__init__.py", "")
w("tests/lie_algebra/test_conventional.py", TEST)
r = subprocess.run(["python3", "tests/lie_algebra/test_conventional.py"], cwd=LAB,
                   capture_output=True, text=True)
R["lie_tests_rc"] = r.returncode
R["lie_pass"] = r.stdout.count("PASS "); R["lie_fail"] = r.stdout.count("FAIL ")
w("results/lie_algebra_step4_output.txt", r.stdout + r.stderr)
os.makedirs(os.path.join(LAB, "results/lie_algebra"), exist_ok=True)
w("results/lie_algebra/step4_receipt.json", json.dumps(
    {"rc": r.returncode, "pass": R["lie_pass"], "fail": R["lie_fail"]}, indent=2))

# ---------- H: Rev 01 STATE + CHANGELOG ----------
s3 = json.load(open(os.path.join(LAB, "results/step3_receipt.json")))
s2ok = os.path.exists(os.path.join(LAB, "results/step2_receipt.json"))
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
state = f"""# STATE — DUO Projection Lab

Updated 2026-12-20 ~08:51 PCT (run 4). Revision: Rev 01.

- Bootstrap A: COMPLETE (run 1). Tree + charter docs on prod4.
- Bootstrap B: COMPLETE with one UNRESOLVED item — successor designated
  /datastore2/xavi-wg/math/rev50fix/pkg/verification/verify_collapse_fibre.py;
  57 wst-memory-stack modules hashed (references/SOURCE-INVENTORY.md);
  DUO reconciliation in references/DUO-RECONCILIATION.md. S54.1 five-axis
  source: NOT FOUND in wst-rev13 (run 3) nor in the widened math-wide search
  (run 4, references/S54-SEARCH.md) — adoption stays provisional, UNRESOLVED.
- Bootstrap C/D: COMPLETE — src/exact_matrix.py exact rational reference
  (RREF/rank/kernel/solve, projections, observability O_k, D_unresolved,
  fibres, witnessed projections, finite min-witness bits); tests rc 0,
  all 18 mandated dimension pairs (results/step2_receipt.json present: {s2ok}).
- Bootstrap E: COMPLETE — Lean 4.35.0 core-only, theorems 001-003 +
  anchor lemma compiled rc {s3['lean_compile_rc']}; axiom inspection rc
  {s3['lean_axiom_rc']}: all four results depend on NO axioms; no sorry/admit
  (results/step3_lean_output.txt). Classification: formally proved.
- Bootstrap F: COMPLETE — 12/12 mandatory examples PASS, rc {s3['examples_rc']}
  (results/step3_examples_output.txt). Computationally verified within bounds.
- Bootstrap G: COMPLETE — manuscript/main.tex, 29 chapters; pdflatex rc
  {s3['pdf_rc']}, PDF exists: {s3['pdf_exists']}.
- Bootstrap H: Rev 01 declared this run (step 4).
- Lie track P0: COMPLETE — canonical DUO spec + memory-stack sources hashed
  in references/LIE-SOURCES.md (read-only inputs).
- Lie track P1: conventional bracket reference landed
  (src/lie_algebra/conventional.py): sl2 over Z/Q/F_p, Heisenberg,
  char-2 counterexamples 1-2, modified Jacobi, centre/derived over F_p,
  DUO Mod p+1 decomposition. Tests: {R['lie_pass']} PASS / {R['lie_fail']} FAIL,
  rc {R['lie_tests_rc']} (results/lie_algebra_step4_output.txt).
  Computationally verified within stated bounds.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: Lean 004+ (monotonicity, joint injectivity); Lie P2 Lean WL001+;
  signed DUO spec (P5); S54.1 remains UNRESOLVED pending source location.
"""
w("STATE.md", state)
cl = open(os.path.join(LAB, "CHANGELOG.md")).read() if os.path.exists(os.path.join(LAB, "CHANGELOG.md")) else "# CHANGELOG\n"
if "Rev 01" not in cl:
    w("CHANGELOG.md", cl + "\n## Rev 01 — 2026-12-20\nBootstrap A-H complete (E/F/G receipts in results/step3_receipt.json); Lie track P0/P1 landed (results/lie_algebra/step4_receipt.json).\n")
R["math_du_mb"] = int(du)
w("results/step4_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
