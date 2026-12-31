# Import collisions adjudication — 2026-12-31

work_id: hodge-import-collisions-20261231

Scope: the two unadjudicated collision sets in this lab — (a) the 80 rationalhodge / formal-research upstream-intake collisions in `results/upimp-integration-collisions.json`, and (b) the 21 open-math-agents collisions in `results/oma-integration-collisions.json` (sha256 7683010d…, import HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28).

Method: every collision was classified by direct text comparison of the two files as they stand in the tree (byte sha256, size, line counts, line-level diff and similarity). No peer code was executed, nothing was overwritten, and no file was moved. For set (a), both recorded sha256 values were re-verified against the current files for all 80 items (80/80 match on both sides), and every imported copy was additionally checked byte-equal to its upstream source copy under `upstream/` (80/80 equal). For set (b), the imported side is the in-tree peer staging copy at `upstream/open-math-agents/` (manifest `upstream/open-math-agents-MANIFEST.json`).

Classes: IDENTICAL (same content — no action), OURS-NEWER (tree copy carries the lab's own later work — kept, reason recorded), THEIRS-DISTINCT (genuinely different material — preserved in the lab's peer staging areas `lean/imported/`, `docs/imported/` and `upstream/`, which carry the intake manifests as provenance; no duplicate copies were made under `peer-material/` because every distinct imported file is already staged byte-exact in those areas), UNRESOLVABLE (missing datum named).

## Verdict counts

- IDENTICAL: 28
- OURS-NEWER: 16
- THEIRS-DISTINCT: 57
- UNRESOLVABLE: 0
- Total: 101 (80 upimp + 21 oma)

## Set (a) — upimp-integration-collisions.json (80 items)

### upimp 0 — FermatStickelbergerAllDim.lean — OURS-NEWER
- Imported from: `rationalhodge:FermatStickelbergerAllDim.lean`
- Existing: `lean/drafts/FermatStickelbergerAllDim.lean` — sha256 3f3ea79291026ab37d753b8e8ca04376e64265e6b903cd2416081694290c95b1, 87418 bytes
- Imported copy: `lean/imported/rationalhodge/FermatStickelbergerAllDim.lean` — sha256 f7fad8f35c929ebf610af9d8336788dd87afa73ef42107dcb37cfc76a804dc5a, 33789 bytes
- Verdict basis: The tree copy is the lab-extended version: it carries a dated lab extension header ("Lab extension (2026-12-29): this boundary is now proved for every composite m >= 6", with the exists_nonpair_hodge_of_composite / no_cert_of_composite results) and Mathlib drift ports (ite_eq_left/if_pos idiom updates), and is a near-superset of the imported copy (1727 lines against 598; 1138 existing-only lines, 9 imported-only lines). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/FermatStickelbergerAllDim.lean.

### upimp 1 — HodgeExclusionPreliminary.lean — OURS-NEWER
- Imported from: `rationalhodge:HodgeExclusionPreliminary.lean`
- Existing: `lean/drafts/HodgeExclusionPreliminary.lean` — sha256 123ad7070663d0d9c27d04deedd7aaede79d014cfa82798a0fd60e9f187308d6, 16668 bytes
- Imported copy: `lean/imported/rationalhodge/HodgeExclusionPreliminary.lean` — sha256 727b33b7302242261b27ea2f2e3ee3d292d2ee9ba812cc90c3286971a5fe4aa0, 15713 bytes
- Verdict basis: The tree copy carries lab modifications absent from the imported copy: the theorem mirror_x122_discriminant_factorization is stated over the reals where the imported copy states it over the rationals, and the tree copy adds a union_gap theorem block on unions of admissible charts (22 existing-only lines, 1 imported-only lines). Kept, with the statement difference recorded here; the upstream original is preserved verbatim at lean/imported/rationalhodge/HodgeExclusionPreliminary.lean.

### upimp 2 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/rationalhodge/README.md` — sha256 9db12e39d020524d80e9c845b9fb42cf98908fc629e89e8dd01ccd0503f6f9fb, 9017 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/README.md (sha-verified against the upstream source copy). No action.

### upimp 3 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/rationalhodge/README.md` — sha256 9db12e39d020524d80e9c845b9fb42cf98908fc629e89e8dd01ccd0503f6f9fb, 9017 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/README.md (sha-verified against the upstream source copy). No action.

### upimp 4 — TwoTateStage1_Weight.lean — OURS-NEWER
- Imported from: `rationalhodge:TwoTateStage1_Weight.lean`
- Existing: `lean/merged/sources/lean/drafts/TwoTateStage1_Weight.lean` — sha256 265d05ab1a69e254f574f93f9a73577b5dd7a26982b590eb8b6ae56f82508091, 1623 bytes
- Imported copy: `lean/imported/rationalhodge/TwoTateStage1_Weight.lean` — sha256 875b52c1108b4cc2f17fb29e80fcd0518479b19c1eb6716bf00ffb99711678b9, 1521 bytes
- Verdict basis: The tree copy carries a local proof-script revision of the same file (line 46: a rw [weightMap, LinearMap.sum_apply] step where the imported copy unfolds weightMap/wordWeight; 5 lines added, 8 removed against the imported copy). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/TwoTateStage1_Weight.lean.

### upimp 5 — TwoTateStage1_Weight.lean — OURS-NEWER
- Imported from: `rationalhodge:TwoTateStage1_Weight.lean`
- Existing: `lean/drafts/TwoTateStage1_Weight.lean` — sha256 265d05ab1a69e254f574f93f9a73577b5dd7a26982b590eb8b6ae56f82508091, 1623 bytes
- Imported copy: `lean/imported/rationalhodge/TwoTateStage1_Weight.lean` — sha256 875b52c1108b4cc2f17fb29e80fcd0518479b19c1eb6716bf00ffb99711678b9, 1521 bytes
- Verdict basis: The tree copy carries a local proof-script revision of the same file (line 46: a rw [weightMap, LinearMap.sum_apply] step where the imported copy unfolds weightMap/wordWeight; 5 lines added, 8 removed against the imported copy). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/TwoTateStage1_Weight.lean.

### upimp 6 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:argon10_distributed_cluster/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/rationalhodge/argon10_distributed_cluster/README.md` — sha256 50e580327e77f7f7b2d7d4779d2ed4e2eb35dd34c256116a32529dc7f61dbbf4, 3400 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/argon10_distributed_cluster/README.md (sha-verified against the upstream source copy). No action.

### upimp 7 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:argon10_distributed_cluster/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/rationalhodge/argon10_distributed_cluster/README.md` — sha256 50e580327e77f7f7b2d7d4779d2ed4e2eb35dd34c256116a32529dc7f61dbbf4, 3400 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/argon10_distributed_cluster/README.md (sha-verified against the upstream source copy). No action.

### upimp 8 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:argon10_neural_manifold/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/rationalhodge/argon10_neural_manifold/README.md` — sha256 a448f8d178e64b9be0e637f437f3267e049503889581ca97b96e5cb6a84df4ef, 10922 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/argon10_neural_manifold/README.md (sha-verified against the upstream source copy). No action.

### upimp 9 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:argon10_neural_manifold/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/rationalhodge/argon10_neural_manifold/README.md` — sha256 a448f8d178e64b9be0e637f437f3267e049503889581ca97b96e5cb6a84df4ef, 10922 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/argon10_neural_manifold/README.md (sha-verified against the upstream source copy). No action.

### upimp 10 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:merger/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/rationalhodge/merger/README.md` — sha256 9372c1f1e229456f102849c42b2a50bed477aff0f4030f7f4a00ed86a1b7bafb, 9429 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/merger/README.md (sha-verified against the upstream source copy). No action.

### upimp 11 — README.md — THEIRS-DISTINCT
- Imported from: `rationalhodge:merger/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/rationalhodge/merger/README.md` — sha256 9372c1f1e229456f102849c42b2a50bed477aff0f4030f7f4a00ed86a1b7bafb, 9429 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/rationalhodge/merger/README.md (sha-verified against the upstream source copy). No action.

### upimp 12 — wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean` — sha256 88939276ec8e82e6327968ae731e5f6f509040fabac4c64e4ac9e1e8b0ead777, 10923 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean` — sha256 a5e49923542cb0ae2412df7a4fa03260815997948eac3300e63fe7cc1d7d9268, 10895 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 10923 bytes / 229 lines, imported 10895 bytes / 227 lines; every content line matches). No action.

### upimp 13 — wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean` — sha256 4b621fcb1c1b6d411632e6a1660a5cd5f9dff3d9620963b1dc7e02774e17bc2e, 9845 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean` — sha256 c764ca974236ea911fb28b2a1ab4139d463392ff3f4715836a7d317868aea22c, 9817 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 9845 bytes / 200 lines, imported 9817 bytes / 198 lines; every content line matches). No action.

### upimp 14 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 572c4c1f11dc77c57e65bfa1b6f307ece4b69ff856855aa24a7924443b44be68, 100019 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 62359457e42744c5938c2b6afdde6bc0337bf62d736ae2522ce3a22e0ebc617b, 99991 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 100019 bytes / 1966 lines, imported 99991 bytes / 1964 lines; every content line matches). No action.

### upimp 15 — wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean` — sha256 9a272fb273c29bbebf8582f50e90aa94c8de0f0aa61d4f00ce11e78a6cf9ef02, 106522 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean` — sha256 b5f21f7affca12efd4fc44e40bbc1a7b196dc9063be2c616054f51854def504d, 106494 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 106522 bytes / 2097 lines, imported 106494 bytes / 2095 lines; every content line matches). No action.

### upimp 16 — wp-hodge-conjecture.R2.H3.R3.H2.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 07b7d0088479840d9bc255a2bf3550aa91b05e2d53bdd9072995c7a93aa696a1, 57691 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 8739e435aba4b741f1314aa7e0475775fc7e5d9e3ff8a3085f20aadf838be645, 57663 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 57691 bytes / 1179 lines, imported 57663 bytes / 1177 lines; every content line matches). No action.

### upimp 17 — wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean` — sha256 367c5ab5452f41aa50b9bd43cb459c9054f88eb087c2e64dbe882cc7bbeba914, 30628 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean` — sha256 63eac728877f1747254b00a71161996962ff5d5ba108cd14d31f60c5a5fe022a, 30600 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 30628 bytes / 644 lines, imported 30600 bytes / 642 lines; every content line matches). No action.

### upimp 18 — wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean` — sha256 e53476f4b05bff3e4b4cc47e34f8ad46936abd075f17fe5eee32930fc2c10a71, 97608 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean` — sha256 9767db3cbeb1eaf411d9bf0e96d44cbff3b37433ed689e5e32568fe148cc2746, 97580 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9989). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean.

### upimp 19 — wp-hodge-conjecture.R3.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H1.lean` — sha256 a17fc6fa4ad6d715dccfa40dc2e244de53454c1a1a13cf9fd77554e1699514dd, 10079 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H1.lean` — sha256 f2e167f01c737ae7b64c8e37ab72101721954a7fd948c48ac1d4adccdb9b157f, 10051 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 10079 bytes / 216 lines, imported 10051 bytes / 214 lines; every content line matches). No action.

### upimp 20 — wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean` — sha256 5298b87710d12c4efa6a03b3a20b4dac13e3230654ceaa509f1b7cb0f4a0cdc3, 16313 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean` — sha256 8ab54ea56f4a34cd1d6be18a84baafdf7e87deae4413d3be55114c94d1accf8a, 16285 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 16313 bytes / 371 lines, imported 16285 bytes / 369 lines; every content line matches). No action.

### upimp 21 — wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean` — sha256 83ab47ae94b50e90d8c83b9594654d77a3f18c3c1c2d2f268571a8d793edd605, 202346 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean` — sha256 d2868199366296867f76806e3c6d27621474345b1faf35eda17e6cb74f03dc03, 202318 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean.

### upimp 22 — wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean` — sha256 e25371487678aa6ec467ab1b9d5d837fd948d51b052daf59b2d517c2aeac52c8, 23847 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean` — sha256 194fd3d8a183da3c49950b83d3508cd90a4d10d6ab671423e8cd6d5a261086de, 23819 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 23847 bytes / 449 lines, imported 23819 bytes / 447 lines; every content line matches). No action.

### upimp 23 — wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean` — sha256 ceaea0abba038675f08ebfd4620417c0ae5d8490d0f0bbbab1712159adce4e6e, 254942 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean` — sha256 4f435f5ab031204cf85d00192f0114037795890b5181fe5daaa6ee8cc86673c0, 254914 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9996). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean.

### upimp 24 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean` — sha256 630bd760a57390efb7f0237aa77257cd546b35f73df5e79b3415d44f91e545c6, 309547 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean` — sha256 17720135ae4c953349d2ea4022b75b78fbd4a2f74750dad8fded2e9a7f2d3525, 309482 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9996). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean.

### upimp 25 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean` — sha256 850cec72ff8b1116a3586d67fd44d6497915961ee504152ee2af401c9758d69c, 4980 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean` — sha256 e87ecf1c9c08541b45f27d2209590590f147656ae23e3e333dfbe54b134fed88, 4952 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 4980 bytes / 103 lines, imported 4952 bytes / 101 lines; every content line matches). No action.

### upimp 26 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 1f90036b7336829af8a2676eaa491b8fce582c56e3c80912bd77e163d40f5c3b, 7239 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 32a3c82e468bd8758bb7fd2a06c1713a90749db59a1721612d895ce56248267c, 7211 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 7239 bytes / 151 lines, imported 7211 bytes / 149 lines; every content line matches). No action.

### upimp 27 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean` — sha256 94d9542c4f9f32d6edc22b57b1bb2a38f47202cfec78c29bb514d48d887f066f, 14416 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean` — sha256 3bb9d4f0932c0cf12b810d05a0fb52f430339c8c95f212c2bfe75966850d7eda, 14388 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 14416 bytes / 307 lines, imported 14388 bytes / 305 lines; every content line matches). No action.

### upimp 28 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean` — sha256 63b4d8d8664a73fdb261efeb045c33a4a945bd5f52f70f9ba76c26c348021d61, 202364 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean` — sha256 e76461f1668f1d64ec53efa6475a6df7f179988e8bcf8d054230ac9c2516f91a, 202336 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean.

### upimp 29 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean` — sha256 0d470035b9d1f48a9e1db3b49d2cb20390c75329e6555394b2c5af5eb65c9b70, 22040 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean` — sha256 1f188eadbb2141010eeb72e68abedb38a957bc8832a18eabf02713c32a3766bd, 22012 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 22040 bytes / 423 lines, imported 22012 bytes / 421 lines; every content line matches). No action.

### upimp 30 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean` — sha256 6a9df67f18a5b237a7c9668dc168c74ef13a0f628bccf858a5b1e974e93085e4, 202410 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean` — sha256 c619f2b7088cfa8e723b10704284df4592f211c235d33b21e6233f1718513666, 202382 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean.

### upimp 31 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean — IDENTICAL
- Imported from: `rationalhodge:oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean` — sha256 5912e0c1221956a755d2e0b514e7eea9b4009b54469c4bb2bf95778f9ef33fe2, 53823 bytes
- Imported copy: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean` — sha256 65694497e526f9ddf5189d5b47e862bdb23e956142c12d760f2dfbfbe2ab40b0, 53795 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 53823 bytes / 1049 lines, imported 53795 bytes / 1047 lines; every content line matches). No action.

### upimp 32 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean`
- Existing: `lean/merged/sources/lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 a0a64f6d9005f6ef3f0baf9572a99e99f67489f32666d64989c3311ccf205117, 5812 bytes
- Imported copy: `lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 4f17b980440a5d78ee7d6a6c20a43567aecd89ad282f817a02fd496c3d88a502, 73726 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.0350; existing 100 lines, imported 1442 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean. Nothing overwritten.

### upimp 33 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 a0a64f6d9005f6ef3f0baf9572a99e99f67489f32666d64989c3311ccf205117, 5812 bytes
- Imported copy: `lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 4f17b980440a5d78ee7d6a6c20a43567aecd89ad282f817a02fd496c3d88a502, 73726 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.0350; existing 100 lines, imported 1442 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean. Nothing overwritten.

### upimp 34 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean`
- Existing: `lean/merged/sources/lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 47a47e4a4e68770e0c2d34751e065cd9c6423bc2060031fe2305bf4dc15de082, 34797 bytes
- Imported copy: `lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 a826ae7c57e56a76b75348a3e5c5304eb9aa6fd755b74832b04db09eeea8ea22, 34724 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.5500; existing 752 lines, imported 699 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean. Nothing overwritten.

### upimp 35 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 47a47e4a4e68770e0c2d34751e065cd9c6423bc2060031fe2305bf4dc15de082, 34797 bytes
- Imported copy: `lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 a826ae7c57e56a76b75348a3e5c5304eb9aa6fd755b74832b04db09eeea8ea22, 34724 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.5500; existing 752 lines, imported 699 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean. Nothing overwritten.

### upimp 36 — wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean` — sha256 88939276ec8e82e6327968ae731e5f6f509040fabac4c64e4ac9e1e8b0ead777, 10923 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.R1.H1.lean` — sha256 a5e49923542cb0ae2412df7a4fa03260815997948eac3300e63fe7cc1d7d9268, 10895 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 10923 bytes / 229 lines, imported 10895 bytes / 227 lines; every content line matches). No action.

### upimp 37 — wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean` — sha256 4b621fcb1c1b6d411632e6a1660a5cd5f9dff3d9620963b1dc7e02774e17bc2e, 9845 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H1.R1.H2.R2.H4.R1.H1.lean` — sha256 c764ca974236ea911fb28b2a1ab4139d463392ff3f4715836a7d317868aea22c, 9817 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 9845 bytes / 200 lines, imported 9817 bytes / 198 lines; every content line matches). No action.

### upimp 38 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 572c4c1f11dc77c57e65bfa1b6f307ece4b69ff856855aa24a7924443b44be68, 100019 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 62359457e42744c5938c2b6afdde6bc0337bf62d736ae2522ce3a22e0ebc617b, 99991 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 100019 bytes / 1966 lines, imported 99991 bytes / 1964 lines; every content line matches). No action.

### upimp 39 — wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean` — sha256 9a272fb273c29bbebf8582f50e90aa94c8de0f0aa61d4f00ce11e78a6cf9ef02, 106522 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H1.R2.H1.lean` — sha256 b5f21f7affca12efd4fc44e40bbc1a7b196dc9063be2c616054f51854def504d, 106494 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 106522 bytes / 2097 lines, imported 106494 bytes / 2095 lines; every content line matches). No action.

### upimp 40 — wp-hodge-conjecture.R2.H3.R3.H2.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H3.R3.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 07b7d0088479840d9bc255a2bf3550aa91b05e2d53bdd9072995c7a93aa696a1, 57691 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 8739e435aba4b741f1314aa7e0475775fc7e5d9e3ff8a3085f20aadf838be645, 57663 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 57691 bytes / 1179 lines, imported 57663 bytes / 1177 lines; every content line matches). No action.

### upimp 41 — wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean` — sha256 367c5ab5452f41aa50b9bd43cb459c9054f88eb087c2e64dbe882cc7bbeba914, 30628 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H3.R1.H1.lean` — sha256 63eac728877f1747254b00a71161996962ff5d5ba108cd14d31f60c5a5fe022a, 30600 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 30628 bytes / 644 lines, imported 30600 bytes / 642 lines; every content line matches). No action.

### upimp 42 — wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean` — sha256 e53476f4b05bff3e4b4cc47e34f8ad46936abd075f17fe5eee32930fc2c10a71, 97608 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean` — sha256 9767db3cbeb1eaf411d9bf0e96d44cbff3b37433ed689e5e32568fe148cc2746, 97580 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9989). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H3.R1.H2.R1.H1.lean.

### upimp 43 — wp-hodge-conjecture.R3.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H1.lean` — sha256 a17fc6fa4ad6d715dccfa40dc2e244de53454c1a1a13cf9fd77554e1699514dd, 10079 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H1.lean` — sha256 f2e167f01c737ae7b64c8e37ab72101721954a7fd948c48ac1d4adccdb9b157f, 10051 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 10079 bytes / 216 lines, imported 10051 bytes / 214 lines; every content line matches). No action.

### upimp 44 — wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean` — sha256 5298b87710d12c4efa6a03b3a20b4dac13e3230654ceaa509f1b7cb0f4a0cdc3, 16313 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H1.R1.H1.lean` — sha256 8ab54ea56f4a34cd1d6be18a84baafdf7e87deae4413d3be55114c94d1accf8a, 16285 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 16313 bytes / 371 lines, imported 16285 bytes / 369 lines; every content line matches). No action.

### upimp 45 — wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean` — sha256 83ab47ae94b50e90d8c83b9594654d77a3f18c3c1c2d2f268571a8d793edd605, 202346 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean` — sha256 d2868199366296867f76806e3c6d27621474345b1faf35eda17e6cb74f03dc03, 202318 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H1.R1.H2.lean.

### upimp 46 — wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean` — sha256 e25371487678aa6ec467ab1b9d5d837fd948d51b052daf59b2d517c2aeac52c8, 23847 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H2.R1.H1.lean` — sha256 194fd3d8a183da3c49950b83d3508cd90a4d10d6ab671423e8cd6d5a261086de, 23819 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 23847 bytes / 449 lines, imported 23819 bytes / 447 lines; every content line matches). No action.

### upimp 47 — wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean` — sha256 ceaea0abba038675f08ebfd4620417c0ae5d8490d0f0bbbab1712159adce4e6e, 254942 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean` — sha256 4f435f5ab031204cf85d00192f0114037795890b5181fe5daaa6ee8cc86673c0, 254914 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9996). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H2.R1.H2.R1.H1.lean.

### upimp 48 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean` — sha256 630bd760a57390efb7f0237aa77257cd546b35f73df5e79b3415d44f91e545c6, 309547 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean` — sha256 17720135ae4c953349d2ea4022b75b78fbd4a2f74750dad8fded2e9a7f2d3525, 309482 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9996). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.H1.R1.H1.lean.

### upimp 49 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean`
- Existing: `lean/merged/sources/lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 a0a64f6d9005f6ef3f0baf9572a99e99f67489f32666d64989c3311ccf205117, 5812 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 4f17b980440a5d78ee7d6a6c20a43567aecd89ad282f817a02fd496c3d88a502, 73726 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.0350; existing 100 lines, imported 1442 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean. Nothing overwritten.

### upimp 50 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 a0a64f6d9005f6ef3f0baf9572a99e99f67489f32666d64989c3311ccf205117, 5812 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean` — sha256 4f17b980440a5d78ee7d6a6c20a43567aecd89ad282f817a02fd496c3d88a502, 73726 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.0350; existing 100 lines, imported 1442 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1.lean. Nothing overwritten.

### upimp 51 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean` — sha256 850cec72ff8b1116a3586d67fd44d6497915961ee504152ee2af401c9758d69c, 4980 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.H1.R1.H1.lean` — sha256 e87ecf1c9c08541b45f27d2209590590f147656ae23e3e333dfbe54b134fed88, 4952 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 4980 bytes / 103 lines, imported 4952 bytes / 101 lines; every content line matches). No action.

### upimp 52 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean`
- Existing: `lean/merged/sources/lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 47a47e4a4e68770e0c2d34751e065cd9c6423bc2060031fe2305bf4dc15de082, 34797 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 a826ae7c57e56a76b75348a3e5c5304eb9aa6fd755b74832b04db09eeea8ea22, 34724 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.5500; existing 752 lines, imported 699 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean. Nothing overwritten.

### upimp 53 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 47a47e4a4e68770e0c2d34751e065cd9c6423bc2060031fe2305bf4dc15de082, 34797 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean` — sha256 a826ae7c57e56a76b75348a3e5c5304eb9aa6fd755b74832b04db09eeea8ea22, 34724 bytes
- Verdict basis: Genuinely different versions of the same-named file (line-similarity 0.5500; existing 752 lines, imported 699 lines); neither contains the other. Both are preserved: the tree copy at its existing path, the imported version staged as peer material at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H2.R1.lean. Nothing overwritten.

### upimp 54 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 1f90036b7336829af8a2676eaa491b8fce582c56e3c80912bd77e163d40f5c3b, 7239 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 32a3c82e468bd8758bb7fd2a06c1713a90749db59a1721612d895ce56248267c, 7211 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 7239 bytes / 151 lines, imported 7211 bytes / 149 lines; every content line matches). No action.

### upimp 55 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean` — sha256 94d9542c4f9f32d6edc22b57b1bb2a38f47202cfec78c29bb514d48d887f066f, 14416 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H1.lean` — sha256 3bb9d4f0932c0cf12b810d05a0fb52f430339c8c95f212c2bfe75966850d7eda, 14388 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 14416 bytes / 307 lines, imported 14388 bytes / 305 lines; every content line matches). No action.

### upimp 56 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean` — sha256 63b4d8d8664a73fdb261efeb045c33a4a945bd5f52f70f9ba76c26c348021d61, 202364 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean` — sha256 e76461f1668f1d64ec53efa6475a6df7f179988e8bcf8d054230ac9c2516f91a, 202336 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H2.lean.

### upimp 57 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean` — sha256 0d470035b9d1f48a9e1db3b49d2cb20390c75329e6555394b2c5af5eb65c9b70, 22040 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H1.lean` — sha256 1f188eadbb2141010eeb72e68abedb38a957bc8832a18eabf02713c32a3766bd, 22012 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 22040 bytes / 423 lines, imported 22012 bytes / 421 lines; every content line matches). No action.

### upimp 58 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean — OURS-NEWER
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean` — sha256 6a9df67f18a5b237a7c9668dc168c74ef13a0f628bccf858a5b1e974e93085e4, 202410 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean` — sha256 c619f2b7088cfa8e723b10704284df4592f211c235d33b21e6233f1718513666, 202382 bytes
- Verdict basis: The tree copy carries the lab qualification lanes' compile-setting modifications: set_option maxHeartbeats 800000 in place of the imported 400000 (in the largest files also a maxSynthPendingDepth setting and a trailing #print axioms audit line), plus two trailing blank lines. Content is otherwise the same file (line-similarity 0.9995). Kept; the upstream original is preserved verbatim at lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H2.lean.

### upimp 59 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean — IDENTICAL
- Imported from: `rationalhodge:wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean` — sha256 5912e0c1221956a755d2e0b514e7eea9b4009b54469c4bb2bf95778f9ef33fe2, 53823 bytes
- Imported copy: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H4.R1.H3.R1.H3.lean` — sha256 65694497e526f9ddf5189d5b47e862bdb23e956142c12d760f2dfbfbe2ab40b0, 53795 bytes
- Verdict basis: Content-identical: the only difference is two trailing blank lines at the end of the existing copy (existing 53823 bytes / 1049 lines, imported 53795 bytes / 1047 lines; every content line matches). No action.

### upimp 60 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/README.md` — sha256 ec5cf7b72e551648e870faa3fbb7fc9f6104ad060370168c6e7c53631cb3e5de, 27702 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/README.md (sha-verified against the upstream source copy). No action.

### upimp 61 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/README.md` — sha256 ec5cf7b72e551648e870faa3fbb7fc9f6104ad060370168c6e7c53631cb3e5de, 27702 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/README.md (sha-verified against the upstream source copy). No action.

### upimp 62 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md` — sha256 e2e34ac953d5afa8cc0dc5407fe06a5bed9c49a2f962daf516a401c5ba331f65, 1924 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md (sha-verified against the upstream source copy). No action.

### upimp 63 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md` — sha256 e2e34ac953d5afa8cc0dc5407fe06a5bed9c49a2f962daf516a401c5ba331f65, 1924 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/fano-inertia-and-n5-jump-divisors/README.md (sha-verified against the upstream source copy). No action.

### upimp 64 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/hard-lefschetz-lean4/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/hard-lefschetz-lean4/README.md` — sha256 9b2060b89e706a3689bce8c525584fc423325a994c37e7fe4acb5d7f039d1de0, 3567 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/hard-lefschetz-lean4/README.md (sha-verified against the upstream source copy). No action.

### upimp 65 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/hard-lefschetz-lean4/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/hard-lefschetz-lean4/README.md` — sha256 9b2060b89e706a3689bce8c525584fc423325a994c37e7fe4acb5d7f039d1de0, 3567 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/hard-lefschetz-lean4/README.md (sha-verified against the upstream source copy). No action.

### upimp 66 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md` — sha256 0c681db75a24f19120c436f5866fe6b98302869b1c6f8b45eb368ae82f544f81, 1862 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md (sha-verified against the upstream source copy). No action.

### upimp 67 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md` — sha256 0c681db75a24f19120c436f5866fe6b98302869b1c6f8b45eb368ae82f544f81, 1862 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/kuznetsov-son-fourfolds/README.md (sha-verified against the upstream source copy). No action.

### upimp 68 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/markman-weil-n45-frontier/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/markman-weil-n45-frontier/README.md` — sha256 2292fa8a3ff468858df986da54c8c8c5c7f3b9df22e7eaa9afd0700bc170139f, 1456 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/markman-weil-n45-frontier/README.md (sha-verified against the upstream source copy). No action.

### upimp 69 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/markman-weil-n45-frontier/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/markman-weil-n45-frontier/README.md` — sha256 2292fa8a3ff468858df986da54c8c8c5c7f3b9df22e7eaa9afd0700bc170139f, 1456 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/markman-weil-n45-frontier/README.md (sha-verified against the upstream source copy). No action.

### upimp 70 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md` — sha256 3c64180b9d0c5eb29b0d1d15a0c3701ed2062136b9b9e4fa88462a35976227ce, 3468 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md (sha-verified against the upstream source copy). No action.

### upimp 71 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md` — sha256 3c64180b9d0c5eb29b0d1d15a0c3701ed2062136b9b9e4fa88462a35976227ce, 3468 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/nodal-discriminant-and-catalecticant-obstructions/README.md (sha-verified against the upstream source copy). No action.

### upimp 72 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/non-isolated-singular-divisors/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/non-isolated-singular-divisors/README.md` — sha256 9ff04fadb123bc9efe68d4537572acf7b9d42523e484306fc908703d71acba2a, 3594 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/non-isolated-singular-divisors/README.md (sha-verified against the upstream source copy). No action.

### upimp 73 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/non-isolated-singular-divisors/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/non-isolated-singular-divisors/README.md` — sha256 9ff04fadb123bc9efe68d4537572acf7b9d42523e484306fc908703d71acba2a, 3594 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/non-isolated-singular-divisors/README.md (sha-verified against the upstream source copy). No action.

### upimp 74 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md` — sha256 6ad5a65103d9153f10350336b4af861a157b40ef9e99b47fcb011640e94dfdd0, 2058 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md (sha-verified against the upstream source copy). No action.

### upimp 75 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md` — sha256 6ad5a65103d9153f10350336b4af861a157b40ef9e99b47fcb011640e94dfdd0, 2058 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/quartic-gauss-manin-prolongation/README.md (sha-verified against the upstream source copy). No action.

### upimp 76 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md` — sha256 af3081c5f9938c086dc118017ebac3e8eb9bdf0f40f97065ad102e8daa016575, 651 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md (sha-verified against the upstream source copy). No action.

### upimp 77 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md` — sha256 af3081c5f9938c086dc118017ebac3e8eb9bdf0f40f97065ad102e8daa016575, 651 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/sextic-jacobian-and-monad-frontier/README.md (sha-verified against the upstream source copy). No action.

### upimp 78 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md`
- Existing: `lean/README.md` — sha256 7016802abea800014c37d25f2a57e9227bc4676651aba2b2036671ded80f382b, 465 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md` — sha256 328a7f7b7fb54756d466916a97c1c45cc5f78a9b88b5927b16a12431c8e6d74b, 3387 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md (sha-verified against the upstream source copy). No action.

### upimp 79 — README.md — THEIRS-DISTINCT
- Imported from: `formal-research:papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md`
- Existing: `lean/merged/README.md` — sha256 c0b2da1dc97d4a4f6b1a46f1d3889bf67b82b20dfd156a29c2bc2d1ac4854b55, 3180 bytes
- Imported copy: `docs/imported/formal-research/papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md` — sha256 328a7f7b7fb54756d466916a97c1c45cc5f78a9b88b5927b16a12431c8e6d74b, 3387 bytes
- Verdict basis: Basename-only collision, not a path collision: the existing file is one of the lab's own README files and the imported file is a different upstream document that merely shares the name README.md. The imported document is already staged as peer material at docs/imported/formal-research/papers/hodge-conjecture/sextic-thomas-degree-bounds/README.md (sha-verified against the upstream source copy). No action.

## Set (b) — oma-integration-collisions.json (21 items)

### oma 0 — wp-hodge-conjecture.R2.H3.R2.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R2.H1.lean` — sha256 5ecf56f8ea8d72e280e12b0d785f1a6eb55100594436c3fb3a524d3fda714b4b, 81012 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean` — sha256 6bc35270bc7a57bc19e91036f8f3903ab860ab6f74083e8d5194386d85bb5a81, 34080 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0184; existing 1551 lines, imported 736 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean. Nothing overwritten.

### oma 1 — wp-hodge-conjecture.R2.H3.R2.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean` — sha256 5ecf56f8ea8d72e280e12b0d785f1a6eb55100594436c3fb3a524d3fda714b4b, 81012 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean` — sha256 6bc35270bc7a57bc19e91036f8f3903ab860ab6f74083e8d5194386d85bb5a81, 34080 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0184; existing 1551 lines, imported 736 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean. Nothing overwritten.

### oma 2 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 572c4c1f11dc77c57e65bfa1b6f307ece4b69ff856855aa24a7924443b44be68, 100019 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 c26acd348c541567d3f6729eb0813c8060bf99553e29b7a0f81f99f0c1d8fa3d, 196040 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0397; existing 1966 lines, imported 4742 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean. Nothing overwritten.

### oma 3 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 62359457e42744c5938c2b6afdde6bc0337bf62d736ae2522ce3a22e0ebc617b, 99991 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 c26acd348c541567d3f6729eb0813c8060bf99553e29b7a0f81f99f0c1d8fa3d, 196040 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0397; existing 1964 lines, imported 4742 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean. Nothing overwritten.

### oma 4 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 62359457e42744c5938c2b6afdde6bc0337bf62d736ae2522ce3a22e0ebc617b, 99991 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean` — sha256 c26acd348c541567d3f6729eb0813c8060bf99553e29b7a0f81f99f0c1d8fa3d, 196040 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0397; existing 1964 lines, imported 4742 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H1.lean. Nothing overwritten.

### oma 5 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean` — sha256 644019db536f7a7f337e566872292afd23c5da2dfd1be0ac03d5c8a383e9e5ff, 10682 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean` — sha256 5321bceae381a09c84a52899a95a708b48fe69324e3c2462d039f1bd3f86e1e8, 6966 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.1179; existing 230 lines, imported 177 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean. Nothing overwritten.

### oma 6 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean` — sha256 644019db536f7a7f337e566872292afd23c5da2dfd1be0ac03d5c8a383e9e5ff, 10682 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean` — sha256 5321bceae381a09c84a52899a95a708b48fe69324e3c2462d039f1bd3f86e1e8, 6966 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.1179; existing 230 lines, imported 177 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean. Nothing overwritten.

### oma 7 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean` — sha256 552883e74dff00fefc3ec61a2270bc38d5f9b089320e88c55d6c2757173ad916, 8269 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean` — sha256 f7c1a7d50821c4e2ef407a63bc2c5d3e509804fbdf79c5108697cfc8a834e291, 4285 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0606; existing 171 lines, imported 93 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean. Nothing overwritten.

### oma 8 — wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean` — sha256 552883e74dff00fefc3ec61a2270bc38d5f9b089320e88c55d6c2757173ad916, 8269 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean` — sha256 f7c1a7d50821c4e2ef407a63bc2c5d3e509804fbdf79c5108697cfc8a834e291, 4285 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0606; existing 171 lines, imported 93 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean. Nothing overwritten.

### oma 9 — wp-hodge-conjecture.R2.H3.R3.H2.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 07b7d0088479840d9bc255a2bf3550aa91b05e2d53bdd9072995c7a93aa696a1, 57691 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 1315475a4640d1c501a30e2137a2677f29fdefc7e12a1df6d1f0d32d7116f392, 57307 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0868; existing 1179 lines, imported 1194 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean. Nothing overwritten.

### oma 10 — wp-hodge-conjecture.R2.H3.R3.H2.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 8739e435aba4b741f1314aa7e0475775fc7e5d9e3ff8a3085f20aadf838be645, 57663 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 1315475a4640d1c501a30e2137a2677f29fdefc7e12a1df6d1f0d32d7116f392, 57307 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0869; existing 1177 lines, imported 1194 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean. Nothing overwritten.

### oma 11 — wp-hodge-conjecture.R2.H3.R3.H2.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 8739e435aba4b741f1314aa7e0475775fc7e5d9e3ff8a3085f20aadf838be645, 57663 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean` — sha256 1315475a4640d1c501a30e2137a2677f29fdefc7e12a1df6d1f0d32d7116f392, 57307 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0869; existing 1177 lines, imported 1194 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R2.H3.R3.H2.lean. Nothing overwritten.

### oma 12 — wp-hodge-conjecture.R3.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H1.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H1.lean` — sha256 a17fc6fa4ad6d715dccfa40dc2e244de53454c1a1a13cf9fd77554e1699514dd, 10079 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean` — sha256 de841c6e7c8af8903020023483a8dfcf8e87dd5011894f8d0538354d751d3a76, 8509 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0676; existing 216 lines, imported 198 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean. Nothing overwritten.

### oma 13 — wp-hodge-conjecture.R3.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H1.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H1.lean` — sha256 f2e167f01c737ae7b64c8e37ab72101721954a7fd948c48ac1d4adccdb9b157f, 10051 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean` — sha256 de841c6e7c8af8903020023483a8dfcf8e87dd5011894f8d0538354d751d3a76, 8509 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0680; existing 214 lines, imported 198 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean. Nothing overwritten.

### oma 14 — wp-hodge-conjecture.R3.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H1.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H1.lean` — sha256 f2e167f01c737ae7b64c8e37ab72101721954a7fd948c48ac1d4adccdb9b157f, 10051 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean` — sha256 de841c6e7c8af8903020023483a8dfcf8e87dd5011894f8d0538354d751d3a76, 8509 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0680; existing 214 lines, imported 198 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H1.lean. Nothing overwritten.

### oma 15 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean`
- Existing: `lean/drafts/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 1f90036b7336829af8a2676eaa491b8fce582c56e3c80912bd77e163d40f5c3b, 7239 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 82225f46027fa59cff10daad7cfa63b4c5f4ecc529d42179758440b1f0f176fc, 3454 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0524; existing 151 lines, imported 78 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean. Nothing overwritten.

### oma 16 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 32a3c82e468bd8758bb7fd2a06c1713a90749db59a1721612d895ce56248267c, 7211 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 82225f46027fa59cff10daad7cfa63b4c5f4ecc529d42179758440b1f0f176fc, 3454 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0529; existing 149 lines, imported 78 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean. Nothing overwritten.

### oma 17 — wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean`
- Existing: `lean/imported/rationalhodge/oma_proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 32a3c82e468bd8758bb7fd2a06c1713a90749db59a1721612d895ce56248267c, 7211 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean` — sha256 82225f46027fa59cff10daad7cfa63b4c5f4ecc529d42179758440b1f0f176fc, 3454 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0529; existing 149 lines, imported 78 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H3.lean. Nothing overwritten.

### oma 18 — wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:proofs/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean`
- Existing: `lean/imported/formal-research/papers/hodge-conjecture/hard-lefschetz-lean4/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean` — sha256 dd4ed5dcff7271f9935eb684fcee5a61bcb0f8c7f0921b1a89ffa89dd007c143, 1890943 bytes
- Imported copy: `upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean` — sha256 f5775370bc7283dac61bd9d9da0b85f05786a2714985166da573d2c41b635362, 1123214 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0019; existing 33731 lines, imported 27266 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/proofs/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H1.lean. Nothing overwritten.

### oma 19 — wp-hodge-conjecture.R3.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean`
- Existing: `lean/imported/rationalhodge/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean` — sha256 65e635981c6313c7d2ef4d834cf3b0c6692d709978eab758f2bfc06b04b0457a, 3063 bytes
- Imported copy: `upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean` — sha256 0aa7e7c9e00849538b636c757fcae5ac5205d8c966939d7757961cdb94fc1509, 77443 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0232; existing 71 lines, imported 1567 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean. Nothing overwritten.

### oma 20 — wp-hodge-conjecture.R3.H2.R1.H2.R1.lean — THEIRS-DISTINCT
- Imported from: `open-math-agents:reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean`
- Existing: `lean/imported/rationalhodge/oma_reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean` — sha256 65e635981c6313c7d2ef4d834cf3b0c6692d709978eab758f2bfc06b04b0457a, 3063 bytes
- Imported copy: `upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean` — sha256 0aa7e7c9e00849538b636c757fcae5ac5205d8c966939d7757961cdb94fc1509, 77443 bytes
- Verdict basis: The tree copy and the open-math-agents import at HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28 are different versions of the proof/reduction for the same desk step (line-similarity 0.0232; existing 71 lines, imported 1567 lines). Both are preserved: the tree copy at its existing path, the imported version in the peer staging area at upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean. Nothing overwritten.

## Notes

- No UNRESOLVABLE items: for all 101 collisions both sides exist in the tree and were compared directly.
- Duplicate collision rows are adjudicated individually: several basenames collide at two tree paths (a `lean/drafts/` copy and a `lean/merged/sources/` copy, or the two lab README files), and the imported side is the same file in each row; the verdicts agree across each such pair.
- Nothing was pushed anywhere and no collaborator was contacted. Upstream material remains attributed peer material; no upstream code was copied into the lab's own source areas.
- Comparison receipts: `results/import-collisions-analysis-20261231.json` (per-item measured stats).
