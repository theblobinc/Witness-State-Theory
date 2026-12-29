# Fermat composite obstruction — qualification record

2026-12-29. Tracked copy of the qualification evidence for the lab
extension of `lean/drafts/FermatStickelbergerAllDim.lean`, so external
reviewers can inspect it on GitHub without the gitignored witness
manifest (`witnesses/fermat-composite-obstruction-dec29-manifest.json`,
which needs `git add -f`). Intake snapshot manifest remains
`witnesses/fermat-stickelberger-alldim-dec29-manifest.json`
(staged sha256 at intake `347539897fd9b592...`).

## Lean extension (Lean 4.35.0, `campaign/wst435/proj435`)

Current staged file sha256 (follow-up 11):
`bc4a81e051feb253bcc2f0fb1908680776e2d0095657d884a7346d6506e4a628`
(previous checkpoints `d3405b516ddb...`, 60.62s, 40 reports;
`648723dc4dfd...`, 57.56s, 38 reports).
Full-file compile: exit 0, no `sorry`, `native_decide`, new
axioms, or heartbeat overrides. 47 `#print axioms` reports: the
original 17, the extension theorems below, five saturation
words, the three Gate-3 Aoki theorems, the nine degree-35
length-reduction theorems, the two degree-70 Galois-orbit
theorems, and the seven reversible-correspondence interface
theorems (`reversible_*`, `contractFirst_*`,
`blowup_scalar_70`; abstract linear algebra only, geometric
construction not formalized) — each `[propext,
Classical.choice, Quot.sound]` or fewer.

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
(sha256 `f5ed6a38eb9f183944...`, 7 tests) verifies
20/20 unit residues = 75, integral coefficients `[1,0]`, number
field `t^5+5` irreducible, support degrees `[5,10,5]`, ideal
membership with explicit cofactors, a smooth point of Jacobian
rank 3, and records the dimension argument (finite power map +
finite `x5`) with degree 250 via cited complete-intersection
Bezout. The auxiliary identity
`sum y_i^5 = e1*g1 + e2*g2 + 5*e5` is Lean-formalized
(`aoki_aux_g1_g2_identity`).

Pairing **independently replayed** from the J-STAGE full text
(Corollary 3-5 p.392, Proposition 4-3 pp.393-394, normalization
p.396): with `a_j = p d^{r-1} (r-j-1)! (r+j)!/r!` giving
`s_1 = 25`, `s_2 = -50`, `deg Y = 250`, the intersection blocks are
62,500 / -12,500 / -12,500 / 6,250; parametrized enumeration gives
`#G_0 = 15,625`, `#G_Y = 3,125`; the Fourier sum in `Q(zeta_5)` is
exactly 75,000, hence `eta.eta-bar = 375,000`, repeated-character
mode 0, `omega.omega-bar = 1,220,703,125`, and with scale
`m^p/#G_Y = 3,125` the **normalized projector pairing is 125**.
Qualification: Corollary 3-5, Proposition 3-4 (empty
intersections), and Lemma 3-3 (rational equivalences) are published
geometric inputs replayed arithmetically, not yet independently
geometrically verified or Lean-formalized. Known mathematics used
as a positive control; no new Hodge case claimed.

Admission rule (tensor vs scaling): doubling a signed profile
places it in the generated lattice arithmetically, but a doubled
character word is not automatically twice a cohomology class;
concatenation can be a tensor/juxtaposition product. Proving a
tensor square algebraic does not prove the original factor
algebraic. Gate-3 certificates must therefore state a genuine
descent/cancellation theorem, an explicit correspondence, or a new
cycle -- doubling alone is not admissible geometric evidence.
This is the open point for the degree-35 class
`gamma_35 = [1,2,16,17,21,22,30,31]` (24 units, residue sum 140;
CRT residues mod (5,7) independently recomputed).

Degree-35 update: the six-word length-reduction certificate
(`B + W1..W6 = A + D`) is encoded and verified exactly in
`src/degree35_length_reduction.py` and in Lean
(`degree35_reduction_*`), see
`docs/DEGREE35_LENGTH_REDUCTION.md` for the geometric dependency
ledger (Kang fourfold step abstract-audited; full-proof audit and
lift-descent formalization open).

## Seventh checkpoint (2026-12-29): Kang audit, orbit, hardening

Full-proof audit completed against the publisher PDFs (hashes in
`docs/KANG_TENSOR_FILTRATION_AUDIT.md`): Kang 2015 p. 520 defines
the level filtration as the largest rational sub-Hodge structure of
level `<= i - 2p`; the proof of Prop. 2.2(iv) on p. 522 asserts a
factorwise Künneth equality for that filtration; Kang 2016 eq.
(3.3) consumes Prop. 2.2 for `X^1_m x X^{n-1}_m` at arbitrary `m`.
The equality is false in general (elliptic-curve tensor
counterexample, `src/tensor_level_filtration_counterexample.py`,
3 tests): `F^1 H^1(E,Q) = 0` but `F^1(H^1(E) (x) H^1(E))` contains
the `Q(-1)` diagonal line. Kang's statements are not disproved;
the chain is reclassified `DISPUTED_PROOF_STEP_NOT_ACCEPTED` in
the degree-35 ledger, and `gamma35` algebraicity stays
conditional. Alternative carrier route: `B x 37 = (1,20,24,42,61,62)`,
the degree-70 weighted-quotient rescue seed (replay re-run clean:
det 1400, weights (1,2,2,1,2,3), weighted degree 10, sum 11);
Lean adds `degree70_B_galois_orbit_rescue_seed` and
`degree70_rescue_seed_isHodgeChar`. The generic verifier was
hardened (modulus-parameterized classification, duplicate-name
rejection, valid-nonzero complementary pairs, coefficients computed
from multiplicities, arithmetic/geometric status separated).
Bounded infeasibility reports for degrees 44/51/52 from the review
are recorded as external unreproduced evidence only — no proof
artifact, no impossibility claim.
