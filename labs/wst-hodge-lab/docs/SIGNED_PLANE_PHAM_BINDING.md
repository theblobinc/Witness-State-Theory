# Signed linear-plane / Pham intersection binding

2026-12-27. This closes an explicit subset of the signed matrix's
classical geometric comparison, not the general cycle-class formalization
or the complete kernel certificate assembly.

## Oriented reference cycle

Degtyarev and Shimada, *On the topology of projective subspaces in complex
Fermat varieties*, Theorem 2.1 and Theorem 2.2, proof in §3 (especially
Lemma 3.3):
https://home.hiroshima-u.ac.jp/ichiro-shimada/preprints/ComplexFermat/DegtyarevShimada.pdf

Relabel their affine chart so the fixed coordinate is x_5=1 and the
ordered affine coordinates are x_0,...,x_4. Put eta=exp(pi i/6), zeta=eta².
Their oriented simplex D is parametrized by eta*t_i^(1/6), with t_i
nonnegative and sum 1. In dimension four the four negative derivative
directions in the orientation convention have positive total sign.

The relevant cycle is S_minus=prod_i(1-T_i^(-1))D. The previously
constructed positive-action word S_plus=prod_i(1-T_i)D satisfies

    S_plus = - (T_0 T_1 T_2 T_3 T_4) S_minus.

Indeed each factor is -T_i(1-T_i^(-1)), the actions commute, and there
are five factors. This removes a potential convention ambiguity rather
than fitting a sign from the residue data. The kernel-qualified standalone Lean module
HodgePhamOrientationWords checks complement signs and translated
exponents for the 32 terms, plus the one-dimensional local sign laws.
It compiled on Production-4 in 0.827 s with four audited declarations, two axiom-free and two using propext. It does not yet instantiate the identities on the actual singular chains.

## From actual plane equations to signed evaluation

For a matching M and phases t, use x_i=eta*zeta^t*x_j. Reverse an
edge by replacing t with -t-1 modulo 6. Orient the pair containing
coordinate 5 so the fixed coordinate is first; orient the other two
pairs as x_k=beta*x_j, using increasing indices. Let epsilon be the
parity of the resulting order of the five affine coordinates.

Theorem 2.2 in the cited paper supplies the actual oriented intersection
number of a plane with S_minus: epsilon times the product of the
three factors s(beta), where s(eta)=1, s(eta^-1)=-1 and it vanishes at
the other four roots. This is a topological local-intersection result,
not a residue formula. Invariance of oriented intersection under the
diagonal action gives the evaluation on T^g S_minus by replacing each
beta with beta*zeta^(g_j-g_k), using g_5=0. The geometric computation is
therefore a signed product of three differences, including the permutation
orientation. No residue determinant, Gamma coefficient, precomputed
period vector, or matrix is an input to geometric_row.

The previously published residue engine uses the inverse-coordinate
permutation and phase pullback. From its descriptor p,s we derive the
actual equations: the flattened matching is argsort(p), and each phase
is s_j−s_i modulo 6; reverse an edge via t→−t−1. This comes from the
inverse pullback of the equation x_i=eta*x_j and is checked in both
directions across all matchings and phases. The seed signed vector
matches the published topological formula without sign/phase fitting.

## Signed orbit and exact input binding

All 3,240 plane equations and all 7,776 translates of the oriented
reference Pham class were tested. Exact signed agreement in 25,194,240
entries: 466,560 negative ones, 24,261,120 zeros and 466,560 positive
ones. This is now an individual period comparison, not merely a
comparison of Gram matrices.

Then reconstruct the existing full signed cycle matrix by the published
explicit equation engine, restrict to the published primitive basis
indices and retain its reference plane column. Independently derive every
linear row from its actual equation and local intersection signs; the
last column is computed by the cross-matching geometric intersection
formula of INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md.

- Linear rows in full source: 1,003.
- Raw comparisons: 3,135,378 (3,125 affine generators + one reference
  plane per row).
- Reduced primitive-basis plus plane entries: 2,613,818.
- Full signed matrix hash agrees with the published exact input manifest
  and Pham basis witness (2293 x 2606).
- Prime 2: 997 selected linear rows, 1,746,744 signed entries matched
  against the exact 1752 x 1752 minor.
- Prime 3: 839 selected linear rows, 1,469,928 signed entries matched
  against the exact 1752 x 1752 minor.
- Both minor signed hashes agree with the published input-binding
  manifests, including the reference-plane column.

These last row entries are a classical geometric comparison conditional
on the cited actual Pham presentation and intersection theorem. They
are not additional kernel-verified entries. The two minor counts overlap
and must not be taken as the number of distinct geometric classes.
The remaining 755 rows at prime 2 and 913 at prime 3 include nonlinear
cycles and the hyperplane row. The hyperplane evaluation is independently
known classically; the nonlinear signed period comparison and formal
Chow/Betti cycle-class construction remain open. No general theorem.

## Reproduction

    python src/plane_signed_pham.py witnesses witnesses/exact-minor-binding-manifest.json /tmp/signed-plane-pham.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_plane_signed_pham.py

Four tests passed. No full signed matrix or rank-minor binaries are
published; compact hashes and selected row positions suffice for replay.
