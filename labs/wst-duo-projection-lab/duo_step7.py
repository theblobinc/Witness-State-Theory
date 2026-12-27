#!/usr/bin/env python3
"""DUO Lab step 7 (2026-12-20): dimensional Lean 009-010 (decoder =>
injectivity; time-preserving projections), Lie Lean WL007-WL008
(mod-p compatibility + DUO Mod p+1 decomposition for p in {2,3,5} via
omega with literal moduli; general-p recorded as scope, not claimed),
Lie chapter draft (P6). Idempotent. Core Lean 4.35.0, no sorry/admit."""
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

# ---------- Dimensional Lean 009-010 ----------
ADD = r'''
/-- Theorem 009 (decoder implies injectivity): if a decoder `D` exactly
reconstructs every state from its witnessed projection, then the
witnessed projection is injective. (The converse — injectivity gives a
decoder — needs choice on general types and is NOT claimed here.) -/
theorem decoder_implies_injective {α : Type u} {β : Type v} {γ : Type w}
    (P : α → β) (W : α → γ) (D : β × γ → α)
    (hD : ∀ x, D (Witnessed P W x) = x) :
    ∀ a b : α, Witnessed P W a = Witnessed P W b → a = b := by
  intro a b h
  have h2 := congrArg D h
  rw [hD a, hD b] at h2
  exact h2

/-- Time-preserving projection on a time-first state `(t, x)`: the time
component is carried through untouched, only the spatial/latent part is
projected. -/
def TimeProj {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) : α × γ :=
  (s.1, p s.2)

/-- Theorem 010a: a time-preserving projection preserves the time
component exactly. -/
theorem time_proj_preserves_time {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) : (TimeProj p s).1 = s.1 :=
  rfl

/-- Theorem 010b: time-preserving projections compose, and the
composition is the time-preserving projection of the composed spatial
map. -/
theorem time_proj_comp {α : Type u} {β : Type v} {γ : Type w} {δ : Type w}
    (p : β → γ) (q : γ → δ) (s : α × β) :
    TimeProj q (TimeProj p s) = TimeProj (q ∘ p) s :=
  rfl

/-- Theorem 010c: membership in a time-preserving fibre fixes the time
coordinate: if `TimeProj p s = (t, y)` then `s.1 = t`. -/
theorem time_proj_fibre_time {α : Type u} {β : Type v} {γ : Type w}
    (p : β → γ) (s : α × β) (t : α) (y : γ)
    (h : TimeProj p s = (t, y)) : s.1 = t :=
  congrArg Prod.fst h
'''
src = rd("lean/ProjectionFibres.lean")
if "decoder_implies_injective" not in src:
    src = src.replace("\nend DuoProj", ADD + "\nend DuoProj")
    w("lean/ProjectionFibres.lean", src)
base = rd("lean/ProjectionFibres.lean")
chk = base + """
#print axioms DuoProj.decoder_implies_injective
#print axioms DuoProj.time_proj_preserves_time
#print axioms DuoProj.time_proj_comp
#print axioms DuoProj.time_proj_fibre_time
"""
w("lean/AxiomCheck4.lean", chk)
r = subprocess.run([LEAN, "lean/ProjectionFibres.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_lean_rc"] = r.returncode; R["dim_lean_out"] = (r.stdout + r.stderr)[:700]
r2 = subprocess.run([LEAN, "lean/AxiomCheck4.lean"], cwd=LAB, capture_output=True, text=True)
R["dim_axiom_rc"] = r2.returncode; R["dim_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["dim_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", base))
w("results/step7_dim_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---------- Lie Lean WL007-WL008 (append to Foundations.lean) ----------
WL = r'''
/- WL007-WL008 appended 2026-12-20 (step 7). Scope honesty: the mod-p
compatibility and DUO decomposition results below are proved for the
literal moduli p in {2,3,5}, where core Lean's `omega` discharges the
division/modulo arithmetic. The general-p statements need div/mod
lemmas beyond what omega handles with a variable modulus; they are
recorded in STATE.md as targets, NOT claimed here. The Python
implementation (duo_coefficients.py) verifies the general pattern
computationally for p in {2,3,5,7,11}, N < 500 (step 5). -/

/-- WL007a: reduction mod 2 is compatible with addition. -/
theorem wl007_mod2_add : ∀ a b : Nat, (a % 2 + b % 2) % 2 = (a + b) % 2 := by
  intro a b; omega

/-- WL007b: reduction mod 3 is compatible with addition. -/
theorem wl007_mod3_add : ∀ a b : Nat, (a % 3 + b % 3) % 3 = (a + b) % 3 := by
  intro a b; omega

/-- WL007c: reduction mod 5 is compatible with addition. -/
theorem wl007_mod5_add : ∀ a b : Nat, (a % 5 + b % 5) % 5 = (a + b) % 5 := by
  intro a b; omega

/-- WL007d: reduction is idempotent (mod 2 instance). -/
theorem wl007_mod2_idem : ∀ a : Nat, (a % 2) % 2 = a % 2 := by
  intro a; omega

/-- WL008a: DUO Mod 3 decomposition (p = 2): every N ≥ 1 is
N = c*2 + r with 1 ≤ r ≤ 2. -/
theorem wl008_duo_decomp_p2 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 2 + r ∧ 1 ≤ r ∧ r ≤ 2 :=
  fun N hN => ⟨(N - 1) / 2, N - ((N - 1) / 2) * 2, by omega⟩

/-- WL008b: DUO Mod 4 decomposition (p = 3). -/
theorem wl008_duo_decomp_p3 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 3 + r ∧ 1 ≤ r ∧ r ≤ 3 :=
  fun N hN => ⟨(N - 1) / 3, N - ((N - 1) / 3) * 3, by omega⟩

/-- WL008c: DUO Mod 6 decomposition (p = 5). -/
theorem wl008_duo_decomp_p5 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 5 + r ∧ 1 ≤ r ∧ r ≤ 5 :=
  fun N hN => ⟨(N - 1) / 5, N - ((N - 1) / 5) * 5, by omega⟩

/-- WL008d: DUO decomposition is unique (p = 2): the cycle count and the
residue in 1..2 are determined by N. -/
theorem wl008_duo_unique_p2 : ∀ c r c' r' : Nat,
    1 ≤ r → r ≤ 2 → 1 ≤ r' → r' ≤ 2 →
    c * 2 + r = c' * 2 + r' → r = r' ∧ c = c' := by
  intro c r c' r' h1 h2 h3 h4 h; omega
'''
fsrc = rd("lean/WitnessedLie/Foundations.lean")
if "wl007_mod2_add" not in fsrc:
    # Foundations.lean ends with `end WitnessedLie` if namespaced; append
    # before it when present, else at end of file.
    if "\nend WitnessedLie" in fsrc:
        fsrc = fsrc.replace("\nend WitnessedLie", WL + "\nend WitnessedLie")
    else:
        fsrc = fsrc.rstrip() + "\n" + WL
    w("lean/WitnessedLie/Foundations.lean", fsrc)
fbase = rd("lean/WitnessedLie/Foundations.lean")
fchk = fbase + """
#print axioms WitnessedLie.wl007_mod2_add
#print axioms WitnessedLie.wl008_duo_decomp_p2
#print axioms WitnessedLie.wl008_duo_unique_p2
"""
w("lean/WitnessedLie/AxiomCheck3.lean", fchk)
r = subprocess.run([LEAN, "lean/WitnessedLie/Foundations.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_lean_rc"] = r.returncode; R["wl_lean_out"] = (r.stdout + r.stderr)[:900]
r2 = subprocess.run([LEAN, "lean/WitnessedLie/AxiomCheck3.lean"], cwd=LAB, capture_output=True, text=True)
R["wl_axiom_rc"] = r2.returncode; R["wl_axiom_out"] = (r2.stdout + r2.stderr)[:900]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", fbase))
w("results/lie_algebra/step7_wl_lean_output.txt",
  f"compile rc={r.returncode}\n{r.stdout}{r.stderr}\n--- axioms rc={r2.returncode}\n{r2.stdout}{r2.stderr}\n")

# ---------- Lie chapter draft (P6) ----------
CH = r'''\chapter{Witnessed Lie Algebras and Characteristic-Dependent Structural Collapse}
\label{ch:witnessed-lie}

\section{Scope and standing of results}
This chapter extends the witnessed-projection framework to algebraic
quotients: reduction modulo $p$ and quotients $L/I$ are projections in
the sense of this paper, and the chapter studies what they preserve,
what they collapse, and what witnesses recover. Established algebra,
existing Witness State Theory results, new DUO definitions, newly proved
extensions, computational observations, and conjectures are kept
distinct throughout; standard Lie theory is never claimed as a
discovery of this programme.

\section{Brackets over rings: three separate conditions}
Bilinearity, alternation ($[x,x]=0$), and skew-symmetry
($[x,y]=-[y,x]$) are separate conditions. Alternation plus bilinearity
implies skew-symmetry over any commutative ring; skew-symmetry implies
alternation when multiplication by $2$ is injective on the module; the
converse fails in characteristic $2$ (Section~\ref{sec:wl-cex}).
Formalized: WL001, WL002 (Lean, core 4.35.0).

\section{The characteristic-$2$ counterexamples}
\label{sec:wl-cex}
(1) $V$ one-dimensional over $\mathbb{F}_2$, $[x,y]=xy$: bilinear and
skew-symmetric, alternation fails at $x=1$; its Jacobi expression fails
independently (cyclic sum $=xyz$) --- the example refutes
skew~$\Rightarrow$~alternation only. (2) $V$ with basis $e,z$ over
$\mathbb{F}_2$, $[e,e]=z$, all other basis brackets $0$: bilinear,
skew-symmetric, Jacobi holds (every depth-$2$ bracket vanishes), and
alternation fails. Bilinearity $+$ skew $+$ Jacobi do not imply
alternation in characteristic $2$. Formalized: WL003; permanent
regression tests in the computational suite.

\section{The integer $\mathfrak{sl}_2$ reference}
$E,F,H$ standard, commutator bracket: $[H,E]=2E$, $[H,F]=-2F$,
$[E,F]=H$, verified exactly over $\mathbb{Z}$, $\mathbb{Q}$, and
$\mathbb{F}_p$ for $p\in\{2,3,5,7\}$ computationally, and over
$\mathbb{Z}$ in Lean (WL006).

\section{Characteristic collapse at $p=2$}
$-1=1$, $H$ becomes the identity matrix, $2E=-2F=0$; the reduced table
is $[H,E]=0$, $[H,F]=0$, $[E,F]=H$. The reduced algebra has $H$ central
(WL006, Lean) and is isomorphic to the $3$-dimensional Heisenberg
algebra over $\mathbb{F}_2$ (computationally verified; Lean target).
Structural collapse is \emph{not} vector-space dimension reduction: the
reduced algebra keeps $3$ basis dimensions.

\section{Structural invariants across characteristics}
Centre and derived-algebra dimensions, nilpotency class, solvability,
adjoint ranks, centralizers, structure constants, and Killing-form rank
are compared across $p\in\{2,3,5,7,11,13,17,19,23,29,31\}$ in the
structural experiments; exceptional characteristics are analyzed via
ranks, integer minors, and divisibility --- never as universal theorems
from a finite scan.

\section{DUO coefficients and Mod $p{+}1$}
The canonical DUO contract $N=c(M-1)+r$, $1\le r\le M-1$, $c\ge0$
(source: \texttt{DUO\_MATH\_NUMERALS\_V0\_1.md}, hashed in the lab's
source inventory). For mod $p$: $N=cp+r$, $1\le r\le p$,
$\pi_p(N)=r\bmod p$. Decomposition and reconstruction are proved in
Lean for $p\in\{2,3,5\}$ (WL008) and verified computationally in
general; the general-$p$ Lean proof is an open target. The signed
extension \texttt{duo-signed-v0.1} is explicitly versioned, with typed
additive-identity outcomes; the witnessed representation is never
claimed to \emph{be} the field $\mathbb{F}_p$.

\section{Witnessed characteristic projection}
$\Pi_p(n)=(\pi_p(n),W_p(n))$ with witness strengths W0 (residue only),
W1 ($+$ vanishing classification), W2 ($+$ sign and DUO type), W3 ($+$
cycle information sufficient for exact coefficient reconstruction), W4
(full derivation and provenance). Coefficient reconstruction and
derivation reconstruction are different objectives.

\section{Typed vanishing for Lie data}
Classifications are structured, multiply-applicable predicates (never
one forced enumeration): IntrinsicAdditiveIdentity, ExactCancellation,
AlternatingSelfBracket, CommutingPair, StructuralZero,
CharacteristicAnnihilation, ProjectionKernel, TorsionAnnihilation,
CentralElement, DerivedAlgebraCollapse, JacobiCancellation,
JacobiResidualAnnihilation, UnobservedSource, UnknownProvenance,
InadmissibleBracket, UndefinedOperation. Each carries a numerical
interpretation; soundness of asserted classifications is tested.

\section{The witnessed Jacobi identity}
$J(x,y,z)=[x,[y,z]]+[y,[z,x]]+[z,[x,y]]$. For $\mathfrak{sl}_2$,
$J(H,E,F)=0$ with terms $0$, $2H$, $-2H$ recorded individually.

\section{The modified bracket: a residual invisible mod $2$}
The candidate bracket with $[H,E]:=-2E$ (reversed bracket consistently,
others unchanged) has $J_{\mathrm{modified}}(H,E,F)=4H$ over
$\mathbb{Z}$: it violates Jacobi and is therefore a candidate
alternating bilinear algebra, not a Lie algebra. Mod $2$ the two tables
coincide and the reduced residual vanishes; sufficient witnesses keep
the derivations distinguishable. Computationally verified (P4);
projected residual vanishes iff the source residual lies in the
projection kernel, verified on both tables with negative controls.

\section{Preservation versus reflection}
A compatible surjective homomorphism preserves identities; reflection
fails in general (the modified bracket mod $2$ is the running
counterexample). $P(R)=0$ iff $R\in\ker P$. Reflection conditions ---
injectivity on the residual domain, trivial intersection of the kernel
with possible residuals, source magnitude bounds, supplementary
witnesses, multiple independent compatible projections --- are research
targets. IdentityPreserving, IdentityReflecting, WitnessReflecting,
ProjectionFaithful, and StructurallyAmbiguous are defined and their
proved relationships recorded.

\section{Ideals and quotients}
$L/I$ with the ideal condition making the class bracket well-defined;
$P^{-1}(Z(L/I))=\{x\in L:[x,L]\subseteq I\}$; the image of the centre
distinguished from the centre of the quotient; witness classifications
for induced centrality and commutativity.

\section{Minimum Lie witnesses}
Objectives A (full source table), B (Jacobi verdict), C (vanishing
classification), and D (full derivation) have potentially different
minimum costs and are measured separately. No fixed finite bit bound
is asserted for unbounded coefficients.

\section{Structural experiments}
Abelian, $2$-dimensional nonabelian, Heisenberg, $\mathfrak{sl}_2$,
$\mathfrak{sl}_3$, and small graph-defined algebras, reduced at
$p\in\{2,3,5,7,11,13,17,19,23,29,31\}$ with exact finite-field linear
algebra; full invariant, witness-cost, and ambiguity measurements per
reduction; reproducible datasets with independent checks.

\section{Formalization status}
WL001--WL008 as recorded in the lab \texttt{STATE.md} with compilation
receipts and axiom inspection (core Lean 4.35.0, no \texttt{sorry}, no
custom axioms). Imported theorems are distinguished from original
formalizations.

\section{Visualization}
The lab visualizer's Lie mode (source versus projected tables,
characteristic selection, DUO display, centre/derived/kernel
highlighting, Jacobi residual inspection, typed vanishing explanations)
is driven by the same computation engine as the tests.

\section{Open problems}
General-$p$ DUO decomposition in Lean; Heisenberg isomorphism in Lean;
reflection criteria; minimum-witness costs for objectives A--D;
quotient centre preimage in Lean (WL sequence continues).

\section{Claim registry for this chapter}
Alternation/skew criterion: formally proved (WL001--WL002).
Characteristic-$2$ counterexamples: formally proved (WL003) and
computationally verified. $\mathfrak{sl}_2$ relations over
$\mathbb{Z}$: formally proved (WL006). Mod-$2$ collapse and $H$
centrality: formally proved (WL006); Heisenberg isomorphism:
computationally verified, Lean proof open. Modified residual $4H$:
computationally verified, Lean target WL019--WL020. DUO decomposition:
formally proved for $p\in\{2,3,5\}$ (WL008), computationally verified
in general. Everything else in this chapter is analytically
established, empirically observed within stated bounds, or explicitly
conjectured, as marked at each claim.
'''
os.makedirs(os.path.join(LAB, "manuscript/chapters"), exist_ok=True)
w("manuscript/chapters/witnessed_lie_algebras.tex", CH)
R["chapter_bytes"] = len(CH)
# Integration: append \input to main.tex if it has no such line yet.
try:
    main = rd("manuscript/main.tex")
    if "witnessed_lie_algebras" not in main:
        if "\\end{document}" in main:
            main = main.replace("\\end{document}",
                "\\input{chapters/witnessed_lie_algebras}\n\\end{document}")
        else:
            main = main.rstrip() + "\n\\input{chapters/witnessed_lie_algebras}\n"
        w("manuscript/main.tex", main)
        R["main_integration"] = "input line added"
    else:
        R["main_integration"] = "already present"
except FileNotFoundError:
    R["main_integration"] = "main.tex absent"
# Compile the full paper if pdflatex is available.
r = subprocess.run(["bash", "-lc",
    "cd manuscript && (pdflatex -interaction=nonstopmode main.tex >/dev/null 2>&1; "
    "pdflatex -interaction=nonstopmode main.tex >/dev/null 2>&1); ls -la main.pdf 2>/dev/null | wc -l"],
    cwd=LAB, capture_output=True, text=True)
R["pdf_ls_lines"] = r.stdout.strip()

# ---------- STATE Rev 04 + CHANGELOG ----------
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 04 — 2026-12-20 ~09:18 PCT (run 7, step 7)
- Dimensional Lean 009-010: decoder_implies_injective (009: an exact
  decoder makes the witnessed projection injective; converse needs
  choice, NOT claimed), TimeProj with time_proj_preserves_time (010a),
  time_proj_comp (010b), time_proj_fibre_time (010c). Compile rc
  {R['dim_lean_rc']}, axiom rc {R['dim_axiom_rc']}, sorry/admit token:
  {R['dim_sorry_token']}. Axiom output: {R['dim_axiom_out'][:300]}
- Lie Lean WL007-WL008 (lean/WitnessedLie/Foundations.lean): WL007
  mod-p addition compatibility + idempotence, WL008 DUO Mod p+1
  decomposition + uniqueness — proved for literal p in {{2,3,5}} via
  omega; general-p is an open Lean target (omega does not discharge
  variable-modulus div/mod), computationally verified in Python for
  p in {{2,3,5,7,11}}. Compile rc {R['wl_lean_rc']}, axiom rc
  {R['wl_axiom_rc']}, sorry/admit token: {R['wl_sorry_token']}.
  Axiom output: {R['wl_axiom_out'][:300]}
- Lie P6: manuscript/chapters/witnessed_lie_algebras.tex drafted
  ({R['chapter_bytes']} bytes, 19 sections incl. claim registry);
  main.tex integration: {R['main_integration']}; main.pdf present
  lines: {R['pdf_ls_lines']}.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Next: dimensional Lean 011+ (finite-domain cardinality bounds),
  WL009+ (Heisenberg isomorphism in Lean), structural experiments
  (P7: invariant table across p). S54.1 still UNRESOLVED.
"""
if "Rev 04" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
cl = rd("CHANGELOG.md")
if "Rev 04" not in cl:
    w("CHANGELOG.md", cl.rstrip() + "\n\n## Rev 04 — 2026-12-20\nDimensional Lean 009-010; Lie Lean WL007-WL008 (p in {2,3,5}); Witnessed Lie Algebras chapter draft integrated (step 7 receipts).\n")
w("results/step7_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])
