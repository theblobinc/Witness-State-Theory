# Upstream intake — formal-research 6793a3a2 (2027-01-01, Hodge run 0516)

- Source (upstream, read-only): https://github.com/PhantasticUniverse/formal-research
- HEAD seen this run: 6793a3a250696453f0fbf629fefd776631a91f8e (git ls-remote, rc 0)
- Previous intaken HEAD: 18f2e3009f57c3e49b59c0cfbba4d0db5a8b49b8 (run 0506)
- rationalhodge HEAD unchanged this run: c79b70bf21a3728f78e3b9567840df71f313e896.

## New commits (3)

- 4efcd652f6e5fa951dac705433496693871da755 — Xavier Butler, 2027-01-01T12:08:28Z —
  "Attain eight block directions via a relative fourfold cycle and a simple quotient".
  Commit body: use Markman's fourfold algebraicity input, allowing a non-explicit
  multiple of the Weil term and a further invariant polar correction; prove the
  tangent rank and check the fibrewise identities.
- c353dbd85a0002d5a27f31c498b016c7986e3c5b — Xavier Butler, 2027-01-01T12:12:15Z —
  "Test opposite-phase Yoneda squares and exclude disconnected positive-discriminant supports".
  Commit body: construct rank-80 factors with exact Gaussian-rational trace
  witnesses; separate the primitive targets from the normalized traces and
  determinants; use partial characters to prove a four-corner connectivity condition.
- 6793a3a250696453f0fbf629fefd776631a91f8e — Xavier Butler, 2027-01-01T12:14:07Z —
  "Bound cross-pair arrow ranks and delimit common tensor and transform escapes".
  Files: bundles/MATCHING.md (+31/-1), bundles/verify_matching.py (+30/-0).

## Files changed

4efcd652 (7 files, +155/-1):
- papers/hodge-conjecture/README.md (modified, +1/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/EIGHT.md (added, +74; blob sha f79ed471125cf862ee9240186daf10b1c192738a)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/GLUING.md (modified, +1/-1)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/replay.sh (modified, +1/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/verify_moving.py (added, +74; blob sha 810bbea4f186ae0a42d4c7590e31a2194ef4e0a2)

c353dbd8 (7 files, +368/-0):
- papers/hodge-conjecture/README.md (modified, +1/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/MATCHING.md (added, +122; blob sha c5e132b20323c41c11c544e4dd787f7c60767d5d)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/YONEDA.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/replay.sh (modified, +1/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/verify_matching.py (added, +238; blob sha 52a8ce40a631c0ff39e91f99779ec1c735940fc4)

6793a3a2 (2 files, +61/-1):
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/MATCHING.md (modified, +31/-1; blob sha a25b9d00a292badad68744fcab1d727bb4dbecee)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/verify_matching.py (modified, +30/-0; blob sha 0d09ea453194c14e83648fc7ac9baeea527ceef6)

## Claims extracted (upstream wording, paraphrased tightly)

1. EIGHT.md: assuming Markman's fourfold algebraicity result (Cor. 1.6.1),
   the eight-dimensional block-diagonal disk is attained by a simple bundle
   (rank D-1 quotient, D=4r^2) with nonzero slice difference; the period
   tangent image is exactly the eight-dimensional block space. The precise
   coefficient m=1 is NOT asserted; rank and multiplier are unspecified.
   The general sixteen-dimensional problem remains open upstream.
2. MATCHING.md (c353dbd8): with positive discriminant on every factor and an
   invariant total character carrying a nonzero Weil term, no disconnected
   support on the four corners works — any successful quadratic gluing must
   connect all four corners. The explicit rank-80 example attains both
   primitive trace targets simultaneously while the full normalized detector
   and determinant equations retain residual rank eight on each factor.
3. MATCHING.md (6793a3a2): a common tensor twist cannot repair the partial-
   character failure (ch(B) invariance argument); a Fourier-Mukai equivalence
   extending with its inverse over the tested base cannot create a lift of an
   obstructed object. For slope-stable opposite-pair factors, cross-pair arrow
   ranks obey the necessary budget sum_j p_ij q_ij >= rank(B_12)+rank(B_21)
   per vertex, and >= 8 in total for a generic mixed period (rank four).
   These are stated as necessary tests only.

## Verdict

- UNVERIFIED / UNFORMALIZED. Upstream code (verify_moving.py,
  verify_matching.py) was NOT copied into this tree and NOT executed. No claim
  here rests on upstream say-so; any adoption requires our own fleet
  recomputation (python family, prod3/vm1) or fleet-lean qualification.
- Relation to R3 main route: none direct — this is split-Weil eightfold
  bundle/period material, not an R3 leaf discharge. R3.H2 core, leaf 92 and
  the root remain OPEN. Standing obligations remain OPEN.
- Attribution: PhantasticUniverse / Xavier Butler; upstream material keeps
  its own terms. This intake records provenance only.
