# Fermat-114 Gysin/cup self-production — leaf-92 obligation (a)

Work identity: `hodge-f114-gysin-cup-ours-20261231`. Date: 2026-12-31.
Lane: self-production. Purpose: compute ourselves the datum that leaf-92
obligation (a) was missing — the two supports' Gysin and cup data for the
mixed divisor in the finite Betti/profile model — instead of waiting for
any peer lane, and put the result through the leaf-92 acceptance harness
at the A3 bar. The Dec31g intake named the deciding test: an independently
constructed divisor/period matching or refuting the 114 predicted
pairings of the upstream `mixed/` package. This record is that test.

Upstream material (formal-research commits 793e96f6 `join/` and 3af8829a
`mixed/`, intaken as `docs/OMA_DEC31E_INTAKE.md` and
`docs/OMA_DEC31G_INTAKE.md`) is used as input data with attribution. Every
number below was recomputed by our own independently written driver
`src/f114_gysin_cup_driver.py` (Python standard library only, exact
integer/rational arithmetic; Φ_114 computed from scratch by recursive
factorisation of x^114 − 1; traces computed as Galois sums and
cross-checked against the product formula
∏_{p∈{2,3,19}} (p−1 if p|n else −1) for all 114 exponents). The driver ran
detached on prod3 and on vm1; the two core receipts are byte-identical
(sha256 `a23f1e57c41d4923fad1b20260c694bfba457949abf2eda21082b87cb88ee806`,
also identical to a third run on the local VM), and the harness outputs
are byte-identical across the two nodes (sha256
`893c100c76ff2a1577a5022ccae3926a042ea6bc9b726ca7124b89625bfdf1ba`),
with the harness's own `--compare` mode returning
`{"A1": "PASS", "byte_identical": true}`. Our Φ_114 also agrees
coefficient by coefficient with the harness module's `PHI_ASC`.

## 1. The cross matrix C (Dec31e join model) — COMPUTED-BY-US

With A_jk = Tr(ζ^{j+k}), M_jk = Tr((1−2ζ^19)ζ^{j+k}) in ℚ(ζ_114):

- A·C·A = M/114 holds entry by entry for C = A^{−1}MA^{−1}/114.
- (A^{−1}M)^2 = −3I exactly (the −γ multiplication operator).
- C is symmetric; the lcm of its entry denominators is exactly 2166.
- **2166·C reproduces the upstream `tensor.csv` at all 1,296 entries
  (zero mismatches); 235 entries are nonzero.**
- det(2166·C) = 361 and rank over 𝔽_19 is 34; since every elementary
  divisor divides 361 = 19², the Smith diagonal is forced to be
  [1 ×34, 19, 19] — the upstream Smith claim confirmed without running a
  Smith algorithm.
- The Fourier diagonalisation P C P^T was computed directly in ℚ(ζ_114)
  for all (u, u′) with u ≤ u′ (symmetry covers the rest): diagonal
  entries −σ_u(γ)/114, off-diagonal entries 0 — **zero mismatches**.
  P^TP = A was also verified by explicit trace sums.

## 2. Factor Pham Grams and the section control — COMPUTED-BY-US

The factor Grams X (word a = (1,25,43,57,102)) and Y (word
b = (39,63,68,80,92)) were built from the simplex shift multisets
∏(1−T^k) over ℤ with the trace table: both are antisymmetric with
nonzero determinant (det X = det G =
288663626346232989436917402140875430158898963923547887690290561024;
det Y = 11636034958735032166924075841251447518799351583251569).

- **Section contraction: Tr(C^T X C Y^T) = 7/57, and
  Tr(C^T X C Y^T)·114² = 1596 exactly** — the Dec31e source-square
  identity (−1596/d^10 in the model's normalisation) reproduced from
  our own C, X, Y.
- The redundant-lift control of MIXED.md/check_section.py was replicated
  with our matrices: for (X, m=2) and (Y, m=−3), S = F^T(FF^T)^{−1}
  satisfies FS = I, S = [I; mI]/(1+m²), and diag(Q,Q)F^T = F^TQ; the
  lifted tensor S_1 C S_2^T pulls back to C exactly.

## 3. The Dec31g deciding test — the 114 predicted pairings

The integral mixed class is
𝒟_r = Σ_{j=0}^{113} (U_{j+r+76} − U_{j+r+38}) ⊠ V_{−j}, with per-factor
kernels ⟨U_i,U_p⟩ = −m·x_{p−i}, ⟨V_j,V_q⟩ = −6·y_{q−j}, where
x = ∏_{i∈a}(1−T^i), y = ∏_{i∈b}(1−T^i), z = x·y in ℤ[T]/(T^114−1), and m
is the generic degree of the first resolution map. We computed x, y by
full polynomial expansion followed by cyclic reduction, and z two
independent ways (cyclic convolution x·y, and direct cyclic expansion of
the combined word β = a+b): the two z's agree; x and y are
antisymmetric, z is symmetric, as required.

**Pairing table.** For every (p, q) ∈ (ℤ/114)² — all 12,996 pairs — the
pairing 𝒟_0·(U_p⊠V_q) was computed by explicit summation over the 114
summands of 𝒟_0 against the two kernels (with the odd×odd interchange
sign). Findings:

- The value depends only on s = p+q mod 114 (no inconsistency in
  12,996 values).
- It equals the closed form −6(z_{s−76} − z_{s−38}) at all 114 values
  of s.
- **It reproduces the upstream published table (logs/check_integral.log)
  at all 114 entries — zero mismatches.** The entry-by-entry comparison
  is in the receipt (`partG_table_mine` vs `partG_table_upstream`,
  `partG_table_mismatches_vs_upstream` = []). Anchors: T[0] = 0,
  T[38] = +42, T[76] = −42 per unit m; gcd of all entries = 6.

**Gram.** For every δ ∈ 0..113, 𝒟_0·𝒟_δ was computed by brute-force
contraction over the 228×228 support pairs (51,984 kernel products per
δ, 5.9M in total). It agrees at all 114 values with both the convolution
shortcut −684·m·(2z_δ − z_{δ−38} − z_{δ+38}) and with **−18·m·G_{−δ}**,
where G is the Dec31e period Gram — which we also recomputed from
traces and found equal to the staged `gram.csv` at all 1,296 entries.
In particular the 36×36 block 𝒟_i·𝒟_j = −18·m·G_ij matches
−18·gram.csv entry by entry, and **𝒟_0² = −9576·m** (G_00 = 532,
det G ≠ 0, recorded in the receipt). The sorted marked image multiplier
6·114^8 = 171155185324033536 reproduces the upstream log value. The
label inventories recompute as 54 first-quotient lines, 110
second-quotient lines, 36 unit lines, and the age sums [228, 342] hold
for every unit; the degree bound 24!/(7!·2!·3!·12!) = 21,416,915,520
recomputes exactly.

Verdict on the Dec31g predictions: **CONFIRMED by independent
construction at the level of the finite Betti/profile model** — every
predicted pairing and the full Gram are reproduced by our own driver
from the character words alone. What this does and does not say is
scoped in §5.

## 4. The acceptance harness

The package `witnesses/leaf92-acceptance-harness-20261231/join-mixed-divisor-orbit1.package.json`
(candidate `join-mixed-divisor-orbit1-20261231`, claim level
`step2_discharge`, construction type `join_construction`) carries:

- explicit_terms: one `pham_marked_orbit` term for the exceptional
  orbit representative (1,7,78,79,86,91) — the unique harness term type
  whose recomputed coefficients are ζ^{76u} − ζ^{38u} = −σ_u(γ), which
  are exactly the coefficients the ordered join-plus-transfer
  construction produces at every marked line (Dec31e TRANSFERS.md), and
  exactly the coefficients of the marked image of 𝒟_0 under the sorted
  join (T(Ψ_1⊗Ψ_2)𝒟_0 = 6md^8(t_0 − 2t_19) with separator −72γ);
- claimed_profile: profile(c_O) as a field vector, recomputed by our
  driver's independent implementation of the harness term semantics and
  verified equal to the Pham seed package's claimed profile (it is
  γ × the same rational vector);
- stated_pairing: −72γ with relation `equal_to_minus72gamma`;
- algebraicity basis `by_construction`, with algebraic_data carrying the
  explicit 𝒟_0 expansion, the U/V cylinder formulas, the full pairing
  table, and the supports' defining data (ruled 25-equation system;
  27-line curve; curve-centre reduction).

Harness result on both nodes (byte-identical outputs): **A1 PASS**
(local profile equality on both nodes, sealed by `--compare`:
byte-identical, A1 PASS), **A2 PASS**, **A3 PASS** ("explicit algebraic
data present and the class was computed by the harness's own exact
routines from the package's explicit terms; no citation carries the
algebraicity"), **A4 PASS** (recomputed pairing with z_λ is exactly
−72γ, i.e. the field vector 72 − 144ζ^19, and the declared relation
`equal_to_minus72gamma` holds). **The package passes A1–A4 at the A3
bar, discharging the computational side of obligation (a)'s join seed
at the harness's own standard.** The scope of that discharge is exactly
the harness's: a package-level algebraic construction in the finite
Betti/profile model. The geometric inputs the model rests on are listed
as REDUCED in §5 — they are not discharged by this lane and are not
smuggled into the A3 basis (the package's algebraicity detail names
them as peer claims).

## 5. Per-component verdicts

- Cross matrix C, its diagonalisation, Smith data: **COMPUTED-BY-US**
  (receipts, §1).
- Factor Pham Grams X, Y; section contraction 1596; lift control:
  **COMPUTED-BY-US** (§2).
- The 114 predicted pairings and the Gram −18·m·G of the integral mixed
  class: **COMPUTED-BY-US** — reproduced entry by entry by explicit
  summation and brute-force contraction (§3). The Dec31g table is
  confirmed, not refuted, at every entry.
- The acceptance package at the A3 bar: **COMPUTED-BY-US / DISCHARGED
  at the harness standard** — A1–A4 all PASS on prod3 and vm1 with
  byte-identical outputs (§4).
- The geometric identifications underneath the finite model remain
  **REDUCED** to named non-finite inputs, unchanged by this lane: (i)
  the existence of the first resolution with the stated curve centres
  and the cylinder scalar Ψ_1Ψ_1^t = −m·d³P_1 (the integer m itself is
  only bounded, 1 ≤ m ≤ 21,416,915,520 — upstream's own statement; it
  cancels from every pairing ratio and from the sorted output); (ii)
  the second factor's split cylinder Ψ_2Ψ_2^t = −6d³P_2 for the
  explicit 27-line curve (Dec31f, finite checks replayed by the Hodge
  cron, geometric argument a peer claim); (iii) the identification of
  the finite model's Gysin/cup data with the geometric Gysin/cup data
  of the actual supports (the per-factor kernel identity
  ⟨PD(A^iδ), P_1PD(A^pδ)⟩ = x_{p−i}/d³ is the Pham-model input whose
  downstream consequences — the whole of §§1–3 — are what we verified);
  (iv) the transfer correspondences of Dec31e TRANSFERS.md as geometric
  correspondences (their finite coefficient output −σ_uγ is what the
  harness term encodes, and it is verified). No component is
  OBSTRUCTED: every finite step in the chain was carried out.

## 6. Files

- Driver: `src/f114_gysin_cup_driver.py`, sha256 `fa8ba9b30eefcf53f11f08f6df4e0a52bf55e99baeffa2f602bda9e1e29a0f6b`.
- Receipts: `results/f114-gysin-cup-20261231/receipt.json` (the
  byte-identical core receipt, sha256
  `a23f1e57c41d4923fad1b20260c694bfba457949abf2eda21082b87cb88ee806`),
  `results/f114-gysin-cup-20261231/out-join-prod3.json` and
  `out-join-vm1.json` (byte-identical harness outputs, sha256
  `893c100c76ff2a1577a5022ccae3926a042ea6bc9b726ca7124b89625bfdf1ba`),
  and `results/f114-gysin-cup-20261231/compare-result.json` (the
  harness `--compare` output). The final package as run has sha256
  `27d588ae7c44b5b877de9c4a2007124b23ebfda52f1d321fed08aa1bd8a70d87`.
  Note on process: the first pair of node runs read
  `check_integral.log` while its final append chunk was still
  propagating (the receipts recorded the sha of the 750-byte prefix);
  the table line sits inside that prefix, so no comparison was
  affected, and both nodes were re-run against the quiescent staging —
  the receipts landed here are the clean second runs, whose input
  hashes match the landed inputs exactly.
- Package: `witnesses/leaf92-acceptance-harness-20261231/join-mixed-divisor-orbit1.package.json`.
- Staging (recurrence share): `f114-gysin-cup-20261231/` with the
  driver, runner, upstream data files (gram.csv sha256
  `abb99ee506ab755ba34709a8678e3284b3b5ca5ddffb77db5d47ccae73e224c4`,
  tensor.csv sha256 `98b59b519ddf6011d25935aac49bedabb3058c1db0fff0692b532fcbe3e95be1`,
  check_integral.log sha256
  `5b7d084566422d4200a8936385ae85da66239fb8842f76442487f4124962f229`)
  and per-node logs.
