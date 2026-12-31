# D2 — A rigorous closed-form upper bound for K_seed (Dec 31, 2026)

Work item: `collatz-d2-kseed-bound-20261231`. Typed outcome: **BOUND DERIVED**.

Disposition (Hugh, Dec 31, 2026, 11:27 AM): D2 is completeness-only. This
record delivers the respecified D2: a rigorous closed-form upper bound
K̄ ≥ K_seed, derived by propagating explicit majorants through the exact
definition chain of K_seed in Valbuena's basin paper and its Lean sources.
The definition is Valbuena's (peer material, unrefereed); the bound
derivation is ours and is checkable line by line from this record alone.
Nothing here qualifies the basin theorems themselves — that is D1, in
flight separately. The bound depends only on the source *definitions* as
written in the staged repo at commit a7275d5a, not on any theorem of the
paper.

## 1. The definition chain, recovered exactly

Paper (corpus `imported-papers-20261231/valbuena-basin-densities-20261007/tao-basin-densities.tex`):

- Eq. `eq:ct-seed-multiplier` (tex line 1834): K_seed = 4^{(L+3)·3^{q_0}+1}.
- Tex lines 1836–1838: "The formal construction fixes L = 16^b, b = 2^80,
  and takes q_0 to be the backward conductor at its fixed initial marked
  generation."
- Formal-scope section (tex lines 2764–2783), namespace
  `CollatzCanonical.BoundedInverseSeed`, verbatim:
  b := predecessorSeedBase = 2^80; C := explicitSyracuseMixingCoefficient;
  G := explicitLogarithmicSeedGeneration b C; k0 := explicitSeedFloor b G / 4
  (natural-number division); q0 := ndRootCoreBackwardConductor b k0 G;
  L := 16^b; K_seed := 4^((L + 3) * 3^q0 + 1). The paper adds: some defining
  constants use classical choice; the Lean definitions are noncomputable;
  the displayed formula "specifies one fixed positive integer" and "no
  numerical evaluation of this large constant is needed."

Lean (repo `valbuena-repo-a7275d5a-lean-sources/`, bundle
formal-stationary-envelope/source/ unless noted):

- `BoundedPredecessorDensity.lean` ll. 15–22: predecessorSeedBase := 2^80;
  predecessorSeedGeneration := explicitLogarithmicSeedGeneration
  predecessorSeedBase explicitSyracuseMixingCoefficient;
  predecessorSeedMultiplier := frozenSeedHeightMultiplier
  predecessorSeedBase (explicitSeedFloor predecessorSeedBase
  predecessorSeedGeneration / 4) predecessorSeedGeneration.
- `BoundedFrozenSeed.lean` ll. 17–18: frozenSeedHeightMultiplier b k n :=
  4 ^ ((16 ^ b + 3) * 3 ^ ndRootCoreBackwardConductor b k n + 1).
  Unfolding gives predecessorSeedMultiplier = 4^{(16^b+3)·3^{q0}+1} with
  q0 = ndRootCoreBackwardConductor b k0 G — literally the tex formula. The
  paper's identification of the two is a definitional identity, not a
  theorem we must trust.

The leaves of the chain:

- (D1) explicitSeedFloor b : ℕ → ℕ | 0 => b | n+1 => F(n) + F(n)/100
  (`ExplicitFrozenCoreSeed.lean` ll. 19–21, formal-basins-native copy
  identical). The source itself proves explicitSeedFloor_bounds (same
  file, ll. 24–33): b ≤ F(b,n) ≤ b·2^n.
- (D2) ndRootCoreBackwardConductor (b k : ℕ) : ℕ → ℕ | 0 => k
  | n+1 => H(b) + conductor (b + b/100) k n, where
  H(b) := ndGeom2ShiftedWideSymmetricHorizon b = b + ⌊3b/5⌋
  (`Geom2ShiftedWideSymmetricCoreBackwardMean.lean` l. 296;
  `Geom2ShiftedWideSymmetricBalancedCrossingRate.lean` ll. 22–27:
  Width b = 3*b/5, Horizon b = b + Width b).
- (D3) explicitLogarithmicSeedGeneration b C :=
  20000 * (Nat.clog 2 (explicitCoreEnvelope b C) + 64), and
  explicitCoreEnvelope b C := 2^467 * b * 16^b * (C + 1)
  (`ExplicitLogarithmicVariationBudgets.lean` ll. 20–21;
  `ExplicitVariationBudgets.lean` l. 22).
- (D4) C = explicitSyracuseMixingCoefficient :=
  explicitSection6MixingCoefficientAt C₀ = 2 * (C₀ * 20^6409) + 2 + 2^481,
  where C₀ := explicitRenewalPrimitiveCoefficient
  (`ExplicitNumericalSyracuseMixing.lean` ll. 22, 36–37).
- (D5) C₀ = explicitRenewalPrimitiveCoefficientAt (hE : 20 ≤ 2^170)
  (2^80) = (32 * 6409 * C_thr) ^ 6409, where
  C_thr := explicitRenewalMonotonicityThreshold fixed S₀ Λ,
  fixed := explicitRenewal_fixed hE, S₀ := 2^34 * (fixed.Pmax + 1),
  Λ := 2^80 (`ExplicitNumericalPrimitiveDecay.lean` ll. 33–37, 68–69).
- (D6) explicitRenewalMonotonicityThreshold fixed S0 L :=
  max (Case1 A E) (max (Case2 A L E) (Case3 fixed S0)), with A = 6409,
  E = 2^170 (`ExplicitCanonicalMonotonicity.lean` ll. 24–28):
  - Case1 (A E) = (128 * A * 2^(3E))^2 + 2
    (`ExplicitCanonicalCase1Threshold.lean` ll. 71–72).
  - Case2 (A B E) = max (2 * (Case1 A E + B^2 + 1) + 4)
    (max (2^(8192 * A * 2^(3E))) 2) (`ExplicitCanonicalCase2Threshold.lean`
    ll. 57–58, 95–96; `ExplicitCanonicalCase2Moment.lean` ll. 106–107).
    Here B = Λ = 2^80.
  - Case3 fixed S0 = max 1 (max (Scale fixed S0) (OuterBadJ A fixed.P)),
    Scale = 2 + fixed.P + fixed.Pmax^10
    + (8^(4 * fixed.Aweight) * (1 + fixed.Pmax)^3)^3 + (100 * S0)^2,
    OuterBadJ (A P) = (2^38 * A)^2 + 2^38 * (P + 65)
    (`ExplicitCanonicalCase3Threshold.lean` ll. 31–35;
    `ExplicitCanonicalCase3Scale.lean` ll. 22–25;
    `ExplicitCanonicalOuterBadJAbsorption.lean` ll. 22–23;
    taoSection7Prop78LowerThreshold = 1).
- (D7) fixed's fields: Aweight := 8192; P := Pmax + 1;
  Pmax := lemma79CanonicalSurvivalMaxTime 8 32768 T R
  (`ExplicitCanonicalCase3Parameters.lean` ll. 180–186), where
  T := explicitRenewalPriority E = 10 * 6409 * 2^(3E),
  R := explicitRenewalWhiteStops E
  = 2^E * (T + 3 * 8195 + 1) + 1 (same file, ll. 132–135), E = 2^170.
- (D8) lemma79CanonicalSurvivalMaxTime base Kcut T R
  := (taoSection7Case3BaseKcutNextBound base Kcut T)^[R−1] T
  (`QEndpointFreshSurvival.lean` ll. 38–40), and the one-step map is
  f(q) := NextBound base Kcut T q = q + gap(q) + 1 + T with
  gap(q) := taoSection7Case3ExitGapBoundWithBase base Kcut q
  = 10 * base^Kcut * (q+1)^3 (`Prop78Case3Event.lean` ll. 154–159,
  228–240: HeightExitBound gap q = q + gap q; LaterSearchStart
  = HeightExitBound + 1; LaterSearchBound = LaterSearchStart + threshold).
  At base = 8, Kcut = 32768: f(q) = q + T + 1 + 10·8^32768·(q+1)^3.

Classification: every quantity in the chain is a finite explicit
expression in the parameters (2^80, 2^170, 6409, 8192, 32768) — no
recursion resists unfolding: explicitSeedFloor and
ndRootCoreBackwardConductor are recursions with elementary majorants
(§2, steps B6/B7), and the survival max-time is an iterate of an explicit
polynomial map (step B1). The noncomputability the paper flags is
classical-choice packaging around these expressions; the *values* are
the expressions. No quantity in the chain is defined by an unbounded
search or an ineffective existence statement. This is the point the
intake record's digit-count estimate (~16^(2^80)·3^{q_0} for the
exponent) left open, and it closes.

## 2. The bound chain

All inequalities below are either definition unfoldings (§1), the
source's own proved bound (B6), the defining property of Nat.clog (B5),
or elementary steps verified by exact integer computation on prod3 and
vm1 (receipt §4).

- B1 (survival iterate). Let D := 10·8^32768 + 3 (≤ 2^98310). For every
  q ≥ T ≥ 1, f(q) + 1 ≤ D·(q+1)^3: indeed f(q)+1 = q + T + 2
  + 10·8^32768·(q+1)^3, and q + T + 2 ≤ 2(q+1) ≤ 3(q+1)^3
  = (D − 10·8^32768)·(q+1)^3. Induction on j then gives
  f^[j](T) ≤ D^{(3^j − 1)/2} · (T+1)^{3^j} (the induction step is
  D·[D^{(3^j−1)/2}(T+1)^{3^j}]^3 = D^{(3^{j+1}−1)/2}(T+1)^{3^{j+1}}).
  Hence Pmax ≤ P̄ := (D·(T+1))^{3^{R̄}} with R̄ from B2 (the exponent
  R−1 ≤ R̄ and the majorant is monotone).
- B2 (white stops). T = 64090·2^{3E} ≤ 2^{3E+17} (64090 ≤ 2^17);
  T + 3·8195 + 1 = T + 24586 ≤ 2^{3E+18}; so
  R = 2^E·(T + 24586) + 1 ≤ R̄ := 2^{4E+19}, E = 2^170.
- B3 (threshold). Case1 ≤ 2^{6E+20}; Case2 point ≤ 2^{6E+22};
  Case2 moment = 2^{8192·6409·2^{3E}} ≤ 2^{2^{3E+26}}
  (8192·6409 = 52,502,528 ≤ 2^26). Scale: the dominant summand is
  (8^{4·8192}·(1+Pmax)^3)^3 = 2^{294912}·(Pmax+1)^9; all five summands
  together ≤ 2^{294920}·(Pmax+2)^{12} ≤ 2^{294920}·(P̄+2)^{12};
  OuterBadJ ≤ 2^89 + 2^38·(P̄ + 67), absorbed by the same majorant.
  Hence C_thr ≤ C̄_thr := 2^{2^{3E+26}} + 2^{294920}·(P̄+2)^{12}.
- B4 (mixing coefficient). C₀ ≤ (32·6409·C̄_thr)^{6409}
  ≤ (2^18·C̄_thr)^{6409} (32·6409 = 205,088 ≤ 2^18).
  C = 2·C₀·20^6409 + 2 + 2^481 ≤ 4·C₀·20^6409 ≤ C₀·2^{32047} =: C̄
  (20^6409 < 2^{32045}; 2 + 2^481 ≤ 2·C₀·20^6409 since C₀ ≥ 1).
- B5 (generation). log₂(explicitCoreEnvelope b C) with b = 2^80:
  = 467 + 80 + 2^82 + log₂(C+1). Nat.clog 2 n ≤ log₂ n + 1 (n ≥ 1).
  G = 20000·(clog₂(·) + 64) ≤ Ḡ := 2^15·(2^82 + log₂(C̄+1) + 612)
  (20000 ≤ 2^15).
- B6 (seed floor). k0 = ⌊explicitSeedFloor b G / 4⌋ ≤ b·2^G
  = 2^{80+G} — the upper half of the source's own proved
  explicitSeedFloor_bounds (D1); no step of ours is needed here.
- B7 (conductor). Unrolling (D2): q0 = k0 + Σ_{j<G} H(b_j) with
  b_0 = b, b_{j+1} = b_j + ⌊b_j/100⌋ ≤ (101/100)·b_j, so
  b_j ≤ b·(101/100)^j; H(x) ≤ 2x. The sum is
  ≤ 2b·Σ_{j<G} (101/100)^j = 200b·((101/100)^G − 1)
  ≤ 200·2^80·(101/100)^G ≤ 2^{88+G} (using (101/100)^69 < 2, so
  (101/100)^G ≤ 2^{G/69} ≤ 2^G, and 200 ≤ 2^8). Hence
  q0 ≤ 2^{80+G} + 2^{88+G} ≤ q̄ := 2^{89+Ḡ}.
- B8 (assembly). K_seed = 4^{(L+3)·3^{q0}+1}, L = 16^{2^80} = 2^{2^82}.
  (L+3)·3^{q0} + 1 ≤ 2^{2^82+1}·2^{2q̄} + 1 ≤ 2^{2^{q̄+3}}
  (2q̄ + 2^82 + 1 ≤ 2^{q̄+2} at q̄ ≥ 2^89, and the final +1 absorbed by
  the extra level). Therefore

    K_seed ≤ K̄ := 4^{ 2^{ 2^{ q̄ + 3 } } },
    q̄ = 2^{89 + Ḡ},  Ḡ = 2^15 · (2^82 + log₂(C̄ + 1) + 612),
    C̄ = 2^{32047} · (2^18 · C̄_thr)^{6409},
    C̄_thr = 2^{2^{3·2^170 + 26}} + 2^{294920} · (P̄ + 2)^{12},
    P̄ = (2^{98310} · (T + 1))^{3^{R̄}},  R̄ = 2^{4·2^170 + 19},
    T = 64090 · 2^{3·2^170}.

  Every symbol on the right is an explicit integer expression in the
  source parameters. **K̄ ≥ K_seed. BOUND DERIVED.**

## 3. What the bound buys — the criterion with K̄ in place of K_seed

The component reduction's criterion (branch §4/§5) needs, over a verified
cutoff B, M·q(M) < 3/(256·K_seed) for all M ≥ B — usable exactly when an
effective rate for q(M) (item D4, still open) meets an explicit constant.
With K̄: the required inequality is q(M) < 3/(256·K̄·M), i.e.
log₁₀(3/(256·K̄)) ≈ −log₁₀ K̄ ≈ −0.602·2^{2^{q̄+3}}. In tower terms,
log₂ log₂ log₂ K̄ ≈ q̄ + 3 ≈ 2^{89+Ḡ}, and Ḡ itself is ≈ 2^15·log₂ C̄
with log₂ C̄ ≈ 6409·log₂ C̄_thr ≈ 6409·12·log₂ P̄ and
log₂ P̄ ≈ 3^{R̄}·(3·2^170): five exponentials over the seed scale 2^170.
No M ≥ 1 can be certified from q(M) ≤ 1 alone (that route would need
M < 3/(256·K̄) < 1). So D2 buys exactly what its respecification asked
for: the criterion is now a statement carrying a fully explicit
constant — logical completeness of the branch's quantitative core — and
no usable cutoff whatsoever; the operative blocker remains D4's
effective rate, which would have to beat a constant of this tower
height. For scale honesty: K_seed itself is barely smaller —
q0 ≥ Σ_{j<G} H(b_j) ≥ G·2^80 and G ≥ 20000·64, so
log₂ K_seed ≥ 2·2^{2^82}·3^{2^80·G}: the true constant already lives at
tower height four over 2^80; the bound loses roughly one exponential
level (in B1's iterate majorant and B3's max-absorption), nothing more.

## 4. Verification receipts

The elementary steps were checked by exact integer arithmetic
(`check.py`: the (101/100)^69 < 2 < (101/100)^70 sandwich; the floor
inequality; 10·8^32768 + 3 ≤ 2^98310; 32·6409 ≤ 2^18; 8192·6409 ≤ 2^26;
20^6409 < 2^32045; 64090 ≤ 2^17; the seed-floor recursion majorant on
samples; the conductor-sum majorant on a scaled instance; the B1 step
inequality and iterate majorant on scaled instances — 17 checks, ALL
PASS) run independently on prod3 and vm1 with byte-identical output.
Staged at share `d2-kseed-20261231/` (check.py sha256 bdee03bc…;
out-prod3.txt = out-vm1.txt sha256 88840c63…) and copied into the
Collatz tree under `results/d2-kseed-bound-20261231/`. The scaled
instances verify the *forms* of B1/B6/B7; the parameter-sized instances
are the closed forms above, whose steps are the displayed algebra —
no finite computation at the true parameters is possible or needed.
