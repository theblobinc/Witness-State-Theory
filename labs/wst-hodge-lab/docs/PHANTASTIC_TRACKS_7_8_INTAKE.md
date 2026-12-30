# PhantasticUniverse Tracks 7–8 intake (2026-12-30)

Upstream: https://github.com/PhantasticUniverse/formal-research/tree/main/papers/hodge-conjecture
Head advanced from intake baseline `476511ef` to `905cbc79bb`
(2026-12-30T10:03:51Z), adding two Hodge tracks. License remains
NOASSERTION: cite rather than redistribute; nothing copied into the lab
beyond this audit record.

## Track 7 — Non-isolated singular divisors

Source hashes (SHA-256 prefixes): tex `d87f1dd6dc08be13`, verifier
`bcac8f2af2be21a2`, README `9ff04fadb123bc9e`.

Verifier independently replayed: **ALL TRACK 7 VERIFICATIONS PASSED
(EXIT 0)**, including:

- Universal apolar containment floors on Fermat X3..X6 for the Stanley
  strong-Lefschetz class `Sigma_SL = (x0+...+x5)^{3d-6}`: injective
  multiplication `M_e(Sigma_SL)` for `e <= k_2(d)`, hence vanishing
  apolar ideal in low degrees with no singularity hypotheses.
- Veronese symbolic-square drop (`dim I_V^{(2)}(3) = 1`, spanned by
  `det M`) and mixed-partial rigidity (dimension 6, spanned by `x_i^d`).
- Curve-singular no-go sharpness on a line and a plane conic.

**Independent lab cross-check:** with our own `apolarity_extractor`,
`Sigma_SL` reduced in the Fermat sextic Jacobian ring has all 1751
middle monomials and `K_e(Sigma_SL) = 0` for `e = 1, 2, 3`, matching
the track's injectivity claim in that range. Higher `e` and the
geometric no-go theorem statements remain source-level (not
line-audited here); they are exclusion results, not existence results.

Relevance: strengthens the lab's apolarity exclusion lane (support
degree floors) and matches our finding that low-degree apolar kernels
can vanish for full-support classes — reconstruction must then come
from higher-degree or non-apolar generators.

## Track 8 — Sextic Jacobian and monad frontier

Source hashes: tex `b8182c56d7b315f4`, verifier `ee77708724c40d19`,
README `af3081c5f9938c08`.

Verifier independently replayed: **188 checks, 0 failures**, including
cone formulas, character obstructions, and a surface table whose
primitive self-intersections match our normal-bundle computations
(plane on sextic: `gamma^2 = 125/6`, agreeing with
`d^2 - 3d + 3 - 1/d` at `d = 6`).

Relevance: its monad/minimal-rank propositions and moving-kernel
deficit tables are candidate inputs for the lab's monad synthesis
campaign, but numerical Chern data is not sheaf existence; treat as
research inputs pending geometric audit, same standard as prior tracks.

## Rationalhodge / OMA

No change: rationalhodge head `d1552813a8` (argon10 package, already
intaken as Dec30d/repair), no new associate PRs in the latest OMA
listing within the checked window.
