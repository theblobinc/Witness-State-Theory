# Integral Betti presentation and unimodular pairing (sextic)

**Status.** Exact integral presentation and pairing certificates,
conditional on the published Pham homology and period comparison
theorems. This is not a Lean formalization of singular homology,
Poincare duality, or the algebro-geometric cycle-class map. Muse is
assigned the external mathematical review; its reported Part 45
corroborates the degree-eight/nine construction, with large replays
still outstanding.

## 1. Integral primitive basis, not only rational Fourier columns

Use Looijenga, *Fermat varieties and the periods of some hypersurfaces*,
Corollary 2.2 and the following intersection formula
([arXiv:1005.1733](https://arxiv.org/abs/1005.1733)).
For the sextic fourfold choose the affine chart with five cyclic
coordinates. Write

    R = Z[u1,...,u5] / (N(u1),...,N(u5)),
    N(t) = 1+t+t^2+t^3+t^4+t^5,
    v = u1*u2*u3*u4*u5.

The monic coordinate relations make R free over Z on the 3125
monomials u^a, 0<=a_i<=4. In R each u_i^6=1, and the primitive
homology presentation is R/(N(v)). This quotient is integral,
not the quotient after tensoring with Q.

Since v*N(v)=N(v), multiplication on N(v) by u5 equals
multiplication by (u1*u2*u3*u4)^(-1). Thus the 625 translates
by the first four coordinates suffice to generate this ideal as a
Z-module. Negative or fifth powers are expressed using the monic
coordinate norms. For each translate, reduce all six terms by
u_i^5=-(1+u_i+...+u_i^4). This gives the 625 by 3125 integer
relation matrix.

`src/pham_integral_basis.py` performs only elementary integer row
operations (swap, negate to normalize a unit, subtract an integer
multiple of another row). It finds 520 unit pivots and zero residual
rows. The pivot block is the identity, so the remaining 2605 monomials
form a Z-basis of the presented primitive group. No rational denominator,
Smith-form assumption, or modular rank inference is needed. In
particular the quotient is torsion-free by this certificate.

If C is the selected expression matrix, each deleted generator is
the sum of retained generators with the corresponding row of C.
The verifier also checks the original relation matrix annihilates
this reconstruction. All 116006 nonzero entries of C have absolute
value at most 2; the largest intermediate coefficient is 9. The
witness stores the deterministic pivot steps and coordinate selections,
with hashes of all reconstructed arrays, not the dense matrix.

Adjoin the fixed degree-one algebraic plane P. The primitive kernel
of degree and this plane split the full integral homology as abelian
groups. Consequently the 2605 retained generators plus P form the
claimed full Betti basis, of size 2606. This does NOT use h^2 as an
integral complement.

## 2. Exact intersection form and unimodularity

For primitive generators indexed by a,b, the cited Pham pairing is
the coefficient of the identity in

    u^(a-b) (1-u1)...(1-u5)(1-(u1...u5)^(-1)).

The dimension-dependent sign is positive in complex dimension four.
The simultaneous reversal of orientation of all Pham generators
in our period convention leaves their pairings unchanged. Expand
the product by its 64 subsets; the diagonal entries are 2 and
the matrix is symmetric.

Append P's periods, evaluated using the independently normalized
linear-cycle formula, and P.P=21. The resulting full integral
Gram matrix has 2606 rows, 91838 nonzero entries, and maximum
absolute entry 21. Its determinant is **+1**.

`src/pham_unimodular_pairing.py` certifies this without a floating-point
determinant, modular guessing, or new runtime dependencies:
unit row pivots (2148), followed by 458-dimensional fraction-free
Bareiss elimination with arbitrary-precision Python integers (31919165
exact divisions). The unit elimination contributes determinant sign +1,
the final residual determinant is +1. An independent GMP C++
calculation of the same residual also gave +1 during development;
only the standalone Python replay is needed.

The failed exploratory attempt to continue with int64 unit/column
pivots was stopped by the explicit overflow guard; it is not evidence
for the determinant. The final integer calculation above is the one
certified.

Therefore, under the stated geometric identification, every integral
functional on the full homology basis corresponds to exactly one
integral middle Betti class: the inverse Gram matrix is integral by
the adjugate identity. This is a concrete unimodularity check on the
period presentation, not an independent proof of the Pham theorem.

## 3. Direct reconstruction of actual cycle evaluations

Replay the original explicit spanning computation from cycle descriptors.
The only change to the old engine is an optional matrix observer; its
original JSON certificate is unchanged. Restrict the full evaluation
matrix to the retained 2605 primitive columns and its plane column,
and reconstruct all omitted evaluations using C.

    2293 * 520 = 1192360

Every entry agrees exactly. The full 2293 by 2606 matrix has SHA
1c49a20c52831fdaf259265ff8248eeea8bbf90d1572667e358783c21352f995.

| Stage | mod 2 | mod 3 |
| --- | ---: | ---: |
| Pre-cone | 1752 | 1707 |
| Explicit cone + translates | 1752 | 1752 |

The selected reduced-coordinate full minors have determinants 1
mod 2 and 1 mod 3. Their column selections differ from those of
the earlier redundant-coordinate minors. This is expected: the
determinant of a different minor need not have the same residue.
The full rank agrees with the prior proof package.

Having integral coordinates and an exact unimodular intersection form
makes the integral comparison non-vacuous, but a vector still needs
the Hodge-support and actual-cycle comparison arguments.
The bad-prime annihilator comes from the previously certified
initial lattice discriminant. It is not implied solely by
unimodularity of the ambient homology.

## 4. Lean work: explicit interfaces and limits

Three new drafts:
- HodgePhamEvaluation.lean: integral solution graph, additive
  equivalence with free coordinates, divisibility of retained
  coordinates, saturation of a rational-constraint kernel, and integer elementary relation-operation invariance.
- HodgeProjectiveOverlap.lean: fibre transition equivalences on
  coordinates for units, inverse and composition compatibility,
  normalizing the join and fibre inversion. This is the algebra of
  overlaps before constructing the localizations and scheme gluing.
- HodgeCycleClassBridge.lean: quotient descent through a subgroup
  of relations and naturality, followed by a direct integral
  representative construction from a two-prime annihilator and
  modular lifts. The final statement is a *conditional* surjectivity
  theorem for the abstract quotient cycle-class homomorphism.

Compilation of these drafts is not asserted without source-bound
receipts. The groups, subgroups and homomorphisms in the last file
are not yet tied to a formal Chow group or singular Betti cohomology.
The full cycle class proof must instantiate those hypotheses.
The finite rank certificates must also be checked in Lean or
connected to a verified certificate interpreter; an external Python
receipt is not a kernel proof.

The explicit geometric sextic proof candidate already bypasses
projective pushforward by using defining complete-intersection
equations. Global gluing and Chow functoriality remain independently
useful obligations for the wider programme.

## 5. Reproduction

From the lab root:

    PYTHONPATH=src python src/pham_integral_basis.py witnesses /tmp/pham-basis.json
    PYTHONPATH=src python src/pham_unimodular_pairing.py witnesses /tmp/pham-pairing.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_pham_integral_basis.py -v

The first replay requires the existing g++-based rank checker;
the second only the existing Python/Numpy dependencies. No new
dense artifacts, external downloads or corpus edits are required.
