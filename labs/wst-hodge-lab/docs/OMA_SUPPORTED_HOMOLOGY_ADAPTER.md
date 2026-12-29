# OMA geometry-preserving finite-support replay adapter

2026-12-29. This formalization imports the actual upstream statement module
`OMAStatements.S_wp_hodge_conjecture`, rather than a substitute homology
theory. It does not cite the admitted upstream main theorem as evidence
and makes no upstream submission. Lean checker status is to be established
by actual run; no new axioms, sorry, or native_decide are introduced.

## Realization and certificate conditions

OMA's singular chain module is a finitely supported rational function
on continuous maps from the barycentric simplex to the ambient
projector matrix space. For a finite ordered family g_i of such maps
the actual realization map sends a rational coefficient vector z to

    R_g(z) = sum_i z_i single(g_i,1).

Repeated simplex maps are permitted: their rational coefficients add
in the OMA Finsupp chain. This is not a claim that an arbitrary finite
matrix is a geometric triangulation. Each labeled generator is an actual
continuous simplex and each inclusion or boundary matrix column must
be checked against OMA's actual singular chain operations:

    R_y(e_i) = R_x(F e_i)
    boundary(q) R_upper(e_j) = R_x(U e_j)
    boundary(q-1) R_y(e_i) = R_lower(D e_i)   [q > 0].

The Lean module proves these column identities imply the corresponding
commutations for every rational vector. If D z=0, then R_y(z) is an
OMA cycle. At degree zero OMA defines every chain to be a cycle.
Each support simplex is required pointwise to lie in Y, and every upper
chain simplex to lie in X. These inclusions imply actual ChainIn
predicates for the realized sums.

The matrix certificate carries a target coordinate vector c0, cycle z,
and filling b0 satisfying

    c0 = F z + U b0.

A given arbitrary OMA chain c is not automatically in a finite
triangulation. Its comparison to the finite target must include a
genuine X-supported singular chain e satisfying

    c = R_x(c0) + boundary(q)e.

This is an explicit obligation (not hidden in the matrix equality). The
adapter then constructs the very OMA conclusion with a=R_y(z) and
b=R_upper(b0)+e, proves ChainIn Y a and ChainIn X b, and verifies
boundary(q)b = c-a. The supplied actual support Y must satisfy the
upstream SmallSupport predicate (homogeneous projective equations and
k+1 common avoiding hyperplanes). At q=2k the statement is exactly
the OMA parent target.

## Exclusion and detection

A rational linear functional on actual OMA chains that annihilates
boundaries of X-supported fillings detects a nonboundary when its
value on a realized cycle is nonzero. The ambient matrix space is
contractible, so it would be incorrect to require annihilation of
arbitrary ambient boundaries.

A checked dual row factor

    L(R_y(e_i)) = row(D e_i)

certifies L(R_y(z))=0 for all z with D z=0. This excludes represented
cycles only. To conclude the functional vanishes on all supported
homology requires independent proof of surjectivity of the finite model
onto the actual supported singular homology.

## Exact remaining universal obligation

The module exposes UniversalProducer as a hypothesis of the theorem
main_of_producer. Its quantifiers repeat the upstream SmoothProj,
ChainIn, IsSmoothChain, IsCycle and OffDiagonalTest/period premises
without modifying them. A proof of UniversalProducer would produce a
Certificate for every such input, and main_of_producer then reaches
the literal theorem type of the upstream Millennium statement.

Unproved obligations include:
- Effective parameter-cell/compatible triangulation generators with
  verified actual simplex maps and all face identities.
- Proofs of SmallSupport for candidates, including explicit avoidance
  hyperplanes, and the bridge from polynomial charts to SmoothProj.
- Actual finite-to-singular homology comparison and a supported
  comparison filling for arbitrary input cycles.
- The universal existence of an eligible detecting algebraic support
  for each nonzero Hodge residual. Positivity yields residual reduction,
  not existence of a detecting support.

Neither the adapter nor its column identities supplies a proof of these
geometric obligations. A failed finite reconstruction or negative row
factor cannot be promoted to an exclusion of all algebraic cycles.

## Server compatibility check: 2026-12-29

Compiled successfully on production-4 in the WST proj435 Mathlib environment
against the byte-identical upstream statement SHA256
6954a057e3d9887865477bcf824615de844795b7ee87f69b761aa3e11f847ced.
Eight printed adapter declarations checked without sorryAx.
The upstream statement itself admits the unsolved main theorem; the adapter
does not depend on that admission. This is not the pinned OMA toolchain check.
The universal producer remains a hypothesis.
