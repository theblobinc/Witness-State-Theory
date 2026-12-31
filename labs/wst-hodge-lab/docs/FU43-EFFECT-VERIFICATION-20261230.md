# FU43 effect-verification — folded 9×9 scroll matrix factorization (independent)

- **work_id:** `hodge-fu43-effect-verify-20261230` (Dec 30, 2026).
- **What was verified.** The peer reviewer's FU43 replay claims for the
  folded scroll matrix factorization: A·B = B·A = F·I₉ over ℚ,
  det A = F⁴, det B = F⁵ with constant 1, supertrace polynomial of
  461 terms homogeneous of degree 6, cokernel rank 5. Those were the
  PEER's replay results; this document is our own independent
  effect-verification, computed with a fresh stdlib-only exact-rational
  implementation written for this task (no peer code imported, no peer
  files edited: `src/scroll_monad.py`, `src/scroll_quartic_certificate.py`
  and `src/apolarity_extractor.py` were read only).
- **Serialized witness (present in the tree).**
  `witnesses/scroll-mf-matrices-serialized-20261230.json` — 251,074 B,
  sha256 `cbd9379907a2267a75c90e08d671928660c9812ad5fd1027952913794a5720cd`,
  schema `scroll-mf-matrices-serialized/v1`, seed 555. It carries F
  (99 terms), A, B (9×9 polynomial matrices, coefficients as exact
  numerator/denominator strings over 6 variables), and supertrace_P.
  The older peer file `witnesses/scroll-mf-matrices.json` (81,538 B,
  sha256 `e9e3d99230ab2944ad0398925c716ffb01b97661a2a11b470966aabc614bb0ad`)
  was compared directly against it in this run: its A, B and
  supertrace_P are entry-for-entry identical to the serialized file
  (it carries no F, which is why the serialized file is the primary
  witness here).
- **Backend split (Hugh's scaling note, Dec 30, 2026, 11:10 PM).**
  prod4 was coordination only. The two shards ran CONCURRENTLY on the
  backend: **prod3** (`tbi-production-3`, detached PID 467453) took the
  product and determinant identities; **vm1** (detached PID 4110835)
  took the supertrace and cokernel-rank checks. The witness copy on the
  recurrence share was sha-verified against the tree file before either
  shard ran. Verifier scripts (own implementation, `fractions` only):
  `verify_prod.py` sha256 `7a1e906406859082e8c81cde88ca5b313fc7eedc9ac07b675367e071be0083a5`,
  `verify_vm1.py` sha256 `7e7b7b988455bad3438e08f424cadcdbb49ff907dd8bb652416b07a8398f7aca`,
  both in `/srv/xavi-recurrence-vm1-prepare/fu43-effect-20261230/`
  (prod3 view: `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/fu43-effect-20261230/`).
  Result receipts: `result_prod3.json` sha256
  `0395f52d4ef8f0d1cc64873129e382832068d678ef27aaa515c42944ac2ee2f2`,
  `result_vm1.json` sha256
  `637b691238a5367e1f481aa0bdd6700e2b6e6ed405dc84ab0db63e4e994e8577`,
  same folder. Fleet Job quota was exhausted, so both shards ran via
  the carrier pattern (host_command, detached), as instructed.

## Per-identity verdicts

1. **A·B = F·I₉ — VERIFIED** (prod3). Polynomial matrix multiplication
   over ℚ[x₀..x₅] from the serialized file alone: 0 mismatching entries
   out of 81. F itself: 99 terms, every term of degree exactly 4.
2. **B·A = F·I₉ — VERIFIED** (prod3). 0 mismatching entries out of 81.
3. **det A = F⁴ as a polynomial identity, constant 1 — VERIFIED**
   (prod3). Deciding computations: (i) every A entry is homogeneous
   (single degree per entry) and every permutation of {0..8} whose
   entries are all nonzero (18,096 of them) has entry-degree sum
   exactly 16, so det A is homogeneous of degree 16 or zero;
   (ii) at p₀ = (2,3,5,7,11,13), F(p₀) = 867 and
   det A(p₀) = 565,036,352,721 = 867⁴ ≠ 0, so the constant in
   det A = c·F⁴ is c = det A(p₀)/F(p₀)⁴ = 1 exactly; (iii) the
   factorisation step uses A·B = F·I₉ (verified above), hence
   det A · det B = F⁹ in the UFD ℚ[x], with F irreducible (the lab's
   smoothness-certificate premise, the same premise the peer's
   determinant argument uses) and degrees 16 = 4·4 and 20 = 5·4
   forcing det A = c·F⁴, det B = c'·F⁵; (iv) independent confirmation:
   det A(p) = F(p)⁴ held at 30/30 deterministic pseudo-random integer
   points (seed 20261230, coordinates in [−6,6], F(p) ≠ 0).
4. **det B = F⁵ as a polynomial identity, constant 1 — VERIFIED**
   (prod3). Same deciding computations: every B entry homogeneous;
   all 44,160 nonzero-entry permutations have entry-degree sum exactly
   20; det B(p₀) = 489,886,517,809,107 = 867⁵, so
   c' = det B(p₀)/F(p₀)⁵ = 1 exactly; det B(p) = F(p)⁵ at 30/30 of the
   same confirmation points.
5. **Supertrace polynomial: 461 terms, homogeneous degree 6 —
   VERIFIED** (vm1). The stored supertrace_P has exactly 461 terms,
   every term of degree exactly 6. Stronger: P was RECOMPUTED from the
   serialized A and B by the Polishchuk–Vaintrob formula
   P = tr(dB₀ dA₁ dB₂ dA₃ dB₄ dA₅) − tr(dA₀ dB₁ dA₂ dB₃ dA₄ dB₅)
   (partial-derivative matrices, own polynomial arithmetic) and the
   recomputed polynomial has 461 terms, all of degree 6, and is
   term-for-term EQUAL to the stored supertrace_P.
6. **Cokernel rank 5 — VERIFIED** (vm1). At the scroll point
   (1,2,4,1,2,4): F evaluates to exactly 0 (the point lies on X), the
   evaluated B has exact rational rank 4, so the fibre of coker B at
   that point has dimension 9 − 4 = 5 — the claimed generic coker
   rank on X. (Sanity, not part of the claim: rank of A at the same
   point is 5.)

## Standing state

Every FU43 identity the peer replay reported is now verified by our
own exact recomputation, split across prod3 and vm1 as above. This
discharges the queued FU43 effect-verification; it does not by itself
promote any further claim — the sheaf identification E = coker B and
the Chern predictions in the review remain paper-level, exactly as
labelled in `docs/REVIEW-20261230-MF-COORDINATION.md`.
