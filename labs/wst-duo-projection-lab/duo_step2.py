#!/usr/bin/env python3
"""DUO Lab step 2 (2026-12-20): B reconciliation evidence + C/D exact rational
reference implementation (src/) + verification tests. Idempotent."""
import os, re, glob, json, hashlib, subprocess

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"

def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""): h.update(c)
    return h.hexdigest()

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

# ---------- B: reconciliation evidence ----------
inv = open(os.path.join(LAB, "references/SOURCE-INVENTORY.md")).read()
copies = re.findall(r"`([^`]*verify_collapse_fibre\.py)`", inv)
rev50 = [c for c in copies if "rev50" in c]
others = [c for c in copies if "rev50" not in c]
# current successor = copy under the highest revNN directory, else newest mtime
def revnum(p):
    m = re.findall(r"rev(\d+)", p)
    return max([int(x) for x in m], default=-1)
successor = max(copies, key=lambda p: (revnum(p), os.path.getmtime(p))) if copies else None

def extract_defs(path, limit=120):
    """Pull class/def/enum/constant lines + docstring head from a python file."""
    out = []
    try:
        lines = open(path, errors="replace").read().splitlines()
    except Exception as e:
        return [f"ERROR reading: {e}"]
    for i, ln in enumerate(lines):
        if re.match(r"\s*(class |def |[A-Z][A-Z0-9_]{2,}\s*=|@dataclass)", ln):
            out.append(f"L{i+1}: {ln.strip()}")
        if len(out) >= limit: break
    return out

rec = ["# DUO / collapse-fibre reconciliation — evidence pass (bootstrap B, 2026-12-20)\n",
       "Status: EVIDENCE COLLECTED; adoption decisions recorded at the end. "
       "Nothing here redefines DUO; upstream files are input only.\n"]
rec.append(f"\n## verify_collapse_fibre.py copies found: {len(copies)}\n")
rec.append(f"- rev50pkg copy/copies: {rev50}\n")
rec.append(f"- designated current successor (highest rev dir, then mtime): `{successor}`\n")
for label, path in [("rev50pkg", rev50[0] if rev50 else None), ("current successor", successor)]:
    if path and os.path.exists(path):
        rec.append(f"\n## {label}: `{path}` sha256={sha(path)} size={os.path.getsize(path)}\n")
        rec.append("Definitions/constants extracted:\n```\n" + "\n".join(extract_defs(path)) + "\n```\n")
        txt = open(path, errors="replace").read()
        chain = [ln.strip() for ln in txt.splitlines() if any(k in ln for k in ("germ", "zero type", "zero_type", "collapsed"))]
        rec.append("Germ/zero-type/collapsed lines (first 40):\n```\n" + "\n".join(chain[:40]) + "\n```\n")

# S54.1 five-axis source search
s54 = []
for pat in ("**/*s54*", "**/*S54*", "**/rev54*/**/*.py", "**/rev54*/**/*.md"):
    s54 += glob.glob(os.path.join(MATH, "wst-rev13", pat), recursive=True)
s54 = [p for p in s54 if os.path.isfile(p)][:40]
rec.append(f"\n## S54-related files under wst-rev13: {len(s54)}\n")
for p in s54: rec.append(f"- `{p}` sha256={sha(p)}\n")
hits = []
for p in glob.glob(os.path.join(MATH, "wst-rev13", "**", "*.py"), recursive=True) + \
         glob.glob(os.path.join(MATH, "wst-rev13", "**", "*.md"), recursive=True):
    try: t = open(p, errors="replace").read()
    except Exception: continue
    if "S54.1" in t or "five-axis" in t or "five axis" in t:
        for ln in t.splitlines():
            if "S54.1" in ln or "five" in ln.lower():
                hits.append(f"{p}: {ln.strip()[:200]}")
        if len(hits) > 60: break
rec.append("\nS54.1 / five-axis mention lines (first 60):\n```\n" + "\n".join(hits[:60]) + "\n```\n")

# memory-stack duo module definitions (names only, first 25 modules)
msmods = re.findall(r"`([^`]*wst-memory-stack[^`]*\.py)`", inv)
rec.append(f"\n## wst-memory-stack hashed modules in inventory: {len(msmods)}\n")
for p in msmods[:25]:
    if os.path.exists(p):
        defs = extract_defs(p, limit=30)
        rec.append(f"\n### `{p}`\n```\n" + "\n".join(defs) + "\n```\n")

rec.append("""
## Adoption decisions (this lab, pending deeper S54.1 reading)
- The lab ADOPTS the anchor chain as upstream-stated: same germ => same zero
  type => same collapsed value, neither implication reversing; dimensional
  analogue (same state => same witnessed projection => same numerical
  projection) is INVESTIGATED, not assumed.
- The directive's proposed classification list is NOT adopted wholesale.
  Terms are provisionally sorted: (i) candidate algebraic/typed outcomes
  (AdditiveIdentity, MultiplicativeAnnihilation, ExactCancellation,
  ProjectedOut, Empty); (ii) epistemic/observational metadata
  (Unobserved, Unknown, Undefined, BelowResolution, NoObservedEvents);
  (iii) information-status metadata (InformationDiscarded/Preserved/
  Recoverable/Irrecoverable); (iv) dynamical status (Terminal, Recurrent,
  Realized, Inadmissible). Final reconciliation requires the S54.1 five-axis
  source text; if it is not locatable in-tree, that is recorded as
  UNRESOLVED, not papered over.
- Classification of this document: computationally verified within stated
  bounds (extractions are verbatim line pulls with hashes above).
""")
w("references/DUO-RECONCILIATION.md", "".join(rec))

# ---------- C/D: exact rational reference implementation ----------
SRC = r'''"""Exact rational matrix / projection reference implementation (DUO Lab).
Conventional framework FIRST as correctness oracle. All arithmetic exact via
fractions.Fraction. Floats appear only where a function name says so."""
from fractions import Fraction
from math import gcd

def F(x): return Fraction(x)

class Mat:
    """Dense exact rational matrix, rows x cols."""
    def __init__(self, rows):
        self.a = [[Fraction(v) for v in row] for row in rows]
        self.r = len(self.a); self.c = len(self.a[0]) if self.r else 0
        assert all(len(row) == self.c for row in self.a)
    @staticmethod
    def zero(r, c): return Mat([[0]*c for _ in range(r)])
    @staticmethod
    def eye(n): return Mat([[1 if i == j else 0 for j in range(n)] for i in range(n)])
    @staticmethod
    def coord_delete(n, keep):
        """Coordinate projection R^n -> R^len(keep) keeping listed indices."""
        return Mat([[1 if j == keep[i] else 0 for j in range(n)] for i in range(len(keep))])
    def __eq__(self, o): return isinstance(o, Mat) and self.a == o.a
    def __repr__(self): return f"Mat({self.a})"
    def T(self): return Mat([[self.a[i][j] for i in range(self.r)] for j in range(self.c)])
    def __matmul__(self, o):
        assert self.c == o.r
        return Mat([[sum(self.a[i][k]*o.a[k][j] for k in range(self.c)) for j in range(o.c)] for i in range(self.r)])
    def apply(self, v):
        assert len(v) == self.c
        return tuple(sum(self.a[i][k]*Fraction(v[k]) for k in range(self.c)) for i in range(self.r))
    def is_idempotent(self): return self.r == self.c and (self @ self) == self
    def rref(self):
        a = [row[:] for row in self.a]; pivots = []; row = 0
        for col in range(self.c):
            piv = next((i for i in range(row, self.r) if a[i][col] != 0), None)
            if piv is None: continue
            a[row], a[piv] = a[piv], a[row]
            pv = a[row][col]; a[row] = [x / pv for x in a[row]]
            for i in range(self.r):
                if i != row and a[i][col] != 0:
                    f = a[i][col]; a[i] = [x - f*y for x, y in zip(a[i], a[row])]
            pivots.append(col); row += 1
            if row == self.r: break
        return Mat(a), pivots
    def rank(self): return len(self.rref()[1])
    def nullity(self): return self.c - self.rank()
    def kernel_basis(self):
        R, pivots = self.rref(); free = [j for j in range(self.c) if j not in pivots]
        basis = []
        for fcol in free:
            v = [Fraction(0)]*self.c; v[fcol] = Fraction(1)
            for i, pcol in enumerate(pivots): v[pcol] = -R.a[i][fcol]
            basis.append(tuple(v))
        return basis
    def solve(self, b):
        """One exact solution of A x = b, or None if inconsistent."""
        aug = Mat([row[:] + [Fraction(b[i])] for i, row in enumerate(self.a)])
        R, pivots = aug.rref()
        for i in range(self.r):
            if all(R.a[i][j] == 0 for j in range(self.c)) and R.a[i][self.c] != 0: return None
        x = [Fraction(0)]*self.c
        for i, pcol in enumerate(pivots):
            if pcol < self.c: x[pcol] = R.a[i][self.c]
        return tuple(x)

def stack(*mats):
    rows = []
    for m in mats: rows += [row[:] for row in m.a]
    return Mat(rows)

def observability(A, P, k):
    """O_k = [P; PA; ...; PA^{k-1}] for x' = A x, y = P x."""
    blocks, cur = [], Mat.eye(A.c)
    for _ in range(k):
        blocks.append(P @ cur); cur = A @ cur
    return stack(*blocks)

def d_unresolved(A, P, k):
    return A.c - observability(A, P, k).rank()

def fibre_finite(P, domain):
    """Group a finite domain (iterable of tuples) by P(x). Returns dict y -> [x]."""
    out = {}
    for x in domain: out.setdefault(P.apply(x), []).append(tuple(Fraction(v) for v in x))
    return out

def witnessed(P, W, x):
    """P_w(x) = (P(x), W(x)); W is a Mat or callable."""
    wv = W.apply(x) if isinstance(W, Mat) else W(x)
    return (P.apply(x), wv)

def refined_fibre(P, W, domain, y, w):
    return [x for x in domain if P.apply(x) == y and (W.apply(x) if isinstance(W, Mat) else W(x)) == w]

def min_witness_bits_finite(P, domain):
    """ceil(log2(max fibre cardinality)); 0 when all fibres are singletons."""
    fib = fibre_finite(P, domain)
    m = max((len(v) for v in fib.values()), default=1)
    bits = 0
    while (1 << bits) < m: bits += 1
    return bits

def supplementary_needed(P):
    """n - rank(P): min supplementary independent scalar linear measurements
    for arbitrary states (linear bound, directive s.7)."""
    return P.c - P.rank()
'''
w("src/exact_matrix.py", SRC)
w("src/__init__.py", "")

TEST = r'''import sys, itertools
sys.path.insert(0, "src")
from fractions import Fraction
from exact_matrix import Mat, stack, observability, d_unresolved, fibre_finite, \
    witnessed, refined_fibre, min_witness_bits_finite, supplementary_needed

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

PAIRS = [(2,1),(3,2),(4,3),(4,2),(5,4),(5,3),(5,2),(6,4),(6,3),(6,2),
         (8,4),(10,4),(11,4),(12,4),(16,3),(32,3),(256,3),(1024,3)]
for (n, m) in PAIRS:
    P = Mat.coord_delete(n, list(range(m)))
    check(f"rank-nullity {n}->{m}", P.rank() == m and P.nullity() == n - m
          and supplementary_needed(P) == n - m)
    # complementary-subspace reconstruction: witness = deleted coordinates
    W = Mat.coord_delete(n, list(range(m, n)))
    x = tuple(Fraction(i + 1, i + 2) for i in range(n))
    y, wv = witnessed(P, W, x)
    rec = [None]*n
    for i, v in zip(range(m), y): rec[i] = v
    for i, v in zip(range(m, n), wv): rec[i] = v
    check(f"lossless complementary reconstruction {n}->{m}", tuple(rec) == x)

# idempotent endomorphism vs dimension-reducing map (distinct notions)
Q = Mat([[1, 0], [0, 0]])
check("idempotent endomorphism P^2=P (no dim reduction)", Q.is_idempotent() and Q.r == Q.c)
P21 = Mat.coord_delete(2, [0])
check("dimension-reducing map is not square/idempotent", P21.r != P21.c)

# fibres: 5D->3D-style collision on a finite domain, separating/insufficient witnesses
dom = list(itertools.product([0, 1], repeat=3))
P = Mat.coord_delete(3, [0, 1])
fib = fibre_finite(P, dom)
check("finite fibres partition domain", sum(len(v) for v in fib.values()) == 8 and len(fib) == 4)
check("min witness bits = ceil(log2 max fibre) = 1", min_witness_bits_finite(P, dom) == 1)
Wgood = Mat.coord_delete(3, [2]); Wbad = Mat([[0, 0, 0]])
x0, x1 = (0, 0, 0), (0, 0, 1)
check("collision: distinct states, same projection", x0 != x1 and P.apply(x0) == P.apply(x1))
check("separating witness distinguishes", witnessed(P, Wgood, x0) != witnessed(P, Wgood, x1))
check("insufficient witness does not", witnessed(P, Wbad, x0) == witnessed(P, Wbad, x1))
rf = refined_fibre(P, Wgood, dom, P.apply(x0), Wgood.apply(x0))
check("refined fibre subset + singleton here", set(rf) <= set(fib[P.apply(x0)]) and len(rf) == 1)

# temporal observability: rotation-like A on R^2, P = first coordinate
A = Mat([[0, -1], [1, 0]]); P1 = Mat.coord_delete(2, [0])
check("D_unresolved k=1 is 1", d_unresolved(A, P1, 1) == 1)
check("D_unresolved k=2 is 0 (full rank)", d_unresolved(A, P1, 2) == 0)
# degenerate: A = identity, same P -> never observes second coordinate
check("degenerate sampling counterexample: D_unresolved stays 1",
      d_unresolved(Mat.eye(2), P1, 5) == 1)

print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''
w("tests/test_reference.py", TEST)

r = subprocess.run(["python3", "tests/test_reference.py"], cwd=LAB,
                   capture_output=True, text=True)
w("results/step2_test_output.txt", r.stdout + r.stderr)
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
receipt = {"step": "step2-B+C/D", "test_rc": r.returncode,
           "test_lines": len(r.stdout.splitlines()), "math_du_mb": int(du),
           "successor": successor, "rev50": rev50, "s54_files": len(s54),
           "s54_hits": len(hits)}
w("results/step2_receipt.json", json.dumps(receipt, indent=2))
w("STATE.md", f"""# STATE — DUO Projection Lab

Updated 2026-12-20 (run 2, PCT).

- Bootstrap A: COMPLETE (run 1).
- Bootstrap B: evidence pass COMPLETE — references/DUO-RECONCILIATION.md
  (successor designated: {successor}; rev50pkg: {rev50}; S54-related files
  found: {len(s54)}, mention lines: {len(hits)}). Classification-list
  adoption remains provisional until the S54.1 five-axis source text is read
  in full — recorded UNRESOLVED, not assumed.
- Bootstrap C/D: exact rational reference implementation landed
  (src/exact_matrix.py: Mat with exact RREF/rank/kernel/solve, coordinate
  projections, idempotence check, observability stack O_k, D_unresolved,
  finite fibres, witnessed projections, refined fibres, finite min-witness
  bits, supplementary-measurement bound) with tests/test_reference.py
  covering all 18 mandated dimension pairs (rank-nullity + complementary
  lossless reconstruction), fibre partition, separating vs insufficient
  witnesses, temporal recovery and the degenerate-sampling counterexample.
  Test exit code: {r.returncode} (full output: results/step2_test_output.txt).
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: E Lean 001-003; F 12 mandatory examples; G white paper skeleton.
- Classification: computationally verified within stated bounds (test rc above).
""")
print(json.dumps(receipt))
