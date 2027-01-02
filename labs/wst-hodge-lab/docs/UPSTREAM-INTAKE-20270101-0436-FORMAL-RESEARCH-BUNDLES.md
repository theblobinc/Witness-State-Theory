# Upstream intake — formal-research b5052949 (2027-01-01)

- Source: https://github.com/PhantasticUniverse/formal-research
- Previous intaken HEAD: 31aa1888234dbdd450d97d33d9eba1136f46a6d6 (run 0406, split-Weil intake)
- New HEAD: b505294947607359f078d844167dc8248087bff1 (git ls-remote rc 0, this run)
- rationalhodge HEAD unchanged: c79b70bf21a3728f78e3b9567840df71f313e896
- Commit (per GitHub commit page, read this run): "Test nonlinear theta corrections and realize two simple split Weil bundles"
  - Adds papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/ (README, replay.sh, verify_periods.py, verify_presentation.py): simple rank-eight bundles, trivial determinant, nonzero slice difference on the central product; constructions move in four period directions (rotation model) and zero (diagonal model); recovering line summands from a lift limits bundles to those directions; stability NOT asserted.
  - Adds/updates theta_jets/NONLINEAR.md and theta_jets replay/verify_cubic/verify_nonlinear material: degree-five cubic calculation leaves the unrestricted star open.
  - Corrects the eightfold cycle invariant: [W_8^LCI] = 64H + 64 R_mat (was 64H + 64R), and Delta(W_8^LCI) = 147,456 (was 73,728) — a factor-two normalization correction via integral diagonal slices (R_mat = symmetric pair of off-diagonal units).
  - GCD-48 law restated in the rotation basis of the slice calculation; sharp GCD 48 attained at (2,1).
- Provenance/attribution: upstream work is PhantasticUniverse's; NOT copied into this tree as ours, code NOT executed by this lane.
- Claim verdict: UNVERIFIED / UNFORMALIZED pending our own fleet recomputation. No verification rests on upstream say-so. The Delta correction (73,728 -> 147,456) is recorded as an upstream self-correction, not as our verified result.
- R3 impact: none direct — this is split-Weil eightfold material, not an R3.H2 descendant leaf. R3.H2 core, leaf 92 and root remain OPEN.
