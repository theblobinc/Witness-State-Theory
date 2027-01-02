# Upstream intake — formal-research 18f2e300 (2027-01-01, Hodge run 0506)

- Source (upstream, read-only): https://github.com/PhantasticUniverse/formal-research
- HEAD seen this run: 18f2e3009f57c3e49b59c0cfbba4d0db5a8b49b8 (git ls-remote, rc 0)
- Previous intaken HEAD: 58991b49b03a5c914367d7d5adf16626ff2bc24a (run 0446)
- Compare (GitHub API): status ahead, ahead_by 1, total_commits 1.
- rationalhodge HEAD unchanged this run: c79b70bf21a3728f78e3b9567840df71f313e896.

## New commit

- 18f2e3009f57c3e49b59c0cfbba4d0db5a8b49b8 — Xavier Butler, 2027-01-01T12:01:54Z —
  "Construct simple phase-product bundles and obstruct mixed-period gluing".
  Commit body: compute the fourfold and product extension spaces; test the
  quadratic bracket; give a partial Atiyah obstruction for shared-factor
  arrows; prove block rigidity over Artin bases for filtered products of
  simple Hom-orthogonal factors.

## Files changed (8)

- papers/hodge-conjecture/README.md (modified, +1/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/GLUING.md (added, +104; blob sha 019eb2835d29756cf93389e7077e133e75c7e550)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/README.md (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/YONEDA.md (added, +127; blob sha 205a728d318836ba9b3509fc09a8fa82538d609d)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/replay.sh (modified, +2/-0)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/verify_gluing.py (added, +315)
- papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/verify_yoneda.py (added, +127)

## Claims extracted (upstream wording, paraphrased tightly)

1. GLUING.md: on the 16-dimensional polarized Weil disk, for the split sum of
   four corners all eight off-block directions are obstructed; a simple bundle
   of rank 1153 is constructed from shared-factor extensions; its period
   tangent image is zero (period fixed even on Artin lifts). The bound eight
   is stated as an upper bound only — no bundle moving in eight directions is
   claimed.
2. YONEDA.md: a quadratic (Yoneda bracket) obstruction test; mixed-period
   coordinates vanish over every Artin base for iterated extensions of
   products from simple, mutually Hom-orthogonal lists (block rigidity);
   a partial Atiyah obstruction for shared-factor arrows under pure-arrow /
   projectively-flat-hub hypotheses.

## Verdict

- UNVERIFIED / UNFORMALIZED. Upstream code (verify_gluing.py,
  verify_yoneda.py) was NOT copied into this tree and NOT executed. No claim
  here rests on upstream say-so; any adoption requires our own fleet
  recomputation (python family, prod3/vm1) or fleet-lean qualification.
- Relation to R3 main route: none direct — this is split-Weil eightfold
  bundle/period material, not an R3 leaf discharge. R3.H2 core, leaf 92 and
  the root remain OPEN. Standing obligations remain OPEN.
- Attribution: PhantasticUniverse / Xavier Butler; upstream material keeps
  its own terms. This intake records provenance only.
