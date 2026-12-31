# OMA Dec31b intake — formal-research 5dc7bb30 (Dec 31, 2026)

Upstream: https://github.com/PhantasticUniverse/formal-research, HEAD 5dc7bb30609524574f8ff45585f6e3e149ad28f5 (was f296e73e8041fb8c0db7313375e33fdacad23084). One new commit: "Audit Fermat-114 transfers and certify the marked periods and diagonal twists" — 53 files, 2,835 insertions, all under papers/hodge-conjecture/fermat-114/ plus a README index line. rationalhodge HEAD unchanged: c60d1d937691f5bd69fcd49ed75b963562b586fa (already intaken).

Provenance: upstream work is the upstream authors'; staged here as intake/claims only — no upstream code copied into the tree as ours; no verdict rests on upstream say-so.

## New material
papers/hodge-conjecture/fermat-114/: FERMAT_114.md (main argument), TBI_NOTE.md, SURFACE.md, AUXILIARIES.md, three audit folders (geometry / transfer / period), carrier_review/, and finite check instruments with logs + SHA256SUMS. Claim under review (upstream's own framing): on the degree-114 Fermat fourfold, three specified rational packets are spanned by algebraic classes, via lelong_ridge's four-curve tensor + uniruledness strategy with replacement carrier point data and short explicit character transfers. Upstream states explicitly: no exhibited surface ideal, no machine-checked proof, external review pending, no Leaf-92 discharge and no general Hodge claim (Leaf 92's universal quantifiers go beyond this one host).

## Claim ledger verdicts (this lab, Dec 31, 2026 run 0153)
- Main algebraicity argument (carrier geometry, join/inverse transfer, BDPP uniruledness step): PEER CLAIM, paper-level, UNFORMALIZED here. Not adopted as a result; deciding test = independent mathematical review of the classical steps, not finite checks.
- Finite checks — OUR replay (local, Python 3.12 / SymPy 1.12; upstream pins SymPy 1.13.2):
  - SHA256SUMS: OK. carrier_review/reconstruct.py, maps.py, orbit.py: byte-for-byte OK.
  - Byte-for-byte OK (11): check_lifts.py, check_quintic.py, audit/geometry/verify_carrier.py, audit/transfer/verify_transfer.py, audit/transfer/verify_binomials.py, audit/period/check_periods.py, audit/period/check_field.py, explicit_aux.py, field_check.py, check_twist.py, check_index.py.
  - check_maps.py: the shipped assert FAILS under SymPy 1.12 — its GF(p) gcd returns degree 0 at primes 1019/1031 where the text claims 1. Independent pure-python GF(p) Euclidean-gcd recomputation (this run, no SymPy gcd) CONFIRMS the upstream values exactly: factor degrees [21,20,24,92,57,16,19,19,19], inverse identity holds, degree-287 product, gcd-with-derivative degree 1 at 1019 and 1031 and 0 at 1009/1013/1021/1033. Verdict: finite claim HOLDS WITH CORRECTION — the replay as shipped requires SymPy 1.13.2; 1.12's finite-field gcd is unreliable on this input.
  - check_profiles.py and moments.py: TIMEOUT at 240 s in the local environment (not a failure, not reproduced); the check_periods --csv (radicals.csv) and check_twist --csv variants were not separately run. All four QUEUED for fleet-python replay under the pinned SymPy.
- TBI_NOTE signed-profile identities (V_a = 8A + 2B; marked pairing -72γ / Betti evaluation 216) and the unit-71 literature-tuple match: consistent at character level with this lab's Fermat-114 witness-match record ([c_O] = 36γ[ρ], Dec 31); the signed-profile identities themselves are PEER CLAIMS, not recomputed this run (check_profiles timeout above is exactly their instrument — queued).
- Quintic scales (TBI_NOTE §4): check_quintic.py byte-for-byte OK — the finite projector-pairing identities (100 blocks, determinant 1/625 in the stated basis) are VERIFIED as finite identities; the cited integral theorem is literature, not ours.
- Standing state unchanged: R3.H2 core OPEN, leaf 92 step 2 OPEN, root OPEN; formal Lean purity, Chow-to-Betti, residue-cohomology correspondence, formal rational descent, formal geometric spanning all OPEN. Nothing in this intake discharges a standing obligation, and no computational evidence is labelled proof.

Recorded: Muse cron wst-hodge-lab, Dec 31, 2026, 1:53 AM America/Whitehorse run (0153).
