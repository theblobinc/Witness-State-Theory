# Integral divisor comparison via localized Thom classes

Status: classical proof of the Cartier-divisor comparison used in
[CHOW_BETTI_RESOLUTION_ROUTE.md](CHOW_BETTI_RESOLUTION_ROUTE.md), with an explicit
finite-chain implementation plan. The topology theorems invoked below are not
yet kernel-qualified for the Fermat lab. No computation of a residue is
identified with actual singular cohomology here.

## 1. Precise theorem

Let S be a connected smooth complex projective n-fold, n ≥ 1, with
complex orientation and ordinary integral fundamental class [S].
Let D = Σ m_i D_i be an effective Cartier divisor, with distinct integral
prime supports D_i and positive generic lengths m_i. Let L = O_S(D)
and let s be its canonical holomorphic section. Write A = |D|.

Choose a smooth projective resolution r_i: T_i → D_i, and write
j_i: D_i → S for inclusion. In H_{2n−2}(S; Z) the assertion is

    c1(L) ∩ [S] = Σ_i m_i (j_i ∘ r_i)_*[T_i].       (1)

The use of resolutions makes the right side an ordinary singular-homology
construction. In particular a nonreduced divisor contributes its length,
not the fundamental class of its reduced support with coefficient one.

The empty divisor is immediate. Otherwise use the following steps.

## 2. Localization of the integral Chern class

Orient the real rank-two bundle underlying L by multiplication by i.
Its integral Thom class is u_L ∈ H²(L,L−0_S; Z), chosen to restrict to
+1 on each positively oriented complex fibre disk. The section is a map of
pairs (S,S−A) → (L,L−0_S); define its localized class

    θ_D = s* u_L ∈ H²(S,S−A; Z).

Let ρ: H²(S,S−A; Z) → H²(S; Z) forget support. The zero section and s
are homotopic as maps into the total space by scalar contraction.
Consequently ρ(θ_D) = e(L_R) = c1(L).  The homotopy is used only
after forgetting support: it need not be a homotopy of maps of pairs.

This is the ordinary integral Thom-class construction; see
[V. Srinivas, Characteristic classes, Remark 5.9](https://mathweb.tifr.res.in/~srinivas/characteristic-classes-isi-lectures.pdf#page=30).

## 3. Supported duality and how to implement it on finite chains

For a compact, triangulable closed subset A of a closed oriented
real N-manifold M, in the compatible PL triangulation setting use
Poincare–Alexander duality with supports

    D_A : H^k(M,M−A; Z) ≅ H_{N−k}(A; Z).

It is compatible with support-forgetting and ordinary PD:

    inclusion_* D_A(θ) = ρ(θ) ∩ [M].              (2)

Here we need only k=2, M=S^an, N=2n. Compact complex projective
algebraic sets admit compatible finite triangulations. For a direct
finite-chain realization require an oriented PL-manifold triangulation
of the smooth ambient, with A a subcomplex; alternatively use an ordinary
regular-neighborhood proof of supported duality under the corresponding
tameness hypotheses. The triangulation and comparison theorems are
formal obligations, not supplied by the finite rank data.

The finite dual-cell route makes (2) concrete. Let K be such a triangulation
of M, and B its subcomplex representing A. In the barycentric subdivision,
the union of dual cells to simplices not in B is a dual-cell subcomplex J:
a coface of a simplex not in B cannot be in B. The complement M−A
deformation retracts to J. In barycentric coordinates on a chain of
simplices, normalize the total mass on vertices corresponding to
simplices not in B, discarding the others; this is defined precisely on
the complement, and straight-line homotopy gives the retraction.

Relative cellular cochains of (K_dual,J) have one generator for each dual
cell σ^* with σ in B. In complementary degree these correspond to the
ordinary simplicial chains of B. Use the dual orientation convention
or(σ) followed by or(σ^*) gives or(M). If σ is a p-simplex, τ is a
(p+1)-coface and [τ:σ] is its oriented incidence, the corresponding
dual incidence with τ^* a boundary face of σ^* is

    [σ^*:τ^*] = (−1)^(p+1) [τ:σ].

Indeed an inward vector u from σ into τ gives
or(τ) = (−1)^(p+1)[τ:σ] or(σ) ∧ u, and the outward dual normal at
τ^* points in the u direction. Thus with ε_0=1,
ε_(p+1)=(−1)^(p+1)ε_p, the identification σ^* ↦ ε_p σ
intertwines the two differentials. In dimension N the cap-product
normalization may fix an overall sign; require the degree-two
comparison to send the positive normal Thom generator to the positive
tangent fundamental class. This fixes any global sign and must be
checked on local orientation disks, not chosen from known answers.
Inclusion B⊂K is represented by extending the relative cochain by zero
on J. This is the supported version of the standard dual-cell proof of PD;
see [Poincare duality, Hatcher, §3.3](https://pi.math.cornell.edu/~hatcher/AT/ATch3.pdf)
and [dual-cell discussion](https://people.clas.ufl.edu/henry-adams/files/NotesSec3.3-MTG6347.pdf#page=4).

For Lean: construct relative chain/cochain comparison, check the
incidence sign identity with a fixed orientation convention, verify
the complement deformation retract, and prove the compatibility
with the actual singular cap product. A finite incidence matrix alone
does not supply this topological comparison.

## 4. The coefficient calculation is local and integral

Remove from A the singular locus of its reduced support, the pairwise
intersections, and the complements of the dense open loci where each
r_i is an isomorphism. Call the resulting good pieces U_i ⊂ D_i.
The omitted closed subsets have complex dimension at most n−2; each
U_i is connected, smooth, and densely open in its integral component.

At a point P∈U_i, choose a holomorphic coordinate z normal to D_i,
with the other coordinates tangent, and trivialize L. The section has
the form z^m_i u(z,w) for a nowhere-zero holomorphic function u near P.
Restrict to a small positively oriented transverse complex disk Δ.
On its boundary the map to C−{0} has degree m_i: the unit extends
without zeros to the disk and thus contributes zero winding; z^m_i
has winding m_i. The relative Thom pullback on
H²(Δ,Δ−{0}; Z) is therefore m_i times the positive generator.

By local normalization of D_A, the image z_D = D_A(θ_D) restricts
to m_i times the local tangent orientation in
H_{2n−2}(A,A−{P}; Z). The class (r_i)_*[T_i] in H_{2n−2}(A;Z)
restricts to +1 at such a point on its component and vanishes locally
on the other components.

These restrictions determine a class of H_{2n−2}(A;Z).
Proof: choose a finite compatible triangulation with the omitted set
as a subcomplex of real dimension at most 2n−4 (empty if n=1).
The top simplicial chain group is free on oriented (2n−2)-simplices;
there are no chains in higher degree, hence no top boundaries.
A top cycle has locally constant oriented coefficient on each U_i
(by local homology on that connected oriented manifold). A top
simplex interior lies in one of the U_i; if all the chosen local
coefficients vanish, the cycle has all coefficients zero.
Equivalently the assertion follows from the localization sequence
for the lower-dimensional omitted set. For n=1 this is simply
the free group on the finitely many points.

It follows in ordinary integral homology of A that

    z_D = Σ_i m_i (r_i)_*[T_i].

Apply (2) and the identity ρ(θ_D)=c1(L) to obtain (1).
There is no division, rationalization, or assumption of transverse
or reduced global zero sets. Apply additivity and c1(L⊗M)=c1(L)+c1(M)
if an arbitrary Cartier divisor is expressed as a difference of
effective divisors; for the graph fibre proof only the two effective
divisors are needed.

## 5. Consequence for rational equivalence

Return to the resolved graph of a rational function on a threefold
in the Fermat sextic fourfold. The smooth graph resolution S has
a nonconstant morphism g:S→P¹. Its scheme fibres D0 and D∞ are
effective Cartier divisors, whose line bundles are both g*O(1).
Applying (1) in H_4(S;Z) gives b_S(D0)=b_S(D∞), with all fibre
multiplicities retained. The proper pushforward-by-degree and
principal-divisor norm identity of the preceding route now kill
the rational equivalence relation integrally.

This is a classical proof of the previously isolated Chern/cap
comparison, conditional only at the level of formalization on the
specified foundational topology and algebraic-geometry theorems.
Neither the actual Lean cycle map nor the final sextic theorem
has been qualified.

## 6. Qualification checklist

- Actual analytic realization and compatible triangulation or tame
  regular-neighborhood construction.
- Integral relative cohomology and local complex orientation.
- Thom and Chern localization, with the zero-section homotopy applied
  only after forgetting support.
- Supported duality and its natural comparison to cap with [S].
- Local disk degree of a holomorphic zero of order m, including sign.
- Top homology injectivity against the local orientation maps,
  and degree-one resolution pushforward.
- Actual principal-divisor graph and norm comparison; quotient lift
  to genuine Chow; independently complete geometric Pham and residue
  evaluation and the rank certificate assembly.

No part of the generic Hodge arithmetic is assumed to prove these
topology theorems. No general Hodge claim.
