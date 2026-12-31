# LTS qualification — R1 cascade repair, second round (the six genuine failures of the coefficient-repair lane)

- Work id: `hodge-r1-cascade2-repair-20261231`
- Date: Dec 31, 2026
- Lane: follow-on to `hodge-r1-coeff-repair-20261231` (record: `docs/LTS-QUALIFICATION-R1-COEFF-REPAIR-20261231.md`). That lane qualified the coefficient target, recompiled the 44-file cascade it gates, qualified 13, and left six genuine failures plus 25 artifacts blocked behind the two failing reduction files.
- Toolchain: Lean 4.35.0, pinned Mathlib `56a00585`, image `wst-lean:v4.35.0`, all compilation on prod3 (10 parallel podman runners, dependency order). Nothing heavy ran on prod4. All repairs were made on fresh staging copies on the recurrence share (`lts-r1cascade2-20261231/`); no tree original and no peer in-flight file was edited.
- Qualification bar (unchanged): compile rc 0, then an axiom audit of the artifact's main theorem (`OMA.<module>.main` for reductions, `OMA.solution` for proof files) depending on exactly {propext, Classical.choice, Quot.sound} with sorryAx absent.

## 1. Result

**All 31 remaining artifacts are QUALIFIED.** The two root reduction files were repaired and verified standalone first; the 25 blocked artifacts then compiled in dependency order; the four chain-end proof files were repaired and qualified. There are no FAILED-GENUINE files, no STILL-BLOCKED files, and no meaning-change stops in this lane: every repair is a proof-body repair against toolchain/library drift, and every statement is preserved verbatim.

The R1 route now stands at **70 of 100 qualified** (39 after the coefficient-repair lane, plus the 31 completed here). The remaining 30 R1 artifacts were not part of either lane's recompile set.

Repairs were needed in 15 of the 31 files; the other 16 are byte-identical to the originals and qualified unchanged once their dependencies were repaired. The 15 repaired files are landed in `labs/wst-hodge-lab/lean/oma-repairs/` under their basenames (sha table in §6). During landing, one repaired file was initially copied under a wrong, near-identical filename and an unmodified namesake file was copied in its place; a full sha audit of the landing directory caught both, the correct file was copied, and the stray file was removed. The directory now holds exactly the coefficient lane's repaired target plus this lane's 15 repaired files, each sha-verified against the qualified staging copy.

## 2. The two root blockers

### Root A — `OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean` (gated 14)

Sole error: line 895:77, "No goals to be solved". In lemma `pull_exterior`, the term `(by simp; decide)` was supplied for a side condition that `simp` already closes, so the trailing `decide` had no goal. Repair: `(by simp; decide)` → `(by simp)` (one occurrence). Standalone re-verification before the cascade: compile rc 0 in 66.5 s, audit rc 0, axioms exactly {propext, Classical.choice, Quot.sound}, sorryAx absent. **QUALIFIED.**

### Root B — `OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean` (gated 11)

Sole error: line 177:28, "Function expected" at a `Finset.prod_le_prod` application in `arithmetic_minor`. The pinned Mathlib's `Finset.prod_le_prod` takes a single hypothesis (and requires a `MulLeftMono` instance that ℝ does not have); the two-hypothesis ℝ form now lives at `Finset.prod_le_prod₀`, whose signature was confirmed by a `#check` probe and a faithful calc-step replica before any edit. Repair: `Finset.prod_le_prod ` → `Finset.prod_le_prod₀ ` (one occurrence, both hypotheses unchanged). Standalone re-verification: compile rc 0 in 59.4 s, audit clean. **QUALIFIED.**

## 3. The four chain-end proof files

- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean` — 11 sites of `contDiff_apply ℝ ℝ <idx>`: the pinned Mathlib's `contDiff_apply` takes the family explicitly, so each site now reads `contDiff_apply ℝ (fun _ => ℝ) <idx>` (form probe-verified in the `smooth_base` shape, at both `⊤` and variable orders, and in `.smul` composition). **QUALIFIED.**
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean` — three classes: 3 `contDiff_apply` sites (same fix); one `(by simp; decide)` → `(by simp)` (line 624, "No goals"); and the `Finsupp.mapDomain_apply` rewrite in `stdSimplex_map_eq_affSimplex` (see §5d). **QUALIFIED.**
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean` — same three classes: 3 `contDiff_apply` sites; two `(by simp; decide)` → `(by simp)` (lines 620, 2273); one `mapDomain_apply` block. **QUALIFIED.**
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean` — a single `contDiff_apply` site (line 2259). **QUALIFIED.**

## 4. What the unblocked cascades surfaced

The 25 blocked files had never been compiled, so unblocking them exposed further drift of the same classes. Four files failed in the first cascade round; each was repaired with the probe-verified form and the cascade re-run:

- `OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean` — `Finset.prod_le_one` two-hypothesis call (line 401) → `Finset.prod_le_one₀`.
- `OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean` — three `Finset.prod_le_prod` calls (lines 401, 411, 428) → `Finset.prod_le_prod₀`.
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H2.lean` — one `Finset.prod_le_prod` call (line 27) → `₀` form; and `Finset.prod_lt_prod_of_nonempty hpos_all (fun v _ => hv_lt v) hne` (line 257) remapped to `Finset.prod_lt_prod₀ hpos_all (fun v _ => (hv_lt v).le) ⟨⟨0, hs⟩, Finset.mem_univ _, hv_lt _⟩` (see §5e).
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H3.lean` — two `apply prod_le_prod (fun _ _ => norm_nonneg _)` sites (lines 90, 100; the first had failed with a missing `MulLeftMono ℝ` instance) → `apply Finset.prod_le_prod₀ …`.

Three further latent sites of the same classes were found by scanning the still-blocked files and repaired before their first compile: a `refine Finset.prod_le_prod … ?_` in `OMAReductions/R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean` (line 164) and two bare `prod_le_one` calls in `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean` (line 661) and `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H2.lean` (line 144), all → the `₀` forms.

The final round surfaced one more class in two files — the MvPolynomial coefficient API (§5f):

- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean` — `MvPolynomial.coeff (e p) P` (line 122) → `P.coeff (e p)`.
- `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean` — four `coeff d.val P` → `P.coeff d.val` (lines 56, 57, 65, 66) and `rw [coeff_zero]` → `rw [MvPolynomial.coeff_zero]` (line 69).

## 5. Repair classes (all statement-preserving, proof-body only)

(a) **Trailing `decide` after a closing `simp`** — `(by simp; decide)` → `(by simp)`. 4 sites in 3 files.
(b) **`Finset.prod_le_prod` / `Finset.prod_le_one` → `₀` forms** — the two-hypothesis ℝ versions were renamed with a `₀` subscript in the pinned Mathlib; the unsubscripted names now denote single-hypothesis lemmas for canonically ordered / cancel monoids. 11 sites in 8 files (term, `refine`, and `apply` positions).
(c) **`contDiff_apply` family insertion** — `contDiff_apply ℝ ℝ i` → `contDiff_apply ℝ (fun _ => ℝ) i`. 18 sites in 4 files.
(d) **`Finsupp.mapDomain_apply` sum form** — the lemma now states `(mapDomain f x) b = x.sum fun a m => (Finsupp.single (f a) m) b` and no longer takes the injectivity argument. The single rewrite line in `stdSimplex_map_eq_affSimplex` was replaced by a `have` proving `(mapDomain i.succAbove (equivFunOnFinite.symm t.val)) (i.succAbove a₀) = t.val a₀` via `rw [Finsupp.mapDomain_apply, Finsupp.sum_eq_single a₀]` with `simp` side-goal discharges (using `Fin.succAbove_inj`), followed by `rw [hmd]`; the original `change` line and the rest of the proof are untouched. 2 sites in 2 files. A simp-only alternative was probe-tested and rejected (it leaves a `t a₀ = 0 → 0 = t a₀` goal).
(e) **`Finset.prod_lt_prod_of_nonempty` → `Finset.prod_lt_prod₀`** — the unsubscripted lemma now targets cancel monoids (a two-argument replica over ℝ fails: no `IsOrderedCancelMonoid ℝ` instance — probe-negative, recorded). The ℝ form takes (0 < f pointwise), (f ≤ g pointwise), and an explicit strict witness; the call was remapped accordingly, reusing the file's own `hne` witness term `⟨0, hs⟩`. 1 site.
(f) **MvPolynomial `coeff` argument-order flip** — in the pinned Mathlib, coefficient extraction is `coeff p m` / `p.coeff m` (polynomial first), the constant `MvPolynomial.coeff` no longer exists, and `coeff_zero` is the protected function-form lemma `MvPolynomial.coeff_zero : (0).coeff = 0`. 5 sites in 2 files.

Every fix form was verified standalone in a probe file against the pinned Mathlib before it was applied to a staging copy (probes `p0`, `p1`, `p1b`, `p1c`, `pC1`, `p2`, `p2b`, `p2c`, `p3a`, `p3b`, `p3c` in the staging `probes/` directory, including the two negative results noted in (d) and (e)).

## 6. Per-file verdicts and hashes

All 31 files: **QUALIFIED** (compile rc 0; audit rc 0; axioms exactly {propext, Classical.choice, Quot.sound}; sorryAx absent). "Original sha" is the file as received (predecessor staging copy, identical to the tree original); "repaired sha" is the qualified staging copy. UNMODIFIED files qualified byte-identical.

| File | Original sha256 | Qualified sha256 | |
|---|---|---|---|
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1.lean | 87c39e36a48ac5afd253f235afc25a96a380fc4c7555f89aee49cd81c4c8f43c | d05b10b17d219f0a4e7cc9b51441fbf4463a0598c8650a331a2e12b16997b956 | REPAIRED (root A) |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | 572721e91171b9d1078be374d7ee7a1482469efcfaf20e90cb13aecc7a015de3 | 572721e91171b9d1078be374d7ee7a1482469efcfaf20e90cb13aecc7a015de3 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | bf58f058c9f313f73e63c09a3777d25e991532aed24be6884fabb788dc503d23 | 70e9238965c04321bb79743b64dd56f9cbf0f9016f628a7b2d17d7f9c2eb85c7 | REPAIRED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | eadae2b3b5ed059371b6e8f8c1dd7f1e02e97da945aed8cc8960d3cb978bcdc6 | eadae2b3b5ed059371b6e8f8c1dd7f1e02e97da945aed8cc8960d3cb978bcdc6 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | 5268b545e26bd318276ce2bfd31a418d5166c63a27f96892cf03073d77adca25 | 5268b545e26bd318276ce2bfd31a418d5166c63a27f96892cf03073d77adca25 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | 321c5cf3e945f6fcf22e6b8d237409dca4b4f015f240a46b4b57ab7f085453d3 | 321c5cf3e945f6fcf22e6b8d237409dca4b4f015f240a46b4b57ab7f085453d3 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1.lean | 7e17d827d58c111632714d789b92358a3d65fb97e1c012659ba89f1173e06366 | 7e17d827d58c111632714d789b92358a3d65fb97e1c012659ba89f1173e06366 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2.lean | f60eec5de733031adf4e4c3ae386658bd4e2afcfaaa478c4a784a99a835720e1 | 1e54e73cd77abdb807eebdaa500ed41bdef88cc48c52245382fdee343aa9ed0e | REPAIRED (root B) |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1.lean | 6533ed1950c22380aac5b41ca9b6114a0687d9e706b9fe5dfd97da333e7532a6 | 484ff5c765065d0db0c13a78147b6711ce99dd5865ef4f4dcfa96a06ee223a9f | REPAIRED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1.lean | ec27888ea32a5683af4f9bfda55d27db4e4fc5c0aa449795aacb75bc77c981cd | a12e6de68115e8ba6e007fd8a011a99dc9401537e346db76f1c88de89568836e | REPAIRED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1.lean | e6ab97a9108218b9d6db4442f0c86f50328f6211d34988d33dd4e344ed8b39f1 | e6ab97a9108218b9d6db4442f0c86f50328f6211d34988d33dd4e344ed8b39f1 | UNMODIFIED |
| R_wp_hodge_conjecture_R1_H3_R1_H2_R2_H1_R1_H1_R2_H1_R1_H1_R1_H1_R1_H1_R1.lean | 5508cb7f1733d8090a2e61bb3c476e8c49ea4957cc8d8987c50230d136327c6a | 5508cb7f1733d8090a2e61bb3c476e8c49ea4957cc8d8987c50230d136327c6a | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 00e16fab54b679139f0a13af81c64580f180b232a646d826ada3c167c7b3804a | 00e16fab54b679139f0a13af81c64580f180b232a646d826ada3c167c7b3804a | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | dc8aee7c9a4ef8c1164dc4d99038e7321f6e98ceb75009bf8ebf637aff6d3a33 | dc8aee7c9a4ef8c1164dc4d99038e7321f6e98ceb75009bf8ebf637aff6d3a33 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | f7499b50783a4cfd91db112ad53f9a8a1c0f0c844693ba262a1be2054cff3e13 | f7499b50783a4cfd91db112ad53f9a8a1c0f0c844693ba262a1be2054cff3e13 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 5b4817959e8b5ae1ddb47f5e4084b6da41fe96e7960c86f7ca0f1731e922af65 | 5b4817959e8b5ae1ddb47f5e4084b6da41fe96e7960c86f7ca0f1731e922af65 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 4829b9775820b2673330c6090389d23cdc3116176e2dfbb3c8b4de2c85102120 | 4829b9775820b2673330c6090389d23cdc3116176e2dfbb3c8b4de2c85102120 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | b49b0c916e43f742a476546a703f53360b54204c51cc3ae0c0d9404c1b72db73 | 3e08d6302bb6a744c91e2d7f0a75f2086e60b564cb0fabc9aed1d6bd492b1970 | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | ee1f59ae8eb565eff754cbbf6fa5b469faae8cdaf05a26b225127150623707e7 | ee1f59ae8eb565eff754cbbf6fa5b469faae8cdaf05a26b225127150623707e7 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H2.lean | e1bc4c53c450e42b21d5101bd42cfb5031b5d144628fde4890a608a3e32171c0 | e1bc4c53c450e42b21d5101bd42cfb5031b5d144628fde4890a608a3e32171c0 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H3.lean | def5af40d23f5af19d9a6371e7e14047d37d693b8b597bf1bd60427f8fff6513 | 996862ef415a3505d8050b2e437918246e9584fbdac5f8dbc15ef219832a7397 | REPAIRED (chain-end) |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H2.lean | b1e622bbf82565a68c7428074c829f99f1b09dee132c750c3d2908828364fc21 | cd1d63189adfc2ec5bb67a1b39846847827765213c9a28bcedeb79e9f2f2c44a | REPAIRED (chain-end) |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2.lean | 298a6fe4d5f0c8c041076937dec72d0c882ff52324db737be5843f0daf64a578 | 298a6fe4d5f0c8c041076937dec72d0c882ff52324db737be5843f0daf64a578 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H3.lean | 3e9d657fd1f7e76abb7df7c0cf98ffc6ece8ec7ca10adc814645677b3320409f | b6ed9aec7cfa81dcd867c71838cb77f7576887504f78445c0c9135e897ba456b | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H2.lean | 65b8c9ac21720f2a37793c7ac49e3220b0bd41e21bdbc29a331250b5110c0e30 | 94695a519d817013dc5a902dbc090fa08d7d4a3d2f1e40570000f33706ce0701 | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H2.lean | e1b6fde691c9885df61b73b0209e36d9b7b7dd55cb2e8a98ef91f6a39565d806 | e1b6fde691c9885df61b73b0209e36d9b7b7dd55cb2e8a98ef91f6a39565d806 | UNMODIFIED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H2.lean | 9f4685412955487a39c4f60e77b881eee8e36955ff721c747ecccf8957bed986 | aba6edd967a881369eced78528de02c272da8d3fb06bdeca4955a2eb52478c62 | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H2.lean | 7fac840c1d969f02589badd8657b726a29cbc635daf91254ac0db4ec8675cf45 | 2ddefd91cca9ac30447880855a4df71bfb9e8b66246ab6ceb4a31f88baf273c0 | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H3.lean | bc0a222f7c75fbb054c60e801d758ae9f971e7f1cbf49b3aa18246bdb6142c9a | ae13889f71a5d0a4bf336115d72e11908ff2cfb92523ead1f5e5beb84a3b0629 | REPAIRED |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H2.lean | c6295882d3a0bb5fa4f405a1f268827de5237bed75a5cdf9e18dd81e687f079d | 5dfb88b1727bb8b8723140c02175bee5aa748c75694fb8e111641350a3a9d384 | REPAIRED (chain-end) |
| wp-hodge-conjecture.R1.H3.R1.H2.R2.H2.lean | 7114e449ab2de87b82b34c34defbe5d9483d78305194721494e579e5cb3db029 | 8abd98b4094db099f76d55798adbb5466cda4e65ebbb446ddfe98cee3c0c14da | REPAIRED (chain-end) |

## 7. Receipts and staging

Staging: `lts-r1cascade2-20261231/` on the recurrence share (prod3: `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/lts-r1cascade2-20261231/`). It holds `src/` (staging copies; the 15 repaired files as qualified), `build/` (oleans), `logs/` (one compile log and one audit log per file), `auditsrc/`, `probes/` (all probe files and outputs), `roots-check.json`, `compile-results.json`, `audit-results.json`, `results.json` (31 qualified / 0 failed / 0 blocked), `record-table.txt`, and the driver and edit scripts (`driver.py`, `roots.py`, `edit_v1.py`, `edit_v2.py`, `edit_r2.py`, `edit_r2b.py`). Total compile time across the 31 files was 575.8 s of podman wall time (10-way parallel, dependency-ordered, resumable driver); audits are additional.

Method notes: the roots were compiled and audited standalone before any cascade run, as required. No file required a statement change, so no meaning-change stop was recorded. The predecessor's staging (`lts-r1coeff-20261231/`) was used read-only as the source of pristine copies and dependency data.
