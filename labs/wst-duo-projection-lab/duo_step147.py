import json, subprocess, sys, os, hashlib, shutil, tempfile
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
ENGINE = '"""Exact rational matrix / projection reference implementation (DUO Lab).\nConventional framework FIRST as correctness oracle. All arithmetic exact via\nfractions.Fraction. Floats appear only where a function name says so."""\nfrom fractions import Fraction\nfrom math import gcd\n\ndef F(x): return Fraction(x)\n\nclass Mat:\n    """Dense exact rational matrix, rows x cols.\n\n    DIMENSION-PRESERVING (repair of 2026-12-21, adopted-directive item 1):\n    domain/codomain dimensions are carried EXPLICITLY via ncols and are\n    independent of stored entries, so a zero-row matrix keeps its column\n    count: Mat.zero(0,3) is 0x3, the zero map R^3 -> R^0 has nullity 3,\n    and the empty observability stack of a 3-dimensional system is 0x3,\n    distinct from the 0x0 system. (Reviewer regression table, permanent:\n    tests/test_dimension_repair.py.)"""\n    def __init__(self, rows, ncols=None):\n        self.a = [[Fraction(v) for v in row] for row in rows]\n        self.r = len(self.a)\n        if ncols is not None:\n            self.c = ncols\n        else:\n            self.c = len(self.a[0]) if self.r else 0\n        assert all(len(row) == self.c for row in self.a)\n    @property\n    def shape(self): return (self.r, self.c)\n    @staticmethod\n    def zero(r, c): return Mat([[0]*c for _ in range(r)], ncols=c)\n    @staticmethod\n    def eye(n): return Mat([[1 if i == j else 0 for j in range(n)] for i in range(n)])\n    @staticmethod\n    def coord_delete(n, keep):\n        """Coordinate projection R^n -> R^len(keep) keeping listed indices."""\n        return Mat([[1 if j == keep[i] else 0 for j in range(n)] for i in range(len(keep))], ncols=n)\n    def __eq__(self, o):\n        return isinstance(o, Mat) and self.r == o.r and self.c == o.c and self.a == o.a\n    def __repr__(self): return f"Mat({self.a})"\n    def T(self): return Mat([[self.a[i][j] for i in range(self.r)] for j in range(self.c)], ncols=self.r)\n    def __matmul__(self, o):\n        assert self.c == o.r\n        return Mat([[sum(self.a[i][k]*o.a[k][j] for k in range(self.c)) for j in range(o.c)] for i in range(self.r)], ncols=o.c)\n    def apply(self, v):\n        assert len(v) == self.c\n        return tuple(sum(self.a[i][k]*Fraction(v[k]) for k in range(self.c)) for i in range(self.r))\n    def is_idempotent(self): return self.r == self.c and (self @ self) == self\n    def rref(self):\n        a = [row[:] for row in self.a]; pivots = []; row = 0\n        for col in range(self.c):\n            piv = next((i for i in range(row, self.r) if a[i][col] != 0), None)\n            if piv is None: continue\n            a[row], a[piv] = a[piv], a[row]\n            pv = a[row][col]; a[row] = [x / pv for x in a[row]]\n            for i in range(self.r):\n                if i != row and a[i][col] != 0:\n                    f = a[i][col]; a[i] = [x - f*y for x, y in zip(a[i], a[row])]\n            pivots.append(col); row += 1\n            if row == self.r: break\n        return Mat(a, ncols=self.c), pivots\n    def rank(self): return len(self.rref()[1])\n    def nullity(self): return self.c - self.rank()\n    def kernel_basis(self):\n        R, pivots = self.rref(); free = [j for j in range(self.c) if j not in pivots]\n        basis = []\n        for fcol in free:\n            v = [Fraction(0)]*self.c; v[fcol] = Fraction(1)\n            for i, pcol in enumerate(pivots): v[pcol] = -R.a[i][fcol]\n            basis.append(tuple(v))\n        return basis\n    def solve(self, b):\n        """One exact solution of A x = b, or None if inconsistent."""\n        aug = Mat([row[:] + [Fraction(b[i])] for i, row in enumerate(self.a)], ncols=self.c + 1)\n        R, pivots = aug.rref()\n        for i in range(self.r):\n            if all(R.a[i][j] == 0 for j in range(self.c)) and R.a[i][self.c] != 0: return None\n        x = [Fraction(0)]*self.c\n        for i, pcol in enumerate(pivots):\n            if pcol < self.c: x[pcol] = R.a[i][self.c]\n        return tuple(x)\n\ndef stack(*mats):\n    rows = []\n    for m in mats: rows += [row[:] for row in m.a]\n    return Mat(rows, ncols=mats[0].c if mats else 0)\n\ndef observability(A, P, k):\n    """O_k = [P; PA; ...; PA^{k-1}] for x\' = A x, y = P x."""\n    if k == 0: return Mat.zero(0, A.c)\n    blocks, cur = [], Mat.eye(A.c)\n    for _ in range(k):\n        blocks.append(P @ cur); cur = A @ cur\n    return stack(*blocks)\n\ndef d_unresolved(A, P, k):\n    return A.c - observability(A, P, k).rank()\n\ndef fibre_finite(P, domain):\n    """Group a finite domain (iterable of tuples) by P(x). Returns dict y -> [x].\n\n    SET SEMANTICS (adopted-directive item 2, 2026-12-21): the domain is a\n    SET of states - duplicate entries are deduplicated on entry, so\n    [(1,), (1,)] is the one-state domain {(1,)} and costs 0 witness bits\n    under any projection. Call sites that genuinely need instance counts\n    must use fibre_finite_multiset, typed explicitly as a multiset."""\n    out = {}\n    for x in domain:\n        xt = tuple(Fraction(v) for v in x)\n        lst = out.setdefault(P.apply(x), [])\n        if xt not in lst: lst.append(xt)\n    return out\n\ndef fibre_finite_multiset(P, domain):\n    """Multiset variant of fibre_finite: duplicate domain entries are kept\n    as distinct instances. Use ONLY where instance multiplicity is the\n    intended semantics; M(P,X,C) uses the set reading (fibre_finite)."""\n    out = {}\n    for x in domain: out.setdefault(P.apply(x), []).append(tuple(Fraction(v) for v in x))\n    return out\n\ndef witnessed(P, W, x):\n    """P_w(x) = (P(x), W(x)); W is a Mat or callable."""\n    wv = W.apply(x) if isinstance(W, Mat) else W(x)\n    return (P.apply(x), wv)\n\ndef refined_fibre(P, W, domain, y, w):\n    return [x for x in domain if P.apply(x) == y and (W.apply(x) if isinstance(W, Mat) else W(x)) == w]\n\ndef min_witness_bits_finite(P, domain):\n    """ceil(log2(max fibre cardinality)); 0 when all fibres are singletons."""\n    fib = fibre_finite(P, domain)\n    m = max((len(v) for v in fib.values()), default=1)\n    bits = 0\n    while (1 << bits) < m: bits += 1\n    return bits\n\ndef supplementary_needed(P):\n    """n - rank(P): min supplementary independent scalar linear measurements\n    for arbitrary states (linear bound, directive s.7)."""\n    return P.c - P.rank()\n'
CARDTEST = 'import sys\nsys.path.insert(0, "src")\nfrom exact_matrix import Mat, fibre_finite, fibre_finite_multiset, min_witness_bits_finite\n\nfails = []\ndef check(name, cond):\n    print(("PASS " if cond else "FAIL ") + name)\n    if not cond: fails.append(name)\n\nCONST = Mat([[0], [0]])  # not used for 1-dim domain below\nPconst = Mat.zero(1, 1)  # constant (zero) projection R^1 -> R^1\nPid = Mat.eye(1)\ndom_dup = [(1,), (1,)]\ncheck("[(1,),(1,)] under constant projection costs 0 bits",\n      min_witness_bits_finite(Pconst, dom_dup) == 0)\ncheck("[(1,),(1,)] under identity costs 0 bits",\n      min_witness_bits_finite(Pid, dom_dup) == 0)\ncheck("fibre_finite dedupes: one fibre, one state",\n      fibre_finite(Pconst, dom_dup) == {(0,): [(1,)]})\ncheck("distinct states still counted: [(1,),(2,)] const costs 1 bit",\n      min_witness_bits_finite(Pconst, [(1,), (2,)]) == 1)\ncheck("multiset variant keeps duplicates (explicit typing)",\n      len(fibre_finite_multiset(Pconst, dom_dup)[(0,)]) == 2)\ncheck("duplicates do not inflate larger fibres",\n      min_witness_bits_finite(Pconst, [(1,), (1,), (2,), (2,)]) == 1)\nprint("FAILURES:", fails)\nsys.exit(1 if fails else 0)\n'

def run_suite(cwd, testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=cwd, capture_output=True, text=True, timeout=timeout)
    lines = [l for l in r.stdout.splitlines() if l.startswith(("PASS ", "FAIL "))]
    return {"rc": r.returncode, "pass": sum(1 for l in lines if l.startswith("PASS")),
            "fail": sum(1 for l in lines if l.startswith("FAIL")), "lines": lines}

def dup_probe(cwd):
    code = ("import sys; sys.path.insert(0, 'src')\n"
            "from exact_matrix import Mat, min_witness_bits_finite\n"
            "print(min_witness_bits_finite(Mat.zero(1,1), [(1,),(1,)]))\n")
    r = subprocess.run([sys.executable, "-c", code], cwd=cwd, capture_output=True, text=True)
    return int(r.stdout.strip())

receipt = {"step": 147, "directive_item": "A.2 finite-domain cardinality semantics (set semantics / dedupe)"}
tmp = tempfile.mkdtemp(prefix="duo147_")
os.makedirs(tmp + "/src"); os.makedirs(tmp + "/tests")
for f in ("src/exact_matrix.py", "tests/test_reference.py", "tests/test_dimension_repair.py"):
    shutil.copy(LAB + "/" + f, tmp + "/" + f)
receipt["engine_before_sha256"] = hashlib.sha256(open(tmp + "/src/exact_matrix.py","rb").read()).hexdigest()
receipt["dup_bits_before"] = dup_probe(tmp)
base_ref = run_suite(tmp, "tests/test_reference.py")
base_dim = run_suite(tmp, "tests/test_dimension_repair.py")
open(LAB + "/src/exact_matrix.py", "w").write(ENGINE)
open(LAB + "/tests/test_cardinality_semantics.py", "w").write(CARDTEST)
receipt["engine_after_sha256"] = hashlib.sha256(ENGINE.encode()).hexdigest()
receipt["dup_bits_after"] = dup_probe(LAB)
post_ref = run_suite(LAB, "tests/test_reference.py")
post_dim = run_suite(LAB, "tests/test_dimension_repair.py")
card = run_suite(LAB, "tests/test_cardinality_semantics.py")
receipt["test_reference"] = {"before": {k: base_ref[k] for k in ("rc","pass","fail")}, "after": {k: post_ref[k] for k in ("rc","pass","fail")}}
receipt["dimension_repair"] = {"before": {k: base_dim[k] for k in ("rc","pass","fail")}, "after": {k: post_dim[k] for k in ("rc","pass","fail")}}
receipt["cardinality_tests"] = {k: card[k] for k in ("rc","pass","fail")}
changed = [l for l in post_ref["lines"] if l not in base_ref["lines"]] + [l for l in base_ref["lines"] if l not in post_ref["lines"]]
receipt["changed_results_vs_baseline"] = changed
receipt["repair_ok"] = (post_ref["rc"] == 0 and post_dim["rc"] == 0 and card["rc"] == 0 and not changed
                        and receipt["dup_bits_before"] == 1 and receipt["dup_bits_after"] == 0)
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"
st = open(sp).read()
st = st.replace("item 2 OPEN", "item 2 CLOSED Rev 144", 1)
entry = ("\n## Rev 144 - step 147: finite-domain cardinality semantics (adopted-directive A.2)\n"
         "- src/exact_matrix.py: fibre_finite now has SET semantics - the domain is deduplicated on entry "
         "(M(P,X,C) reads domains as sets of states); fibre_finite_multiset added as the explicitly-typed "
         "multiset variant for call sites that need instance counts. Engine sha256 before " + receipt["engine_before_sha256"][:16] + "..., after " + receipt["engine_after_sha256"][:16] + "... .\n"
         "- Behaviour change (intended, recorded): min_witness_bits_finite of [(1,),(1,)] under the constant projection: "
         + str(receipt["dup_bits_before"]) + " bit (multiset counting) -> " + str(receipt["dup_bits_after"]) + " bits (set semantics).\n"
         "- Permanent regressions tests/test_cardinality_semantics.py: " + str(card["pass"]) + " PASS / " + str(card["fail"]) + " FAIL, rc " + str(card["rc"]) + ". "
         "Suites re-run: test_reference " + str(base_ref["pass"]) + "->" + str(post_ref["pass"]) + " PASS (changed results: " + (json.dumps(changed) if changed else "NONE") + "); "
         "test_dimension_repair " + str(base_dim["pass"]) + "->" + str(post_dim["pass"]) + " PASS.\n"
         "- Verdict: ANCHORED - named gap measurably closed (directive A.2 / review 4.2 defect repaired, criterion (c)); serves M(P,X,C) finite-domain bound. Classification: computationally verified within stated bounds.\n"
         "- Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). S54.1 still UNRESOLVED. Next: directive A.3 verified RREF<->rank bridge (counterexamples A/B as regressions; temporal claims scoped to the abstract stack model until it closes).\n")
if "## Rev 144" not in st:
    st += entry
open(sp, "w").write(st)
receipt["state_rev144"] = "## Rev 144" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step147_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("dup_bits_before","dup_bits_after","test_reference","dimension_repair","cardinality_tests","changed_results_vs_baseline","repair_ok","state_rev144","math_du_mb")}))
print("STEP147_DONE")
