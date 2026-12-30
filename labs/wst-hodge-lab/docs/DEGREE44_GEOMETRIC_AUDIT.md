# Degree-44 geometric audit (paper 18, Sections 3–7)

Finite replay: `src/degree44_paper18_audit.py` (7 tests).
Classification key as in `DEGREE102_GEOMETRIC_LEMMA_AUDIT.md`:
[exact] replayed, [standard] classical theorem with hypotheses
checked, [paper] report argument accepted at paper-proof level,
[gap-citation] standard input not named in the report,
[open] not established.

Target: surface summand characters `b=(4,5,13,22)`,
`c=(3,7,11,23)` at degree 44 and the stabilized exceptional tuple
`alpha44=(8,11,15,19,22,27,31,43)` (= MMRV `xi44` plus the
stabilizing entry 22; a sixfold (3,3) character, not a fivefold
middle class) with `39*alpha44 = b*(-c)` up to permutation
**[exact]**.

## Section 3: curves and Lemma 2

- Genera 5/21/16 by cyclic-cover Riemann–Hurwitz **[exact]**;
  automorphism orders 22/44/44 with preserving exponent checks
  **[exact]**.
- Holomorphic character enumerations: A gives
  `{13,15,17,19,21}` and full `H^1` the odd residues except 11;
  D gives 21 forms with characters `{1..14} + {23..29}` and full
  `H^1` every character except `0,22`; C gives 16 forms with
  primitive characters `{1,3,5,9,15,17,21,25,31,37}` **[exact
  enumeration of the report's regularity inequalities]**. The
  inequalities themselves are the standard local ramification
  order computation for cyclic covers **[standard; not re-derived
  from local parameters in code]**. Counts equal the genera and
  characters are distinct, so the enumerated forms are bases once
  regularity is granted.
- `|G| = 968` by direct count **[exact]**. Annihilator lines in
  the `H^1` cube are exactly the 20 unit multiples of `(9,31,7)`;
  holomorphic-factor counts give Hodge numbers `(0,10,10,0)` and
  the `M(1)` type set `{7,13,19,23,27,29,35,39,41,43}`, whose
  negatives are C's primitive set **[exact]**. Remaining Künneth
  terms contain a single `H^1` factor whose character would have
  to be 0, absent from all three spectra **[exact/standard
  Künneth]**.
- `L^inv ~= M(1)` is classification of rank-one cyclotomic Hodge
  structures by CM type **[standard]**; at that stage it is only
  a Hodge identification, as the report states.

## Section 4: quotient field

- `A0, B, T, V` are G-invariant (character triples checked against
  every element of G) **[exact]**; `F = P2/P1^5`, `K = P1 P2`, and
  the reduced form of (12) **[exact symbolic]**.
- Generation: from a generic point of (12) there are
  `2 * 22^2 = 968 = |G|` reconstructions, so the displayed
  invariant field equals the fixed field **[standard finite
  Galois theory; dense-open nonvanishing conditions implicit]**.
- Change (13) to the Weierstrass equation (14) **[exact symbolic]**.

## Section 5: Proposition 4

Same pattern as degree 102, simpler (one pole):

- Discriminant is a nonzero polynomial (factored exactly), fibres
  are integral cubics, singular locus has dimension at most one,
  hypersurface `S2` + `R1` gives normality, and adjunction gives
  `omega_W = O_W` because `K_Q + L = O(0,0)` **[exact/standard]**.
- Local equation (16), weighted strict transform (17), discrepancy
  `-1`, and residue pole exponent `-1` **[exact symbolic]**. A
  pluricanonical section restricts to a constant multiple of the
  generator, and the simple pole excludes every nonzero constant.
- The alternative two-blowup calculation (both second-blowup
  charts and the unchanged chart) replays symbolically, with
  `K_{Q2} + L2 = -E2` and `H^0(O(-mE2)) = 0` **[exact/standard]**.
- Uniruledness from vanishing plurigenera is the Höring–Peternell
  Theorem 1.2 contrapositive already audited in follow-up 14
  **[standard]**.

## Section 6: realization of the Hodge identification

Lemma 5 was audited in follow-up 14. The remaining step — choose a
Hodge section, realize the resulting maps between curve `H^1`
structures by divisors via Lefschetz (1,1), and compose — is the
same standard argument; the non-algebraic Hodge section is not
itself promoted to a cycle **[standard]**. Nonvanishing at every
embedding for an `E`-linear isomorphism of `E`-lines is field
theory **[standard]**.

## Section 7: surface correspondence

- `C -> A` lands, intertwines `h` with `gamma^7`, and pulls
  character `9e` back to `38e` **[exact]**.
- `q_b, q_c` land on `K_b, S_c`; generic fibre counts are
  `22*2 = 2*22 = 44` **[exact counts on the stated open]**.
- Two-form pullbacks (27) replay by Jacobian determinants in local
  coordinates `(u,x)`, with characters `(6,13)` and `(1,7)`;
  both summands have embedding type `(1,18,1)` **[exact]**.
- Quotient identifications: `q_b` is invariant under
  `<(h,k^-14)>` and `q_c` under `<(h^-7,k)>`, each generator has
  order 44 (one component already has order 44, so the action is
  faithful), and a dominant generically finite invariant map of
  degree 44 has the quotient function field **[standard finite
  Galois theory; this makes the report's degree-confirmation
  argument explicit]**.
- Simplicity/trace: the relevant projected error is stable under
  the algebraic `E`-action (character projectors), and an
  `E`-line has no proper `E`-stable substructure; with a `(2,0)`
  embedding it has no nonzero `E`-stable rational `(1,1)`
  substructure. The quotient trace is `44` on the invariant
  character pairs (`6 - 14*13 = -176`, `-7 + 7 = 0` mod 44)
  **[standard, with the E-stability qualification recorded;
  graph resolutions of the rational maps are implicit]**.
- Pushforward nonvanishing is by Poincaré duality pairing with the
  pulled-back summands and nonzero traces **[paper/standard]**;
  unlike degrees 52/102 there is no explicit integer Jacobian
  coefficient at this step.
- Fermat covers (28)/(29) land (identities modulo the Fermat
  relation, constants reduced by `eta^11=-i`, `rho^2=i`,
  `lambda^11=-1`, `mu=-lambda^6`), their two-form pullbacks are
  nonzero constant multiples of the displayed monomial forms
  (Jacobian coefficients `88 i eta/rho` and `176 lambda^7/nu^3`),
  exponent determinant `-176`, and the characters are permutations
  of `b` and `c` **[exact]**.
- Final step: the algebraic binary join sends the tensor in the
  orbit of `(-b,c)` to `b*(-c)`. This is the exceptional-term
  operation of Shioda–Katsura Proposition 2.4 as explained in the
  report's Section 10 — a different mechanism from the generic-
  product trace `WST-SHIODA-KATSURA-TRACE-1`. The character-side
  vanishing conditions (all entries nonzero, block sums `0 mod
  44`) and Aoki's kappa detector (`kappa(alpha44)=1`, kappa zero
  on the 25 direct standard tuples at 44 and on linear pairs)
  replay exactly **[exact]**; the blowup-diagram identification
  of the exceptional term itself remains **[paper/SK published]**,
  consistent with the still-open substeps recorded for
  `WST-JOIN-DEL-1`.

## Consolidated status

| Obligation | Status |
|---|---|
| Curve spectra, Lemma 2, Hodge types | exact (given regularity criteria) |
| Quotient field and Weierstrass model | exact |
| Proposition 4 uniruledness | paper-proof modulo HP Thm 1.2 |
| Curve generation (Lemma 5) | audited follow-up 14 |
| Surface maps, forms, quotient groups | exact finite layer |
| Simplicity and trace=44 | standard, E-stability recorded |
| Fermat covers and characters | exact |
| Binary join to `alpha44` | SK published exceptional term |
| Machine-verified (Lean) geometry | OPEN |

With the same qualifications as degrees 52/102, this completes the
audit of paper 18's three exceptional carriers at the
exact-finite plus paper-proof level. No universal Hodge claim.

SPDX-License-Identifier: MIT OR Apache-2.0
