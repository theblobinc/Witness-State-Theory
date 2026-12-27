# Classical premise map and formal release boundary

27 December 2026. These references are the mathematical inputs of the
classical candidates; they are not declarations proved in this project's
Lean environment. Equation numbers below for Braun et al. are those of
the **published JHEP 06 (2024) 046** edition (the arXiv version has different
numbering). A cite is not a kernel implementation; the formal gate must
either formalize a premise or label a relative theorem explicitly.

| Premise | Pinpoint reference | What it supplies / what the lab must still check |
|---|---|---|
| Affine vanishing homology presentation and pairing | Looijenga, [arXiv:1005.1733](https://arxiv.org/pdf/1005.1733), §2 Proposition 2.1 (Pham) | Cyclic module presentation and equivariant form. Check exact relation row generators, integer pivot changes, phase/sign convention. |
| Primitive projective homology | Same, Corollary 2.2 and immediately following intersection formula | Projective quotient of affine Pham module; identify primitive integral lattice without rational division. |
| Character multiplicity and Hodge type | Same, §2, p. 8 of paper, “Characters and the Griffiths-De Rham description” | Nonzero labels summing to zero mod degree; Hodge filtration via pole order. For degree six, (2,2) labels sum to 18; prove explicit lab character indexing matches. |
| Full integral homology splitting | Braun et al., [published article](https://doi.org/10.1007/JHEP06%282024%29046), §2.4, exact sequence preceding Eq. (2.28), Eq. (2.28) | Primitive homology plus degree-one plane. Nonorthogonal integral splitting; no identification of it with the rational primitive orthogonal projector. |
| Linear cycle evaluation on vanishing generators | Degtyarev–Shimada, [arXiv:1405.4683](https://arxiv.org/pdf/1405.4683), Theorem 2.2 and §3 | Product of signed first differences including permutation sign. Fix generator and signs consistently. |
| Complete-intersection cycle class as residue | Villaflor Loyola, [arXiv:1812.03964](https://arxiv.org/pdf/1812.03964), Theorem 1.2, §8 Corollary 8.1 / Eq. (12) | Determinant formula and pairing of complete-intersection type cycles. Verify actual factors define complete intersections with correct scheme multiplicities. |
| Plane equations, periods and intersection | Braun et al., published §2.2 Eqs. (2.13), (2.20); Villaflor Loyola Corollary 8.3 | Linear-plane residue and intersection normalization. Independent excess-intersection derivation in LINEAR_PLANE_VERTICAL_SLICE.md. |
| Vanishing cycle residue periods | Braun et al., published Eq. (2.27), §5.2 Eqs. (5.12)–(5.14) | Gamma and phase factors in primitive period evaluations. Check exact simplification, label shift and orientation. |
| Pairing, torsion-freeness, algebraic classes | Integral Lefschetz hyperplane theorem, universal coefficient theorem, Poincaré duality, Hodge–Riemann, cycle-class functoriality; Fulton, *Intersection Theory*, §6.3 (excess intersection) | Classical lattice and intersection framework. Not currently formalized as the actual Lean Betti/Chow theory. |
| Rational Fermat special case | Shioda (1979), as summarized in [Notes on the Hodge conjecture for Fermat varieties](https://www.cambridge.org/core/journals/experimental-results/article/notes-on-the-hodge-conjecture-for-fermat-varieties/214625A5A650A760059F9C06D92A196D), Theorems 2.6–2.8 | Known rational cases; not an integral theorem and not a substitute for the lab's finite bad-prime argument. |

## Integral lattice and two release levels

For X the smooth complex Fermat sextic fourfold, let Λ=H⁴(X,Z)/torsion
and H_Q = H⁴(X,Q) ∩ H^(2,2)(X). Define H = Λ ∩ H_Q in rational
cohomology (using the natural embedding). This subgroup is saturated:
if positive m times x is in H, then x is in the rational vector subspace
H_Q and in Λ. In this sextic case Lefschetz gives H_3(X,Z)=0, by
comparison with P^5 below the middle dimension. The universal
coefficient exact sequence therefore embeds H⁴(X,Z) into the free
integer dual of H_4(X,Z); it is torsion-free. Thus no torsion classes
are omitted. In other varieties torsion is a separate integral
algebraicity obligation and must not be silently discarded.

The target is actual integral cycle-class surjectivity CH²(X) → H.
The two present classical arithmetic arguments may be stated relative
to the published geometric theorems listed here. A Lean theorem
relative to those premises can be a useful intermediate release, with
all assumptions visible. A self-contained geometric kernel theorem
requires the actual spaces, maps and premises to be proved or backed by
qualified formal library declarations; an opaque hypothesis is not a
self-contained discharge. The general conjecture is open.

## Source-binding rules

Exact arithmetic warrants the numeric statements about supplied data.
Full formal certificates must also bind each matrix entry to an actual
cycle evaluation, not merely a SHA-256 manifest. The packed interpreter
proof is an arithmetic gate separate from that geometric data binding.
Qualification of individual abstract lemmas is not qualification of
the concrete certificate or the geometric endpoint.
