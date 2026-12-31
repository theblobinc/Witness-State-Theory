# Verdict on the signed-cancellation √|Δ| degree claim (Dec 30, 2026)

**Verdict: CONFIRMED WITH CORRECTION.** The exact arithmetic in the staged
rationalhodge liaison package is correct in every particular we recomputed,
including the discriminant ladder 27/36/51/64. The headline conclusion drawn
from that arithmetic upstream — that a Δ-independent universal degree floor
across minimal-liaison classes is refuted — is **not** established by the
package, because the one step that would carry the conclusion is a hypothesis
inside the package, not a theorem in it, and the package exhibits no family
of minimal-liaison representatives with unbounded |Δ|. The corrections are
stated precisely in §4. Nothing in this verdict is a fitted or
partially-checked certificate; the typed outcome NEEDS_HIGHER_DEGREE_RUNG was
not triggered, because no certificate was issued at any rung.

## 1. The claim, extracted exactly from the staged material

Sources (delta staging, `labs/wst-hodge-lab/upstream/rationalhodge-delta-20261230/`):

- `SignedLiaisonCancellationAndDiscriminantDescentBridge.lean` (10,650 B,
  sha256 of the staged copy as read back this run; five theorems claimed in
  its header, zero `sorry` in the file as staged).
- `signed_liaison_descent.py` (22,405 B), the companion Python engine.

The definitions both files share, for a smooth surface S on a smooth quartic
fourfold X₄ ⊂ ℙ⁵:

- Self-intersection by the normal-bundle Chern formula:
  ⟨S,S⟩ = 7·d + 2·(H·K) + K² − e(S), where d = deg S.
- Primitive Hodge discriminant: Δ(S) = 4·⟨S,S⟩ − d².
- One complete-intersection link with k_CI = e₁·e₂ replaces
  d ↦ d′ = 4·k_CI − d and ⟨S,S⟩ ↦ s′ = 4·k_CI² − 2·k_CI·d + s.

The √|Δ| claim itself is Theorem 4 of the bridge
(`quadratic_envelope_forces_sqrt_discriminant_degree_lower_bound`), stated
there in full: **if** a minimal liaison-class representative S′ satisfies a
quadratic envelope |Δ(S′)| ≤ C·(d′)², **and if** C·D_floor² < |Δ(S)|, **then**
D_floor < d′. The bridge's header and the Python module's docstring present
this as "refuting any Δ-independent universal degree floor across
minimal-liaison classes". The Python instantiates the envelope with C = 3 in
its Regime C, from the asserted bound ⟨S,S⟩ ≤ d² (so Δ = 4⟨S,S⟩ − d² ≤ 3d²),
giving d_min(Δ) = ⌈√(|Δ|/3)⌉.

The discriminant ladder is Theorem 5 of the bridge and the
`CANONICAL_QUARTIC_SURFACES` table of the Python: CI K3 Δ=0, ℙ² Δ=27,
Q₂ Δ=36, S(1,2) Δ=51, S(2,2) Δ=64.

One staging defect, recorded for completeness: `signed_liaison_descent.py`
imports `MultiPrimeHadamardSignatureOracle` and `RationalSchubertChart` from
sibling modules (`.rational_instant_transducer`, `.symbolic_pathfinder`) that
are **not** in the delta staging, so the colon-ideal engine cannot be run
from the delta staging alone. The degree-bound claim, however, depends only
on the record arithmetic (the formulas above), which is self-contained in
the staged file, so this defect does not block the present verdict.

## 2. Method

Independent recomputation, written from the definitions in §1 (not by
running the staged Python), in exact rational/integer arithmetic (Python
`fractions.Fraction` and integers only; no floats except where a square
root is reported as a bound and immediately re-checked by squaring), executed
on prod3 (host `tbi-production-3`) via the host_command carrier. prod4 was
used for storage and light reads only. The associate-frontier probe design
(measure (deg Z⁺, deg Z⁻) before and after one exact residual liaison step,
testing monotonic decrease) was followed in §3.3.

## 3. What recomputation confirms, exactly

### 3.1 The discriminant ladder (Hugh's anchors)

| Surface | d | H·K | K² | e | ⟨S,S⟩ | Δ = 4⟨S,S⟩ − d² |
|---|---|---|---|---|---|---|
| CI K3 | 4 | 0 | 0 | 24 | 4 | 0 |
| ℙ² | 1 | −3 | 9 | 3 | 7 | 27 |
| Q₂ | 2 | −4 | 8 | 4 | 10 | 36 |
| S(1,2) | 3 | −5 | 8 | 4 | 15 | 51 |
| S(2,2) | 4 | −6 | 8 | 4 | 20 | 64 |

Every value matches the staged claim exactly, including our previously
verified S(2,2) anchor Δ=64. **The ladder is CONFIRMED.**

Consistency check at larger degree: for the complete-intersection surfaces
X₄ ∩ V(a,b) in ℙ⁵, 1 ≤ a ≤ b ≤ 4, the Chern computation (c(T_S) =
(1+h)⁶/((1+4h)(1+ah)(1+bh)), e(S) = d·[h²]c(T_S)) gives 4·⟨S,S⟩ = d² and
Δ = 0 in all ten cases (degrees 4, 8, 12, 16, 16, 24, 32, 36, 48, 64), as it
must, since such a surface's class is exactly ab·[H²], with no primitive
part. The formula machinery is consistent where an independent answer is
known.

### 3.2 Liaison invariance of Δ

The identity Δ(d′, s′) = Δ(d, s) under d′ = 4k − d, s′ = 4k² − 2kd + s was
checked exactly on 120,480 triples (k = 1..12, d = 1..40, s = −50..200):
**0 violations.** It is a ring identity, and Theorem 2 of the bridge is
correct as stated.

### 3.3 The peeling probe (associate-frontier design)

Base pair: Z⁺ = S(2,2) (d=4, Δ=64) and Z⁻ = ℙ² (d=1, Δ=27). Both were
inflated by the same even link schedule (k_CI = 3, then k_CI = 20), then
peeled greedily. Pair degree sum: **141 inflated → 19 after one residual
liaison step on each component → 5 at the floor**, returning exactly to the
base degrees (4 and 1). Every step strictly decreased each component degree
(S(2,2): 72 → 8 → 4; ℙ²: 69 → 11 → 1), and Δ stayed exactly invariant at
every step (64 and 27 respectively). **Strict monotonic descent to the base
floor is CONFIRMED on this probe** — finite evidence for the descent half of
the associate's Item 1 hypothesis, at these anchors.

### 3.4 The conditional envelope algebra

Given the envelope hypothesis |Δ| ≤ C·d², the conclusion that no
representative has degree ≤ D_floor whenever C·D_floor² < |Δ| is exact
algebra. It was checked exhaustively in the C = 3 form (every d = 1..200 and
every integer Δ with |Δ| ≤ 3d²; 16,120,400 cases): **0 violations.** Theorem
4 of the bridge is correct **as the conditional statement it is**.

## 4. The corrections — why the headline conclusion does not follow

**Correction 1: the envelope is a hypothesis, not a result.** Theorem 4
takes the envelope as an assumption (`h_env`). Nothing in the staged package
proves that minimal liaison-class representatives on a quartic fourfold
satisfy |Δ| ≤ C·d² for any universal constant C. The Python's Regime C does
not prove it either: it asserts ⟨S,S⟩ ≤ d² in a comment ("for maximal
positive-index single-component lattice vectors with ⟨S,S⟩ = d²:
Δ = 3·d²"), i.e. it assumes the maximal case and reads the bound off. A
universal degree floor is refuted only if a single C works for all minimal
representatives; that is exactly the unproved step.

**Correction 2: no minimal-class family with |Δ| → ∞ is exhibited.** The
refutation also needs minimal-liaison classes of arbitrarily large |Δ|.
The only single-surface ladder actually computed in the package, the
rational scroll ladder (H·K = −(d+2), K² = 8, e = 4, hence ⟨S,S⟩ = 5d and
Δ = 20d − d²), does not grow: recomputed here to d = 30, Δ peaks at
**Δ = 100 at d = 10**, returns to 0 at d = 20, and goes negative thereafter
(Δ = −300 at d = 30). Whatever other families might do, the package's own
computed ladder is bounded, so the package does not exhibit the unbounded
discriminants its headline requires. Whether minimal classes of arbitrarily
large |Δ| exist at all is precisely the associate's open question; the
package assumes the answer it needs.

**Correction 3: Regime A refutes only a component-degree floor, not the
associate's floor.** The package's Regime A (signed combinations
a₁[ℙ²] − a₂[S(2,2)], orthogonal pairing assumed) reaches Δ = 27a₁² + 64a₂²
with every irreducible component of degree ≤ 4: Δ = 5,824 at (8,8) and
Δ = 36,400 at (20,20), recomputed exactly. That does refute a floor phrased
in terms of the maximum irreducible component degree. But the associate's
Item 1 law is about deg Z⁺ and deg Z⁻ of the composite cycles, i.e. total
degree, and in Regime A the total degree a₁ + 4a₂ grows with √Δ: over the
full grid 1 ≤ a₁, a₂ ≤ 20, the exact ratio (total degree)²/Δ stays between
36/679 and 1521/5299, so total degree ≥ √(36/679 · Δ) ≈ 0.23·√Δ throughout.
Regime A is therefore *consistent* with √|Δ| growth of the quantity the
associate's law actually names; it does not refute a floor on that quantity.

## 5. Bottom line for the two hypotheses

- The √|Δ| lower bound **as a conditional statement** (envelope in, bound
  out), the liaison invariance, the ladder, and greedy monotonic descent on
  the tested probe: **CONFIRMED exactly.**
- The claim that this **refutes** the associate's Item 1 bounded-floor
  hypothesis: **NOT ESTABLISHED.** It is blocked on two named missing
  pieces, either of which is a concrete next problem rather than a
  narrative gap: (i) a proof (or a counterexample surface, which would be
  recorded as NEEDS_HIGHER_DEGREE_RUNG for the envelope at C = 3) that
  minimal liaison representatives satisfy a universal quadratic envelope
  |Δ| ≤ C·d²; and (ii) one explicitly constructed family of minimal-liaison
  classes with |Δ| → ∞. Until both exist, the floor hypothesis and the
  √|Δ| law are both open, and the verified content is the conditional
  implication between them.

**Provenance and discipline.** Upstream material is Patrick Kelava's
(rationalhodge delta 2c1727cd → 7c99f327, staged Dec 30, 2026); this verdict
is Us's recomputation of it. All compute ran on prod3; no peer in-flight
files were edited; the staged upstream files were read, never executed.
Recomputation scripts and raw outputs are retained in the main chat's
working folder (`~/workspace/sqrt-verify-20261230/`, scripts `recompute.py`
and `recompute2.py`, outputs `recompute-out.txt` and the share copies
`sqrtverify-20261230/out.json`, `out2.json` on the recurrence share).
