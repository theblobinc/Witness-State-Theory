# Fermat-114 bridge obligation — Amendment 2 (Dec 31, 2026)

Work id: `leaf92-rescope-20261231`. This amendment is a new document. It does
not edit the original bridge-obligation specification
(`docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md`, sha256 `3cedf3143ebc03e69d7e08620c81236673c787ce53c5d99f1e89a5cfa3a4353f`)
or Amendment 1
(`docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-AMENDMENT-20261230.md`, sha256 `e34e311c5c2b7924c41c0500fa424ee5f8e8aa609f82ea14c473415192a955f1`).
It records that the Pham seed test has discharged step 1 of the obligation
and restates step 2 as the precise realization obligation it now is.

## Step 1 — DISCHARGED at the profile / Betti level (level (iii))

The gamma-lambda span question left open by Amendment 1 is answered YES in
the profile model over Q(zeta_114). The deciding computation is the Pham seed
test (`docs/FERMAT-114-PHAM-SEED-TEST-20261231.md`, sha256
`bc13e34e982957bdb540c7e9f8e218a1f035419f980a68b981e1384fa9d4ca7b`; results
`results/fermat114-pham-seed-test-20261231.json`, sha256
`f292c18ee3c249c8a13012b770ee594ef960d4dd0fd5610fca1c3009483eae5c`; script
`src/fermat114_pham_seed_test.py`, sha256
`29a3120e4de46d886e5414f44338e901d27ee58c8db4be4351163b8dd753e6f5`),
run in exact arithmetic on prod3 and vm1 with byte-identical results.

The witness data, for each of the three exceptional orbits O with
representatives (1,7,78,79,86,91), (1,13,43,72,103,110), and
(1,13,43,80,102,103):

- The marked class is c_O = (g_0^76 - g_0^38) z_O, and its signed profile
  satisfies profile(c_O) = -gamma * V_O exactly over Q(zeta_114), where
  V_O = sum_u chi_3(u) p(u*a) is the rational twisted orbit sum and
  gamma = zeta_114^38 - zeta_114^76 with gamma^2 = -3.
- The pairing with the obstruction vector is profile(c_O) . z_lambda =
  -72 gamma, which is nonzero, for all three orbits. (The rational orbit
  component sum_u p(u*a) pairs to 0, as it must; the chi_3-twisted component
  is the one that carries the pairing.)
- The decomposition is profile(c_O) = -(81 gamma / 5) * z_lambda - gamma * q_O
  with q_O in the quadruple span Q4 (verified: the quadruple-span pairing
  matrix annihilates q_O and lambda(q_O) = 0). Hence the functional induced
  by profile(c_O) equals -(81/5) gamma * lambda modulo the quadruple span:
  gamma-lambda lies in the span of the carried families' functionals once
  the Pham-marking classes are carried, with explicit witness profile(c_O)
  and quotient coefficient -81 gamma / 5.
- Pham's independently recorded value l_O(c_O) = 216 is reproduced inside
  the profile model (profile(c_O) . (gamma z_lambda) = 216), which also
  pinned the g_0 sign convention; the conjugate convention negates the
  values and does not affect nonvanishing.

Step 1 therefore stands DISCHARGED in its corrected (gamma-lambda) form at
the Betti level (iii). The witness c_O is marked Betti data from the Pham
construction. It is not an algebraic cycle, and nothing in this discharge is
at level (iv).

## Step 2 — restated as the explicit realization obligation

Step 2 is now exactly the following. Exhibit an algebraic cycle Z on the
Fermat fourfold X^4_114 whose signed profile equals profile(c_O) for one of
the three exceptional orbits above — or, in place of exact equality, a named
nonzero rational multiple of profile(c_O), or a named Galois conjugate of it,
provided the exhibited profile's z_lambda-component is the corresponding
named scalar multiple or conjugate of -72 gamma, stated explicitly in the
exhibiting record.

Acceptance checks for any claimed discharge of step 2:

- (A1) Profile equality is computed in exact arithmetic and reproduced
  cross-node (prod3 and vm1) with byte-identical results.
- (A2) The cycle is given by an explicit construction — a join construction,
  a carrier-certificate reconstruction, a literature identification, or new
  geometry — and the construction carries its own verification receipts.
- (A3) Algebraicity is established by the construction itself: the exhibited
  object is an actual algebraic cycle on X^4_114, not marked Betti data and
  not a profile-model class.
- (A4) The z_lambda-component check is stated and verified: the pairing of
  the exhibited profile with z_lambda equals -72 gamma, or the named scalar
  multiple or Galois conjugate of it declared in the exhibiting record.

Three lanes are attacking step 2 in this form: the join construction
(work id `fermat114-join-realization-20261231`), the carrier reconstruction
(work id `fermat114-carrier-realization-20261231`), and the literature
identification (work id `fermat114-shioda-identification-20261231`).

## Status after this amendment

Leaf 92 (`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`) remains OPEN. R3.H2
remains OPEN. The root remains OPEN. Step 1 is discharged at level (iii)
only; step 2 — one algebraic cycle realizing the now-explicit profile — is
the whole of what remains on this bridge, and no part of it is discharged by
anything recorded here.
