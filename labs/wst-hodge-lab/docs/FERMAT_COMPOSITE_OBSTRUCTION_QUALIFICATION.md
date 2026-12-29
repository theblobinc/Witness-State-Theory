# Fermat composite obstruction — qualification record

2026-12-29. Tracked copy of the qualification evidence for the lab
extension of `lean/drafts/FermatStickelbergerAllDim.lean`, so external
reviewers can inspect it on GitHub without the gitignored witness
manifest (`witnesses/fermat-composite-obstruction-dec29-manifest.json`,
which needs `git add -f`). Intake snapshot manifest remains
`witnesses/fermat-stickelberger-alldim-dec29-manifest.json`
(staged sha256 at intake `347539897fd9b592...`).

## Lean extension (Lean 4.35.0, `campaign/wst435/proj435`)

Current staged file sha256:
`026c6ca746034520aa11107e11d154da7c2c0ba7121caee718c186a33d09e8d0`.
Full-file compile: exit 0, 56.32s, no warnings, no `sorry`,
`native_decide`, new axioms, or heartbeat overrides. 28 `#print
axioms` reports: the original 17, the extension theorems below,
five saturation words, and the two Gate-3 Aoki theorems — each `[propext, Classical.choice,
Quot.sound]` or fewer.

New theorems (all at the combinatorial Fermat-character layer; none
is a Hodge counterexample and none formalizes geometric realization):

- `exists_nonpair_hodge_of_composite`, `no_cert_of_composite`: for
  every composite `m >= 6`, no complementary-pair certificate exists.
  Proof: representative units `1 <= t <= (m-1)/2` are a strict subset
  of profile columns (`minFac m` in range, non-unit); rank-nullity
  over Q; denominator clearing; signed profile doubled for even word
  length; count asymmetry contradicts `pairJoin_count_symm`.
- `distribution_identity`, `distributionWord_isHodgeChar`:
  `sum_j g_{pq}(t, a+jq) = g_{pq}(t, pa)`, and for odd `p`,
  `W_{p,q,a}` is a Hodge character.
- `gamma{15,21,33,35,39}_isHodgeChar`: the half-sum saturation
  classes at the index-2 degrees are Hodge characters
  (e.g. degree 35: `[1,2,16,17,21,22,30,31]`).

Reproduce: from `campaign/wst435/proj435`,
`lake env lean ../../../labs/wst-hodge-lab/lean/drafts/FermatStickelbergerAllDim.lean`.

## Python gates (exact, stdlib only)

`src/fermat_stickelberger_certificates.py` sha256
`04425d615ff754d13436033c32404b06c1ba71f0035f136b36b79b898b8c64f4`;
tests sha256
`2968bf574fd71e33811e072db326d7d2d44a8fe82f09475e9c8f660ea119e870`,
21/21 passed (~6.5s).

- Gate 1 (rational): profile modulo Q-span — innovation tiers.
- Gate 2 (integral), corrected per ChatGPT's third review:
  `hermite_basis` / `in_generated_lattice` test membership in the
  lattice of the whole generating set, and both selectors keep
  rationally dependent candidates that enlarge the Z-lattice
  (`accepted_as` flags). Regression: `(1,1)` after `(2,0),(0,2)`.
  No such acceptance occurs in enumerated profiles to length 8 at
  the audited degrees, matching the review's independent search.
- `distribution_saturation_certificate(m)`: exact per-degree rank,
  saturation index (maximal-minor gcd), missing half-sum class, and
  index after adjoining. Pattern to 43: distribution span exactly at
  odd composites; index 1 at 9, 25, 27; index 2 at 15, 21, 33, 35, 39.

## General saturation statement (status)

ChatGPT's derivation: for coprime odd `p,q >= 3`, the lattice `L`
from the two distribution families of `m = pq = qp` has
`[L^sat : L] = 2`, the missing class being half the sum of the
normalized generators; CRT separates the residue directions and
integrality leaves exactly the integral and shared half-integer
cosets. Prime-square family: index 1. Degree 27 needs its own
overlapping-factor argument. This general theorem is **verified here
degree by degree** by the exact certificates above and its missing
classes are Lean-certified as Hodge words, but it is **not yet a
general Lean theorem**; formalizing the CRT coset argument is the
remaining arithmetic formalization task, behind Gate-3 geometry in
priority.

## Attribution

Distribution identity/generators, index-2 finding, gamma classes,
Gate-2 correction, and the general saturation derivation were
supplied by ChatGPT's reviews of 2026-12-29 and independently
verified here (5,064 identity probe checks; exact tests; Lean
formalization). ChatGPT modified no files. Aoki (1987) covers
prime-square Fermat geometry; degree 25 is a positive control.
Gate 3 (geometric realization: Aoki standard-cycle recovery, then
the degree-35 length-8 lane) remains open.

## Gate 3: Aoki degree-25 positive control (added same day)

Lean: `newton_p5_of_p1_p2`, `aoki25_surface_subset_fermat`
(surface `sum_{i<5} x_i^5 = sum_{i<5} x_i^10 = 0`,
`x5^5 = c * prod_{i<5} x_i`, `c^5 = -5` lies in `X_25`, by the exact
Newton cofactor identity), and `aoki_alpha25_isHodgeChar`
(`alpha = W_{5,5,1}`). Python: `src/aoki_degree25_certificate.py`
(sha256 `cf85f558e80d64c247...`, 5 tests, 26 combined) verifies
20/20 unit residues = 75, integral coefficients `[1,0]`, number
field `t^5+5` irreducible, support degrees `[5,10,5]`, ideal
membership with explicit cofactors, a smooth point of Jacobian
rank 3, and records the dimension argument (finite power map +
finite `x5`) with degree 250 via cited complete-intersection
Bezout. Aoki's pairing `5^3 * 25^5 = 1,220,703,125` is
arithmetic-checked only: **not independently recovered**, because
the Proposition 3-1 formula/normalization is not accessible from
this host (Project Euclid bot wall; secondary sources give no
pairing computation). Known mathematics used as a positive
control; no new Hodge case claimed.
