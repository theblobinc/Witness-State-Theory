# VERIFY — Dec30L Wasm/NTM antithesis + finite-floor arithmetic (Dec 30, 2026)

Effect-verification by Muse (lefttosolve orchestration run, Dec 30, 2026) of
the Dec30L intake material from upstream rationalhodge @ fe9d1d87:
`orchestrate_ntm_wasm_seam_hodge.py` Phase C and
`WasmNtmUniversalFloorClosureAndSeamCertBridge.lean` Theorem 1.

## What was verified (our instruments, exact integer arithmetic)

Driver: `run_antithesis_replay.py` (ours, stdlib-only), staged sha-verified on
the recurrence share (`fu44verify-20261230/`, script sha256
fa87a2cbc4606a111f37af52c0774c9fc5dd97478b53ed59fa05ed0a1b6c6d38) and run on
prod3. Result receipt: `antithesis-replay-result.json` in the same share
directory. Method: our own implementation of the hop rule as extracted in
docs/ALGORITHM-HUNT-WHITE-PAPER-20261230.md (m = isqrt(27Δ−1),
τ = ⌊(m+d)/4⌋, u = 4τ−d, q = ⌊(u+13)/27⌋, peel against plane (1,7)),
plus our own reimplementation of the bridge's three definitions
(hodgeDiscriminant, thesisPeelStep/antithesisAccreteStep, rank3PrimGramDet).

- **All 13 Phase C targets VERIFIED**: the 9 floor representatives
  (Δ ∈ {3,4,7,8,11,12}), Δ=115 (1 hop → floor 3), Δ=100015 (1 hop → anchor
  36), Δ=1000003 (2 hops → anchor 27), Δ=10000003 (2 hops → anchor 27).
  Every hop satisfies the exact identity 27Δ′ = (27Δ − u²) + (u − 27q)²,
  and accretion along the recorded (q, τ) tape reconstructs the starting
  (d, s) EXACTLY in all 13 cases.
- **All 12 finite-floor table entries VERIFIED**: for every validPDHop
  tuple in the bridge's Theorem 1, the rank-3 Gram determinant
  Δ_P·Δ₀ − (4τ − d·d_P)² is strictly positive (72, 44, 396, 8, 188, 152,
  272, 8, 368, 128, 80, 72), the peel lands exactly on the claimed
  (d₁, s₁), the accrete step inverts it exactly, and the claimed target
  discriminant matches (36/15/36/51/36/51/36/51/64/64/3/36).

Verdict: the ARITHMETIC content of the bridge's Theorem 1 and of the
orchestration's Phase C is **VERIFIED**. This matches the earlier
hand-verification of the Δ=10,000,003 two-hop example in the white paper.

## What was NOT verified / not run

- The Lean file itself was NOT compiled by us: it carries a blanket
  `import Mathlib`, and its remaining theorems are elementary in content
  (Thm 2 by `omega`, Thm 3 by `simp`, Thm 4 a ring identity, Thm 5
  `Nat.pow_lt_pow_right`, Thm 6 by `omega`). It stays in the
  HODGE-LEAN-UNCONDITIONAL qualification queue (Q10) as an intake DRAFT:
  narrowed imports + clean build rc 0 + axiom audit + sorryAx 0 still owed
  before any of it counts as kernel-qualified on our books.
- The WASM binaries and the orchestration script were NOT executed:
  the script is not self-contained — it imports `argon10_manifold` from a
  hard-coded path on the author's machine (/home/pat/workspace/
  weather9_balanced_depth_fork), writes its atlas to another hard-coded
  local path, and requires python-flint, torch, numpy, matplotlib and
  Node.js (wasm_ntm_seam_runner.mjs). The fleet python image is
  stdlib-only. Its Phase A seam-cofactor generation therefore remains an
  upstream self-report (UNVERIFIED); Phase B is self-test scaffolding.
  Nothing in Phases A–C emits candidates for our open obligations
  (Chow-to-Betti, residue correspondence, spanning, descent, pairing):
  its outputs are accretion tapes and seam cofactor tuples for its own
  generated instances, plus a report JSON/PNG.
- The seam itself remains as the white paper found it: the identity
  G = A₃L₀ + B₃L₁ + C₂Q₂ is a containment certificate for a GIVEN seam
  carrier; no construction/smoothing algorithm for the carrier exists in
  the material.

Provenance: upstream material read-only from
github.com/patrickkelava1994-bot/rationalhodge @
fe9d1d87a16d082ff7ef3b0c677b011d6c33fa20; no upstream code copied into
this tree; the replay driver is ours.
