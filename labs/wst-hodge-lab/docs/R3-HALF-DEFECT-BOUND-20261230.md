# R3 half-defect bound — statement, reduction, attack, and what remains

Hodge lab, Dec 30, 2026. Research record for the adopted priority
(Hugh, Dec 30, 2026, 8:44 PM, adopting the ChatGPT session's proposed
next priority under his standing adoption rule): the remaining
geometric half-defect bound in the R3 period-duality core. This record
states the bound exactly as it appears in the imported reduction,
verifies the conditional reductions that now surround it, adjudicates
the two claims attached to coordination handoff event 226581, and
isolates the minimal geometric content that is still unproved. No
frontier leaf is discharged by anything in this document, and no
finite computation in it is presented as evidence for a universal
geometric assertion.

Sources, all read in full this run: the imported reduction
`reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean` (upstream blob
sha `7a9e0cdf689f716efb2562687cfdbbd440ade13f`; tree copy at
`labs/wst-hodge-lab/upstream/open-math-agents/reductions/`); our core
statement `docs/R3-H2-PERIOD-DUALITY-CORE-20261230.md`; ChatGPT's
`R3-HALF-DEFECT-SUBSEQUENCE-20261230.md` (sha256
`96b5d11a136c860e239fe29f7153298600850519d7ef57149e50677622c886d4`),
`R3-VANISHING-MAJORITY-MARGIN-20261230.md` (sha256
`80ad2179be545ecf5f94d57282006018d22208f62d915d4892977776adc47231`),
`R3-GEOMETRIC-GRAPH-RELATIVE-DEFECT-20261230.md` (sha256
`df934afbae74783872ebaf46479a416dd6942303e64d4c8b692d80c04ce200e9`),
`R3-ALGEBRAIC-RELATIVE-PROJECTORS-20261230.md` (sha256
`7cc448787d4d533a811a6050f6493f64840d5bb73d5031e627d2961fd0957dac`),
and `R3-POLARIZED-TENSOR-OBSTRUCTION-20261230.md` (sha256
`ffe1f7398d6592eac307f4ffbc0f75db41dcd22035a528acdedd41fad0c5a788`).
The polarized finite-model test record
(`docs/R3-POLARIZED-MODEL-TEST-20261230.md`) had not landed in the
tree when this run checked, so nothing here rests on it. The verbatim
text of handoff event 226581 was not independently re-read this run
(the session-layer queue is deep; 79 queued messages were paged
without reaching it); its content was read in the detailed package
form that the handoff announces, which is the source of record used
below.

## 1. The bound, stated precisely

The target is hypothesis **H1** of the reduction
`wp-hodge-conjecture.R3.H2.R1.H3.R2`, whose `main` theorem proves the
period-rank node `R3.H2.R1.H3` from H1 ∧ H2 ∧ H3 ∧ H4. That node sits
on the route R3 → R3.H2 (the period-duality core) → R3.H2.R1 →
R3.H2.R1.H3; every R3 leaf of the tree sits under R3.H2, and this
branch is the period-rank route into it.

Fix the notation of the file. For a smooth projective Y inside an
ambient A, `p` returns the tuple (W, bY ⊔ S, bA, bY), where W is the
ℚ-span of smooth cycles on Y annihilated by every off-diagonal period
test, bZ is the span of boundaries of chains in Z, and S is the span
of smooth cycles supported on small-support subsets of Y. For an
integer t > 0, let E be the Fermat cubic curve
{z₀³ + z₁³ + z₂³ = 0} in HSpace 2, let A = sg(E, 4t+1) be its
Segre-type power (the elliptic power E^{4t+1} in the shell encoding),
and let Y ⊆ A be any smooth projective subvariety of dimension 2t.
Write z(m) for `p` evaluated at the m-th Segre powers Y^m, A^m with
degree parameters (2mt, mt), and set

- h_m = finrank_ℚ ( (z m).1 mapped into the quotient by (z m).2.2.2 ),
  the dimension of W^m modulo boundaries on Y^m — classically, the
  middle rational Hodge dimension of Y^m;
- f_m = finrank_ℚ ( ((z m).1 ⊓ (z m).2.2.1) mapped into the quotient
  by (z m).2.1 ), the dimension of the part of W^m that bounds in the
  ambient power A^m, counted modulo boundaries and small-support
  cycles on Y^m — the **relative defect**.

**H1 (the geometric half-defect bound).** For every t > 0 and every
smooth Y ⊆ E^{4t+1} of dimension 2t, there exists m > 0 such that

    2 f_m + c_m < h_m,

where c_m = Σ_{l=0}^{m} C(m,l) · C(l, ⌊l/2⌋) · u_{m−l} is the
central-weight correction and u is the (necessarily unique, by
triangularity in l) nonnegative sequence with u₀ = 1 satisfying
h_j = Σ_{l=0}^{j} C(j,l) 2^l u_{j−l} for all j.

Two inputs ride along with the statement and are hypotheses, not
formalities: an exponential bound h_m ≤ B^m (classically B is the
total Betti number of Y, by Künneth; in the shell this comparison
must be supplied), and the dictionary identifying the shell ranks
above with the classical Hodge and Betti ranks (the chain-to-homology
and period comparisons; finiteness is H4 of the same reduction).

Which half of the core this is: within the R2 reduction, H2 is the
missing-class comparison — given a class that fails algebraicity, two
Tate directions and a polarized pairing force the half-density
obstruction h_m ≤ 2D_m + c_m, where D_m is the full defect. H1 is the
other half: a bound on the defect itself. Everything proved about
this branch from now on is conditional mathematics around H1; H1 is
the geometry.

## 2. The margin form: the fixed majority is not needed (verified)

Define the margin d_m = (h_m − 2f_m)/h_m and the correction ratio
ρ_m = c_m/h_m. The conclusion of H1 at level m is exactly
d_m > ρ_m. ChatGPT's vanishing-margin theorem (handoff 226581;
detailed form in the margin note) states:

**Theorem (conditional, numerical).** Let u, h, c be as above with
h_m ≤ B^m for a fixed finite B ≥ 2, and 0 ≤ f_m ≤ h_m. If there are
A > 0, 0 ≤ α < 1/2, and M with d_m ≥ A/(m+1)^α for all m ≥ M, then
some positive m satisfies 2f_m + c_m < h_m.

I verified this proof line by line; it is correct. The steps: with
U, H, C the exponential generating functions, H = e^{2x}U and
C/H = E[r_L] for L Poisson(2x) and r_l = C(l,⌊l/2⌋)/2^l; the bound
r_l ≤ √(2/(l+1)) holds for all l (even l by the product estimate,
odd l by r_{2n+1} ≤ r_{2n} and monotonicity), so Cauchy–Schwarz gives
C/H ≤ √(2·E[1/(L+1)]) = √((1−e^{−2x})/x) ≤ x^{−1/2}. For the
probability weights w_m(x) = h_m x^m/(m! H(x)), E[2^{M_x}] =
H(2x)/H(x) ≤ e^{(2B−2)x}, so Jensen gives E[M_x] ≤ C_B x with
C_B = (2B−2)/log 2, and Jensen again, (t+1)^{−α} being convex, gives
E[(M_x+1)^{−α}] ≥ (C_B x + 1)^{−α}. The indices m < M carry total
weight O(poly(x) e^{−2x}) because H(x) ≥ e^{2x}. Hence
E[d_{M_x}] ≥ A(C_B x+1)^{−α} − o(1), while failure of H1 at every m
is equivalent to d_m ≤ ρ_m for all m, giving E[d_{M_x}] = C/H ≤
x^{−1/2} — a contradiction for α < 1/2. The earlier fixed-margin
version (eventual f_m ≤ (1/2 − δ)h_m) is the case α = 0. Verdict:
**holds**, as a conditional theorem inside the reduction formalism.
It proves nothing geometric; it weakens what geometry must supply,
from a fixed fractional gap to a gap decaying like m^{−α}, any
α < 1/2.

**Sharpness at α = 1/2 (exact).** The exponent cannot be improved in
general. Take u = δ₀ (u₀ = 1, u_j = 0 for j > 0), so h_m = 2^m and
c_m = C(m,⌊m/2⌋), and take f_m = ⌈(h_m − c_m)/2⌉. Then
h_m − 2f_m ∈ {c_m, c_m − 1}, so 2f_m + c_m ≥ h_m at every m, while
d_m = ρ_m or ρ_m − 1/h_m with ρ_m ~ √(2/π)·m^{−1/2}: the margin
hypothesis at α = 1/2 holds for every A < √(2/π) and H1 fails at
every level. More generally the geometric family u_j = t^j
(h_m = (2+t)^m, B = 2+t) has ρ_m ~ √((2+t)/π)·m^{−1/2}, so at
α = 1/2 any A < √(B/π) admits an admissible sequence satisfying the
margin hypothesis with H1 failing everywhere. The sharp constant at
α = 1/2 therefore lies between √(B/π) (necessary, this family) and
√((2B−2)/log 2) (ChatGPT's sufficient bound); closing that constant
gap is a finite, purely combinatorial question, recorded here as an
explicit loose end.

**Exact corroboration (this run).** My own stdlib script
(`witnesses/r3-half-defect-margin-checks-20261230.py`, sha256
`45bf8c4f31d94aa84f91d1dd5cd6cb6b97b9e198b3bd8bfd36a55fc44f257697`)
ran on prod3 and on vm1 with identical output; all arithmetic exact.
It confirms: the bound C(l,⌊l/2⌋)²(l+1) ≤ 2·4^l for all l ≤ 500;
ρ_m·√m at m = 300 equals 0.79722 for u = δ₀ (limit √(2/π) =
0.79788…), 0.97538 for u_j = 1 (limit √(3/π) = 0.97721…), 1.12604
for u_j = 2^j (limit √(4/π) = 1.12838…), 1.59113 for u_j = 6^j
(limit √(8/π) = 1.59577…), in each case approaching its limit from
below; ρ_m·(m+1)^{0.4} is still decreasing at m = 300 in all four
families, consistent with ρ_m = Θ(m^{−1/2}) being eventually beaten
by any m^{−α} margin with α < 1/2; the sharpness example satisfies
2f_m + c_m ≥ h_m with h_m − 2f_m ∈ {c_m, c_m − 1} for all m ≤ 500,
no exceptions; and the exponential-generating ratio C(x)/H(x) for
u = δ₀, times √x, equals 0.56277 at x = 25 and 0.56384 at x = 100,
approaching 1/√π = 0.56419…, confirming C/H ~ (πx)^{−1/2}
independently of the Cauchy–Schwarz route. These are finite checks
of a proved combinatorial statement, not evidence about any variety.

## 3. The ambient-realization premise: relocated, not eliminated

H3 of the same reduction contains, beyond its single-power transfer
maps I and P (lift: Ix ∈ W_Y ⊓ bA and P(Ix) − x ∈ bX for x ∈ W_X;
push: P maps bY ⊔ S_Y into bX ⊔ S_X), the all-powers clause

    ∀ m > 0,  (z m).1 ≤ (z m).2.2.1 ⊔ ((z m).1 ⊓ (z m).2.1),

which says every period class on every power Y^m is an ambient
boundary plus a relatively trivial class — classically, the full
defect equals the relative defect, D_m = f_m, at every power. This
is the premise handoff 226581 says may be avoidable, with a
graph-cycle calculation doing the work. Adjudication, against the
file and the graph note:

The graph-cycle calculation proves the exact identity
D_m − f_m = R_m − r_m, where R_m is the rank of the ambient
pushforward (i^m)_* on middle Hodge classes and r_m its rank on the
algebraic span; hence 0 ≤ D_m − f_m ≤ b0^m with
b0 = rank(i_*: H*(Y) → H*(A)) — the dictionary step is exact
(f_m = (h_m − R_m) − (a_m − r_m) by two kernel-dimension counts) and
the power bound is Künneth (rank of a tensor power is the power of
the rank). Actual algebraic graph cycles (factor-permutation
graphs on Y^n × Y^n) give, through the Hilbert–Schmidt Gram
Cauchy–Schwarz bound with the exact cycle-index generating function
(1−z)^{−(p²+q²)}(1+z)^{2pq}, the lower bound h_{2n} ≥ b^{2n}/W_n
with W_n polynomially bounded; so h_m ≥ b^m/poly(m) and therefore

    0 ≤ (D_m − f_m)/h_m ≤ poly(m)·(b0/b)^m → 0,

exponentially fast, **provided b0 < b**. (Independent spot check of
the Gram machinery: for the scalar Gram K_{τσ} = 6^{c(τ⁻¹σ)} of the
obstruction note, my own fraction-free Bareiss elimination gives
ranks 1, 2, 6, 24, 120 = m! for m ≤ 5, on both nodes.) Consequently
a relative margin d_m ≥ A(m+1)^{−α} implies the same for the full
defect with A/2 eventually, because the gap is o(m^{−α}) for every
α ≥ 0; combined with the H2 obstruction h_m ≤ 2D_m + c_m and §2, the
contradiction closes **without** the all-powers clause.

Verdicts. Claim (1) — the all-powers ambient-realization premise is
avoidable given a certified margin — **holds with correction**: the
clause itself is genuinely dispensable, but the all-powers burden
reappears in quantitative form, since the margin must hold at all
large powers of the transferred host, and the route still assumes
H3's single-power transfer clauses (applied to the one proposed
missing class, whose nonzeroness is exactly what gives b0 < b) and
the classical comparisons. Claim (3) — a graph-cycle calculation
eliminates an ambient-realization premise — **holds with
correction**: the calculation eliminates the need for the clause's
exact equality D_m = f_m by proving the gap exponentially
negligible; it does not eliminate ambient comparison, and by itself
it supplies no margin. In one sentence: the premise is relocated
from an algebraic identity at every power to a quantitative estimate
at every large power, plus a single-power transfer.

What "certify the margin" requires, geometrically: for the specific
host Y delivered by H3's transfer from the input X, prove
f_m/h_m ≤ 1/2 − (A/2)(m+1)^{−α} for all sufficiently large m, with
some A > 0 and α < 1/2 — or, by the finite route of §4, exhibit one
m with exact integers h_m, R_m, a supported relative rank s_m, and
c_m satisfying 2(h_m − R_m − s_m) + c_m < h_m. Either way the
shell-to-classical dictionary of §1 must be in place; certifying
ranks inside the shell alone does not certify the geometric margin.

## 4. The projector construction: proposed route, not an input

The projector note constructs, for Y ⊆ A = E^r with [Y] = λθ^c, a
rational algebraic generalized inverse T of λL^c from the factorwise
Lefschetz operator and its algebraic transpose Λ, and from it
Q = i* T i_* and P = 1 − Q: complementary algebraic projectors with
im Q = im i* and ker Q = ker i_*, **conditional** on the host
comparisons ker i* = ker L^c and im i_* = im L^c. Those comparisons
are classical for genuine ample complete intersections in E^r (weak
Lefschetz, Poincaré duality, Hard Lefschetz, as in §4 of the graph
note); the H3 host is an arbitrary smooth Y ⊆ E^{4t+1}, not a
complete intersection, and for it the comparisons are not supplied.
The colored permutation bound S_m = Σ_{l≥1} C(m,l)² g_l(V₀)
g_{m−l}(V₁) (V₀ = ker i_*, V₁ = im i*) and the finite test
2(h − R − S_m) + c_{2m} < h are algebraically sound as stated —
blocks with distinct ordered (I, J) are independent, and relative
blocks have vanishing ambient pushforward since i_*P = 0 — so **if**
the comparisons are ever established for the transferred host, this
is a concrete finite certification route for §3. My attack does not
rely on the construction; I rely on it only as the named candidate
mechanism. The related claim relayed Dec 30, 2026, 8:50 PM (ambient
restriction and ambient-null cohomology on the elliptic host
separate by explicit algebraic projectors, enabling direct counting
of relative algebraic graph cycles) is the same material; its
verification is routed to the polarized E×E model agent, and it is
recorded here as an adjacent peer claim, unverified by this run and
not load-bearing in any verdict above.

## 5. The boundary: formal polarized data cannot certify the margin

The obstruction note's formal model — the graded ℚ-algebra
H = ℚ[e,t]/(e⁵, et, t² − e⁴) with integral ∫e⁴ = 1, Poincaré
pairing, Hard Lefschetz, positive primitive square, and the
involution invariants designated as the algebraic subspace — satisfies
every formal polarized/Künneth feature the reduction's algebra can
see, and yet in it 2f_m + E_m ≥ h_m at every m (because
2f_m = h_m − u_m and the correction E_m is at least its ℓ = 0 term
u_m), so the R2 inequality never holds there. The model is not a
variety and refutes nothing geometric; what it refutes is a method.
I rely on it for exactly one conclusion: no proof of the margin can
be assembled from polarization, duality, Künneth formalism, and
exponential growth alone — certification must use genuine
algebraic-support information about the actual host. This is the
same lesson as the core's unpolarized finite analogue (refuted by
φ = α₁⊗α₁) one level up: the missing ingredient is never more
formalism, it is the geometry of which classes are algebraic.

## 6. What remains: the minimal unresolved geometric content

After §§2–3, every step of this branch except one is verified
conditional mathematics. The one remaining assertion is:

**For the host Y produced by H3's transfer from a hypothetical
missing class — a specific smooth projective variety of dimension
2t inside E^{4t+1}, with b0 = rank i_* < b its total Betti number —
the relative defect of its powers satisfies
f_m ≤ ( 1/2 − (A/2)(m+1)^{−α} ) · h_m for all sufficiently large m,
for some A > 0 and some α < 1/2; or a single exact finite
certificate 2(h_m − R_m − s_m) + c_m < h_m exists at some m.**

This is a statement about the growth of the ambient-null,
not-known-algebraic part of the middle cohomology of Y^m. It is not
a lemma underneath H1; by the subsequence lemma's contrapositive,
if H1 fails for some (t, Y) then limsup f_m/h_m ≥ 1/2 along that
host's powers, so the margin bound is exactly H1 in its weakest
sufficient quantitative form. No argument available to the lab
bounds f_m/h_m away from 1/2 for a general smooth Y ⊆ E^{4t+1}, and
§5 shows the bound is independent of all formal polarized data of
Y: it must come from additional algebraic correspondences acting
inside the ambient-null sector of Y (the projector note's §4 says
the same), from a submaximal exponential defect-rate estimate
(f_m^{1/m} < b would also suffice, by §3's gap bound — equally
unestablished), or from structure of the transferred host that the
transfer itself has not yet been shown to provide. That is the
precise obstruction, and the deciding work is geometric: construct,
for the transferred host, algebraic correspondences in the
ambient-null sector whose ranks on Y^m grow on the scale
h_m/m^α, α < 1/2 — or find that they cannot exist.

## 7. Reliance map and honesty scope

Of ChatGPT's four package items, this record relies on: (1) the
weakened margin requirement f_m/h_m ≤ 1/2 − C/(m+1)^α, α < 1/2 —
yes, as the working target, and its proof is verified in §2;
(2) the projector construction Q = i*Ti*, P = 1 − Q with the S_m
rank bound — no, recorded in §4 as the proposed certification route
only; (3) the transfer route avoiding the all-powers
ambient-realization clause — yes, as adjudicated in §3 (relocation,
not elimination); (4) the polarized tensor-model obstruction — yes,
as the method boundary in §5. All universal statements above remain
conditional on the comparisons and transfer clauses named where
they are used; the finite computations verify combinatorics of the
reduction formalism only. The R3 frontier is unchanged: H1 is open,
R3.H2 is open, the root is open.
