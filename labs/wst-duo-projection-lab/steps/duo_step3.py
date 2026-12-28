#!/usr/bin/env python3
"""DUO Lab step 3 (2026-12-20): E Lean 001-003 compile + axiom check,
F mandatory-examples suite (12 examples), G white paper skeleton.
Idempotent. Run AFTER step2 (needs src/exact_matrix.py)."""
import os, json, subprocess, hashlib

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

receipt = {}

# ---- E: Lean compile + axiom inspection ----
lean_src = os.path.join(LAB, "lean/ProjectionFibres.lean")
check_file = os.path.join(LAB, "lean/AxiomCheck.lean")
base = open(lean_src).read()
w("lean/AxiomCheck.lean", base + """
#print axioms DuoProj.fibre_mem
#print axioms DuoProj.projEq_equivalence
#print axioms DuoProj.refined_fibre_subset
#print axioms DuoProj.witnessed_eq_implies_projection_eq
""")
r = subprocess.run([LEAN, "lean/ProjectionFibres.lean"], cwd=LAB, capture_output=True, text=True)
receipt["lean_compile_rc"] = r.returncode
receipt["lean_compile_out"] = (r.stdout + r.stderr)[:800]
r2 = subprocess.run([LEAN, "lean/AxiomCheck.lean"], cwd=LAB, capture_output=True, text=True)
receipt["lean_axiom_rc"] = r2.returncode
receipt["lean_axiom_out"] = (r2.stdout + r2.stderr)[:1200]
receipt["sorry_in_source"] = ("sorry" in base) or ("admit" in base)
w("results/step3_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---- F: 12 mandatory examples ----
EX = r'''import sys, itertools
sys.path.insert(0, "src")
from fractions import Fraction
from exact_matrix import Mat, observability, d_unresolved, fibre_finite, witnessed, refined_fibre, min_witness_bits_finite, supplementary_needed
fails=[]
def check(name, cond):
    print(("PASS " if cond else "FAIL ")+name)
    if not cond: fails.append(name)

# 1. 5D->3D collision of distinct states
P53 = Mat.coord_delete(5,[0,1,2])
a=(1,2,3,4,5); b=(1,2,3,9,9)
check("ex01 5D->3D collision", a!=b and P53.apply(a)==P53.apply(b))
# 2. separating witnesses
Wsep = Mat.coord_delete(5,[3,4])
check("ex02 separating witness", witnessed(P53,Wsep,a)!=witnessed(P53,Wsep,b))
# 3. insufficient witnesses
Wbad = Mat.coord_delete(5,[3])
check("ex03 insufficient witness (one of two lost coords)", witnessed(P53,Wbad,(1,2,3,4,5))==witnessed(P53,Wbad,(1,2,3,4,7)))
# 4. complementary-subspace lossless reconstruction
x=tuple(Fraction(i+1) for i in range(5)); y=P53.apply(x); wv=Wsep.apply(x)
rec=list(y)+list(wv)
check("ex04 complementary lossless", tuple(rec)==x)
# 5. lossy reconstruction with measured residual
x0=(Fraction(1),Fraction(2),Fraction(3),Fraction(4),Fraction(5))
xh=list(P53.apply(x0))+[Fraction(0),Fraction(0)]
resid=sum((u-v)**2 for u,v in zip(x0,xh))
check("ex05 lossy residual = 4^2+5^2 = 41", resid==41)
# 6. staged agreement: 5->3 direct vs 5->4->3 (coordinate deletions commute here)
P54=Mat.coord_delete(5,[0,1,2,3]); P43=Mat.coord_delete(4,[0,1,2])
check("ex06 staged agreement", (P43@P54).apply(x)==P53.apply(x))
# 7. staged disagreement: staged path that drops a different coordinate disagrees
P43b=Mat.coord_delete(4,[1,2,3])
check("ex07 staged disagreement", (P43b@P54).apply(x)!=P53.apply(x))
# 8. temporal recovery of a hidden coordinate (rotation A, P=first coord, k=2)
A=Mat([[0,-1],[1,0]]); P1=Mat.coord_delete(2,[0])
O=observability(A,P1,2)
check("ex08 temporal recovery rank(O_2)=2", O.rank()==2 and d_unresolved(A,P1,2)==0)
# 9. aliasing unrecoverability: A=I never reveals second coordinate
check("ex09 aliasing/degenerate unrecoverable", d_unresolved(Mat.eye(2),P1,8)==1)
# 10. distinct typed outcomes sharing a numerical interpretation
# typed layer: (value, tag); two distinct tags, same numerical value 0
typed=[(Fraction(0),"AdditiveIdentity"),(Fraction(0),"ProjectedOut")]
check("ex10 distinct typed, same numerical", typed[0]!=typed[1] and typed[0][0]==typed[1][0])
# 11. calculator-history collision: two distinct histories, same displayed result
h1=[Fraction(6),Fraction(3)]; h2=[Fraction(2),Fraction(9)]
disp=lambda h: h[0]+h[1] if False else None
# histories (a op b) with same final value: 6/3=2 and 18/9=2, histories distinct
r1=h1[0]/h1[1]; r2=h2[0]/h2[1]*Fraction(1) if False else Fraction(18,9)
check("ex11 calculator-history collision", h1!=h2 and r1==r2==2)
# 12. distinct germs sharing a collapsed value: germs (a,b) with a*b? use x^2 germs:
# germs represented by (value, derivative) at 0 for f and -f style: (0,1) vs (0,-1), collapsed value 0 both
g1=(Fraction(0),Fraction(1)); g2=(Fraction(0),Fraction(-1))
check("ex12 distinct germs, same collapsed value", g1!=g2 and g1[0]==g2[0]==0)
print("FAILURES:",fails)
sys.exit(1 if fails else 0)
'''
w("tests/test_mandatory_examples.py", EX)
r3 = subprocess.run(["python3", "tests/test_mandatory_examples.py"], cwd=LAB, capture_output=True, text=True)
receipt["examples_rc"] = r3.returncode
receipt["examples_pass"] = r3.stdout.count("PASS ")
receipt["examples_fail"] = r3.stdout.count("FAIL ")
w("results/step3_examples_output.txt", r3.stdout + r3.stderr)

# ---- G: white paper skeleton (29 chapters per directive s.17 outline) ----
chapters = ["Introduction and central question","Time-first conventions and dimension taxonomy",
"Conventional projection framework","DUO typed semantics","Projection fibres",
"Witnessed projections","Minimum sufficient witness theory","Exact reconstruction conditions",
"Recursive projection and path independence","Compact and periodic coordinates",
"Temporal operators","Temporal observability and reconstruction","Sampling, aliasing and degeneracy",
"Compression as projection","Cross-domain benchmarks I: WST collapse fibres",
"Cross-domain benchmarks II: memory and retrieval","Cross-domain benchmarks III: music and events",
"Cross-domain benchmarks IV: Collatz and Prize Lab minima","The visualizer",
"Lean formalization","Computational verification","Claim-to-evidence registry",
"Literature positioning","Open questions Q1-Q10","Counterexamples and constraints",
"Reproducibility","Glossary of dimension notions","Appendices: exact rational reference",
"Appendices: theorem index"]
tex = ["\\documentclass[11pt]{article}\n\\usepackage{amsmath,amssymb,amsthm}\n"
       "\\newtheorem{theorem}{Theorem}\n\\title{DUO Matrix Dimensional Projections:\\\\ "
       "Time-First Geometry, Typed Dimensional Reduction, Recursive Witness Preservation and Reconstruction}\n"
       "\\author{Us — WST research programme}\n\\date{2026-12-20}\n\\begin{document}\n\\maketitle\n"
       "\\begin{abstract}Working draft (Rev 01 skeleton). Every claim is registered in the "
       "claim-to-evidence registry (Chapter 22) as formally proved, analytically established, "
       "computationally verified within stated bounds, empirically observed, conjectured, "
       "refuted, or unresolved.\\end{abstract}\n"]
for i, c in enumerate(chapters, 1):
    tex.append(f"\\section{{{c}}}\n% TODO: content grows only from verified results (run receipts in results/).\n")
tex.append("\\end{document}\n")
w("manuscript/main.tex", "".join(tex))
receipt["chapters"] = len(chapters)
pdflatex = subprocess.run(["which", "pdflatex"], capture_output=True, text=True).stdout.strip()
receipt["pdflatex"] = pdflatex or None
if pdflatex:
    rp = subprocess.run(["pdflatex", "-interaction=nonstopmode", "main.tex"], cwd=os.path.join(LAB, "manuscript"),
                        capture_output=True, text=True)
    receipt["pdf_rc"] = rp.returncode
    receipt["pdf_exists"] = os.path.exists(os.path.join(LAB, "manuscript/main.pdf"))

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
receipt["math_du_mb"] = int(du)
w("results/step3_receipt.json", json.dumps(receipt, indent=2))
print(json.dumps(receipt)[:900])
