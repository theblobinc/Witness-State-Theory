# Upstream intake — formal-research 6793a3a2 (2027-01-01, Hodge run 0526)

- Source (upstream, read-only): https://github.com/PhantasticUniverse/formal-research
- HEAD seen this run: 6793a3a250696453f0fbf629fefd776631a91f8e (git ls-remote, rc 0)
- Previous intaken HEAD: 18f2e3009f57c3e49b59c0cfbba4d0db5a8b49b8 (run 0506)
- Compare (GitHub API): status ahead, ahead_by 3, total_commits 3.
- rationalhodge HEAD unchanged this run: c79b70bf21a3728f78e3b9567840df71f313e896.

## New commits

- 4efcd652f6e5fa951dac705433496693871da755 — 2027-01-01T12:08:28Z —
  "Attain eight block directions via a relative fourfold cycle and a simple quotient".
  Body: use Markman's fourfold algebraicity input, allowing a non-explicit
  multiple of the Weil term and a further invariant polar correction; prove
  the tangent rank and check the fibrewise identities.
- c353dbd85a0002d5a27f31c498b016c7986e3c5b — 2027-01-01T12:12:15Z —
  "Test opposite-phase Yoneda squares and exclude disconnected positive-discriminant supports".
  Body: construct rank-80 factors with exact Gaussian-rational trace
  witnesses; separate the primitive targets from the normalized traces and
  determinants; use partial characters to prove a four-corner connectivity
  condition.
- 6793a3a250696453f0fbf629fefd776631a91f8e — 2027-01-01T12:14:07Z —
  "Bound cross-pair arrow ranks and delimit common tensor and transform escapes".

## Files changed (10, all under papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/ unless noted)

- papers/hodge-conjecture/README.md (modified, +2/-0)
- split-weil-eightfold-smoothing/README.md (modified, +4/-0)
- bundles/EIGHT.md (added, +74)
- bundles/GLUING.md (modified, +1/-1)
- bundles/MATCHING.md (added, +152)
- bundles/README.md (modified, +4/-0)
- bundles/YONEDA.md (modified, +2/-0)
- bundles/replay.sh (modified, +2/-0)
- bundles/verify_matching.py (added, +268)
- bundles/verify_moving.py (added, +74)

## Claims extracted (upstream commit wording, paraphrased tightly)

1. EIGHT.md / 4efcd652: the eight off-block directions obstructed at 0506 are
   now claimed ATTAINED via a relative fourfold cycle and a simple quotient,
   using Markman's fourfold algebraicity input with a non-explicit Weil-term
   multiple and an invariant polar correction; tangent rank proved and
   fibrewise identities checked (upstream wording).
2. c353dbd8: opposite-phase Yoneda squares tested; disconnected
   positive-discriminant supports excluded; rank-80 factors with exact
   Gaussian-rational trace witnesses; a four-corner connectivity condition
   via partial characters.
3. MATCHING.md / 6793a3a2: cross-pair arrow ranks bounded; common tensor and
   transform escapes delimited.

## Verdict

- UNVERIFIED / UNFORMALIZED. Upstream code (verify_matching.py,
  verify_moving.py) was NOT copied into this tree and NOT executed. No claim
  here rests on upstream say-so; adoption requires our own fleet
  recomputation (python family, prod3/vm1) or fleet-lean qualification.
  Note claim 1 reverses the direction of the 0506 gluing bound (upper bound
  only, no attaining bundle claimed there) — the tension is recorded, not
  resolved; our recomputation is the deciding test.
- Relation to R3 main route: none direct — split-Weil eightfold bundle/period
  material, not an R3 leaf discharge. R3.H2 core, leaf 92 and the root
  remain OPEN. Standing obligations remain OPEN.
- Attribution: PhantasticUniverse / Xavier Butler; upstream material keeps
  its own terms. This intake records provenance only.
