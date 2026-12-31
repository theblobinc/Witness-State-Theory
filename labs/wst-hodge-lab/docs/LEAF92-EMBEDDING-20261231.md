# Leaf-92 S1 holes 1+2 — NEEDS_EMBEDDING attacked via the alpha1 invariant ring (Dec 31, 2026)

Work_id: `hodge-leaf92-embedding-20261231`. Lane: main-chat subagent lane,
Dec 31, 2026, America/Whitehorse. Subject: holes 1 (`NEEDS_EMBEDDING`) and 2
(`NEEDS_HOST_EQUATIONS`) of `docs/LEAF92-S1-INSTANTIATION-20261231.md` §3.1–3.2,
for the host `U_alpha1` (smooth projective resolution of
`Q_alpha1 = X^3_114 / K_alpha1`), attacked at the finite/exact level by
character decomposition, per the production routes recorded there.

**Typed outcome: EMBEDDING CANDIDATE FIXED at the finite level, for both
holes' finite content.** The invariant monomials are computed exactly; the
smallest degree whose sections separate the quotient's monomial function
field is `d = 112` (7 monomials, candidate `n = 6`), and the S1 route's
designated degree `d = 114` also separates (17 monomials, candidate `n = 16`
by the S1 §3.1 formula, with the image of `Q_alpha1` contained in the
Fermat-descendant hyperplane, effective span `P^15`). Hole 2's raw material
at `d = 114` is computed: the full binomial relation lattice (rank 12, HNF
basis in §5) and the complete quadratic relation space of the image of `X`
(dimension 55, exactly the binomial quadrics plus the Fermat-descendant
multiples, residual 0). **What remains geometric is listed in §6 and is not
supplied by anything here**: very ampleness / the embedding property on all
strata, line-bundle descent to `Q_alpha1` as a bundle (as opposed to the map
factoring through the quotient), smoothness of the image, the resolution's
charts (hole 3), the form representative (hole 4), and the identification
(hole 5). The monomial data is NOT the embedding's geometric verification.
Leaf 92, R3.H2, and the root remain OPEN.

## 1. Setup and the invariance criterion

Conventions are the tree's own (U15 §0, S1 record §1): the Fermat threefold
`X^3_114 = {x_0^114 + x_1^114 + x_2^114 + x_3^114 + x_4^114 = 0} ⊂ P^4`;
diagonal group `G = {g ∈ (Z/114)^5 : Σ g_i = 0}`; `alpha1 = (1,25,43,57,102)`
(coordinate sum 228 = 2·114), a character of `G` via
`chi_alpha(g) = Σ alpha_i g_i (mod 114)`; `K_alpha1 = ker(chi_alpha1) ≤ G`.

A monomial `x^e` transforms under `g ∈ G` by `ζ^(Σ e_i g_i)`. It is
`K_alpha1`-invariant iff the functional `e·` on `G` vanishes on
`ker(chi_alpha1)`, iff `e·` is a multiple of `chi_alpha1` in the character
group of `G`. The character group of `G` is `(Z/114)^5 / span(1,1,1,1,1)`
(the annihilator of `{Σ g_i = 0}` is exactly the diagonal span: `e_i − e_j`
is killed by testing against `g = ê_i − ê_j ∈ G`). Hence the criterion used
throughout:

> `x^e` is `K_alpha1`-invariant iff `e ≡ m·alpha1 + c·(1,1,1,1,1) (mod 114)`
> for some `m, c ∈ Z/114`; taking coordinate sums forces
> `deg e ≡ 5c (mod 114)`, i.e. `c ≡ 23·deg e (mod 114)` (23·5 = 115 ≡ 1),
> so each degree carries exactly one residue pattern per `m`.

Group facts verified in the driver: `chi_alpha1` is surjective on `G`
(witness `79·(1,0,0,0,−1)`, with `chi = 79·13 = 1027 ≡ 1 (mod 114)`); the
constraint matrix `[[1,1,1,1,1], alpha1]` has rank 2 mod each of 2, 3, 19,
so `|K_alpha1| = 2^3·3^3·19^3 = 114^3 = 1,481,544`, matching U15/S1.

**Verification web (three independent routes, all in the driver).**
(i) Constructive enumeration (`e = rep(m·alpha1 + c·1) + 114k`, `Σe = d`)
against the closed-form count `Σ_m C((d − S_m)/114 + 4, 4)` — agreement at
every degree computed (253 degrees scanned with ≥ 2 invariants, plus all
detailed blocks). (ii) A complete brute-force pass over all monomials of
degree 114 (7.67M, pruned by an independently written membership predicate
that reads `m` off coordinate 0) reproduces the constructive list exactly:
17 monomials. (iii) A group-action check: six explicit elements of
`K_alpha1` (listed in the receipt JSON) are proven to *generate* `K_alpha1`
(the lattice they generate with `114Z^5` has covolume `114^2`, so the
subgroup they generate has order `114^5/114^2 = 114^3 = |K_alpha1|` and is
contained in `K_alpha1`), and every one of the 17 degree-114 monomials is
annihilated by all six generators — a complete invariance verification that
does not pass through the congruence criterion.

## 2. The degree scan

Counts `dim H^0(P^4, O(d))^{K_alpha1}` by the closed formula, all degrees
1..684 (full table in the receipt JSON). Headline values:

| d | 5 | 57 | 112 | 114 | 171 | 228 | 285 | 342 |
|---|---|----|-----|-----|-----|-----|-----|-----|
| count | 1 | 3 | 7 | 17 | 50 | 138 | 285 | 568 |

- The invariant set is first nonempty at **d = 5**: the single monomial
  `x_0 x_1 x_2 x_3 x_4` (invariant under all of `G`, since its character is
  `Σ g_i = 0` on `G`). At every multiple of 5 up to 55 the count is still 1
  (the powers `(x_0 x_1 x_2 x_3 x_4)^j` only); a single section separates
  nothing.
- The smallest degree with ≥ 2 invariant monomials is **d = 57** (3
  monomials: `(0,0,0,0,57)`, `(14,8,32,0,3)`, `(32,2,8,0,15)`), whose ratio
  lattice has rank 2 — no separation.

## 3. Separation of the monomial function field

Let `Λ = {u ∈ Z^5 : Σ u = 0, u ≡ m·alpha1 (mod 114) for some m}` be the
lattice of all `K_alpha1`-invariant monomial rational functions (the
monomial part of the quotient's function field), and `L_d` the lattice
generated by ratios `x^e / x^f` of degree-`d` invariant monomials. `Λ` has
rank 4 and covolume `114^3` (HNF computation; matches the residue-class
count `114^4/114`). `L_d = Λ` is the finite statement that the degree-`d`
monomial map separates the quotient's monomial function field (birational
on the torus part). Computed for every degree ≤ 342 with ≥ 2 invariant
monomials (253 degrees):

- **The smallest separating degree is d = 112** (7 monomials, §4.1):
  `L_112 = Λ`, index 1. Every other degree below 114 with ≥ 2 invariants
  has `rank L_d ≤ 3 < 4` — it does not separate even the monomial function
  field.
- **d = 114 separates** (`L_114 = Λ`, index 1), as do 171, 228, 285, 342.
  In the whole scan there is **no rank-4 non-saturating case**: every
  degree whose ratio lattice has rank 4 already equals `Λ`.

This is a function-field statement only. It does not decide point or
tangent separation on the boundary strata or the singular locus (§6).

## 4. The two embedding candidates

Coordinates are named `y_0, …, y_{N−1}` in the driver's sorted order.

### 4.1 d = 112 — the smallest separating degree (7 sections, n = 6)

`c = 68`. The 7 invariant monomials (label `m`, exponent vector `e`):

| y | m | e |
|---|---|---|
| y_0 | 49 | (3, 39, 9, 11, 50) |
| y_1 | 52 | (6, 0, 24, 68, 14) |
| y_2 | 53 | (7, 25, 67, 11, 2) |
| y_3 | 57 | (11, 11, 11, 11, 68) |
| y_4 | 71 | (25, 19, 43, 11, 14) |
| y_5 | 81 | (35, 41, 17, 11, 8) |
| y_6 | 89 | (43, 13, 19, 11, 26) |

The ideal of `X` begins in degree 114, so these 7 sections are linearly
independent on `X` as well as on `P^4`: the monomial map is
`Q_alpha1 → P^6`, candidate **`n = 6`**, with `L_112 = Λ`.

### 4.2 d = 114 — the S1 route's degree (17 monomials, n = 16, effective span 15)

`c = 0`, so `e ≡ m·alpha1 (mod 114)`. The 17 invariant monomials are the 5
pure powers `x_i^114` (`m = 0`, the `Σk = 1` lifts of the zero residue) and
exactly 12 mixed monomials, one for each `m` with `Σ rep(m·alpha1) = 114`:

| y | m | e | | y | m | e |
|---|---|---|---|---|---|---|
| y_0 | 0 | (0,0,0,0,114) | | y_9 | 24 | (24,30,6,0,54) |
| y_1 | 0 | (0,0,0,114,0) | | y_10 | 28 | (28,16,64,0,6) |
| y_2 | 0 | (0,0,114,0,0) | | y_11 | 32 | (32,2,8,0,72) |
| y_3 | 0 | (0,114,0,0,0) | | y_12 | 38 | (38,38,38,0,0) |
| y_4 | 6 | (6,36,30,0,42) | | y_13 | 46 | (46,10,40,0,18) |
| y_5 | 8 | (8,86,2,0,18) | | y_14 | 56 | (56,32,14,0,12) |
| y_6 | 14 | (14,8,32,0,60) | | y_15 | 64 | (64,4,16,0,30) |
| y_7 | 16 | (16,58,4,0,36) | | y_16 | 0 | (114,0,0,0,0) |
| y_8 | 19 | (19,19,19,57,0) | | | | |

(The remaining `m` have `Σ rep(m·alpha1) ∈ {228, 342}` — 63 and 38 values —
and first contribute at degrees 228 and 342.) The 17 monomials are distinct,
hence linearly independent over `ℚ` in `H^0(P^4, O(114))`: by the S1 §3.1
formula the descended embedding has **`n := dim − 1 = 16`**, coordinates
`y_0..y_16`. On `X` there is exactly one linear relation among them — the
Fermat descendant `y_0 + y_1 + y_2 + y_3 + y_16 = 0` (the degree-114 piece
of the ideal of `X` is `ℂ·(Σ x_i^114)`, and all five pure powers are in the
list) — so the sections span a 16-dimensional space on `X` and the image
of `Q_alpha1` lies in that hyperplane: **effective span `P^15`**. And
`L_114 = Λ`: the map separates the monomial function field.

## 5. Hole 2 raw material at d = 114

Relations are computed for the 17 coordinates of §4.2.

**Binomial relation lattice.** The lattice `ker(E) ⊂ Z^17` of the exponent
matrix `E` (5×17) — all binomial relations of the monomial map, in every
degree — has rank 12 (= 17 − 5). An HNF basis (rows are relation vectors in
the `y_0..y_16` coordinates):

```
[-2, 1, -1, -2, 5, 1, 0, 0, -2, 0, 0, 0, 0, 0, 0, 0, 0]
[-2, 1, -1, -1, 4, 0, 1, 0, -2, 0, 0, 0, 0, 0, 0, 0, 0]
[-4, 2, -2, -3, 10, 0, 0, 1, -4, 0, 0, 0, 0, 0, 0, 0, 0]
[-7, 3, -4, -5, 19, 0, 0, 0, -6, 0, 0, 0, 0, 0, 0, 0, 0]
[1, 0, 1, 1, -4, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0]
[-3, 2, -2, -2, 8, 0, 0, 0, -4, 0, 1, 0, 0, 0, 0, 0, 0]
[-1, 1, 0, 0, 1, 0, 0, 0, -2, 0, 0, 1, 0, 0, 0, 0, 0]
[0, 1, 0, 0, 0, 0, 0, 0, -2, 0, 0, 0, 1, 0, 0, 0, 0]
[-2, 2, -1, -1, 5, 0, 0, 0, -4, 0, 0, 0, 0, 1, 0, 0, 0]
[1, 1, 1, 1, -3, 0, 0, 0, -2, 0, 0, 0, 0, 0, 1, 0, 0]
[-1, 2, 0, 0, 2, 0, 0, 0, -4, 0, 0, 0, 0, 0, 0, 1, 0]
[7, 0, 5, 6, -19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
```

**Smallest binomial relations** occur at y-degree 2: 38 collision relations
among the `C(18,2) = 153` products `y_a y_b`. Examples (verified by the
exponent sums in §4.2's table):

- `y_3 y_6 = y_4 y_5` (both `(14,122,32,0,60)`)
- `y_0 y_12 = y_4 y_11` (both `(38,38,38,0,114)`)
- `y_3 y_7 = y_5^2` (both `(16,172,4,0,36)`)
- `y_4 y_7 = y_5 y_6` (both `(22,94,34,0,78)`)

At y-degree 3 there are 506 collision relations among triple products
(counted with the redundancy of the collision enumeration; the split into
quadric consequences versus genuinely cubic binomials was not computed).

**Quadratic relation space of the image of X.** The space of quadrics in
`y_0..y_16` vanishing on the image of `X` (equivalently: coefficient
vectors whose degree-228 expansion in `x` lies in the Fermat ideal's
degree-228 piece `F · H^0(X, O(114))^{K_alpha1}`, computed exactly over `ℚ`
via the 138 invariant monomials of degree 228) has **dimension 55**, and is
*exactly* spanned by the 38 binomial quadrics above together with the 17
Fermat-descendant multiples `(y_0 + y_1 + y_2 + y_3 + y_16)·y_j`,
`j = 0..16`: the 55 special vectors have rank 55 in the kernel, residual 0.
So at the quadratic level the image of `X` (hence of `Q_alpha1`) in the
§4.2 coordinates is cut out by the toric binomials and the Fermat
descendant alone — no further quadrics exist. Not computed: the relation
spaces in y-degree ≥ 3 for the image of `X` (an elimination problem, not
monomial combinatorics), and the ideal of the resolution's image.

## 6. What remains geometric (not supplied by this computation)

1. **Very ampleness / embedding property.** `L_d = Λ` separates the
   monomial function field (torus orbits). Whether the monomial map is a
   closed embedding of `Q_alpha1` — point and tangent separation on the
   coordinate-vanishing strata and on the singular locus of the quotient —
   is not decided by any lattice computation and remains open for both
   candidates (d = 112 and d = 114).
2. **Bundle descent.** The maps above factor through `Q_alpha1` because
   their coordinate functions are `K_alpha1`-invariant. Whether `O(d)`
   descends to a line bundle on `Q_alpha1` (triviality of the stabiliser
   characters at fixed points) is a separate statement, not checked here.
3. **Smoothness of the image** and the passage from `Q_alpha1` to the
   resolution `U_alpha1` inside the embedding: untouched.
4. **Hole 3 (NEEDS_RESOLUTION_CHARTS)**: untouched; it is now posed inside
   concrete coordinates (P^6 via d = 112, or P^16/P^15 via d = 114).
5. **Hole 4 (NEEDS_FORM_REPRESENTATIVE)** and **hole 5
   (NEEDS_IDENTIFICATION)**: untouched; both must now be produced in one of
   the two coordinate systems named here.
6. **Holes 6–7 (chain terms, simplex period)**: untouched, downstream.

## 7. Receipts

- Driver: `driver.py`, sha256
  `c516d96f70c189e00c96a7b9e1148ed3d8507ff6e47841034927f726698fcbc2`,
  staged on the recurrence share at `leaf92-embedding-20261231/driver.py`
  (stdlib-only exact integer arithmetic; deterministic output).
- Runs: prod3 (`tbi-production-3`) rc 0 and vm1 rc 0, outputs
  byte-identical, sha256
  `accec1f54d15fe60d97431887e344614725203be2c0c4fab732819b4ae5a299f`
  (`out-prod3.json`, `out-vm1.json` in the same staging folder). Nothing
  was computed on prod4 beyond light reads.
- A copy of the receipt JSON is in the tree at
  `results/leaf92-embedding-20261231.json` (same sha256).
