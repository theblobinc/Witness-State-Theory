# Frontier F-3 — UnitDiagonalDefect: a typed-state proposal for the cycle flow defect (Dec 31, 2026)

Status: **PROPOSAL. The type name UnitDiagonalDefect is proposed here, not
adopted.** Adoption is a DUO-math taxonomy decision for the programme; this
document states the type, its laws, its finite verification, and the
surfaces that would use it, so the decision can be taken on a complete
record. Nothing in this document changes the status of any branch theorem:
P1/P2 remain open and conditional, and the cycle-flux gate
lim J(N) = d_1 remains a reviewed conditional criterion, not a result.

Provenance: frontier F-3 of the WCAS crosslab connection scan (branch
§22, item H-4 PARTIAL; WCAS crosslab note
wcas-crosslab-20261231-collatz-frontier-scan.md). The scan's finding: the
cycle flow defect Δ's finite form behaves as a typed unit, not a bare
zero, and no existing type in the tree covers it — neither the Collatz
typed-state list nor the DUO Projection lab's rank-defect typing contains
it. This proposal is the F-3 deliverable.

## 1. The phenomenon

Fix a sign s in {+1, -1} and the ordinary map T_s(x) = x/2 if x is even,
3x + s if x is odd. For a finite start set {1..X} let count_X[a] be the
number of starts whose orbit reaches a (a start entering a cycle reaches
every vertex of that cycle, so cycle vertices carry the full component
mass). The finite flow defect at a is

  Δ_count(a) = count_X[2a] + count_X[odd predecessor of a] − count_X[a],

where the odd predecessor is (a−1)/3 when a ≡ 4 (mod 6) for s = +1 and
(a+1)/3 when a ≡ 2 (mod 6) for s = −1, and the term is absent otherwise.
Three exact finite facts hold (verified lanes in §5):

- at every nonperiodic a, Δ_count(a) is exactly −1 — not approximately,
  not on average: count_X[a] = count_X[2a] + count_X[odd predecessor] + 1,
  the +1 being the single start n = a itself;
- summed over a full cycle C, Σ_{a in C} Δ_count(a) = mass(C) − |C|
  exactly;
- the partial sums satisfy J_count(N) := Σ_{a ≤ N} Δ_count(a) = X − N
  exactly.

In the density layer (the reviewed infinite form, §3), the same defect
satisfies Δ(a) = 0 at every nonperiodic point. Under ordinary notation
the finite −1 and the limiting 0 are written as if they were different
kinds of statement about different objects. They are not: the density
statement is the X → ∞ shadow of the finite one, and what the limit
discards is exactly one unit per point — the diagonal start itself. The
programme's no-bare-zero rule exists for precisely this situation: a
vanishing that carries type data must not be written as a bare zero.
The finite defect at a nonperiodic point is a typed state, and this
proposal names it.

## 2. The proposed type

**UnitDiagonalDefect** (proposed) is the typed state of a vertex a of the
signed ordinary-map graph at which the predecessor classes undercount
the reaching starts by exactly the diagonal unit.

- **Domain:** vertices a of the T_s graph (s = +1 or −1), with a
  nonperiodic. (At periodic points the defect is a different typed
  object — the off-cycle feeder mass of §3 — and this proposal does not
  name it.)
- **Codomain / record:** the witness record ⟨a, diag(a)⟩, where diag(a)
  is the diagonal start n = a itself (see §4).
- **Typed-zero behaviour:** in the density layer the state presents as
  Δ(a) = 0, but the zero is typed. It is distinct from each of the
  standing typed vanishings:
  - it is **not exact cancellation**: the predecessor counts do not
    cancel count_X[a]; they fall short of it by one, at every scale X;
  - it is **not multiplicative annihilation**: no product is being
    annihilated;
  - it is **not the additive identity** (the typed empty-magnitude
    record ε): nothing is adjoined to reach zero — a term is *missing*,
    and the missing term is a specific, nameable start;
  - it is **not projection-kernel membership**: no projection is applied
    and a is not in any kernel; a is reached, by exactly one start that
    no predecessor class accounts for;
  - it is **not unobserved-vs-below-resolution**: the unit is observed
    exactly at every finite scale; it is the passage to the density
    limit, not any finite observation, that makes it invisible.
  The state's signature is: *defect of the predecessor partition at a,
  of magnitude exactly one diagonal unit, at every finite scale,
  vanishing in density only as the shadow −1/X.*
- **Layer tagging (per the programme's notation discipline):** in the
  witness layer the defect at a nonperiodic point is written as the
  typed record UnitDiagonalDefect(a), never as the bare number 0 or the
  bare number −1 without its witness. In the code layer the integer −1
  remains plain, under the standing code exemption. The density-layer
  statement Δ(a) = 0 is retained as a density statement and, where this
  type is adopted, annotated as the shadow of UnitDiagonalDefect(a).

## 3. The three laws

Each law is stated in its finite form (exact integer identity, the form
this type governs) and its infinite form (the reviewed density
statement), with the relationship between them stated explicitly. The
two forms are never conflated.

**Point law.** Finite: for every nonperiodic a ≤ X,
Δ_count(a) = −1, i.e. count_X[a] = count_X[2a] + count_X[odd pred] + 1.
Infinite (reviewed, parallel critical-path review §(D), conditional on
Valbuena density existence): Δ(a) = 0 at every nonperiodic a, because
the predecessor basins partition the reaching set up to the singleton
{a}, which is density-null. Relationship: Δ(a) is the X → ∞ limit of
Δ_count(a)/X; the finite law's unit is exactly what the limit divides
away. The type lives in this gap: at no finite scale is the defect a
zero, and at the limit nothing but the type records why it became one.

**Cycle law.** Finite: for every cycle C of T_s,
Σ_{a in C} Δ_count(a) = mass_X(C) − |C| exactly, where mass_X(C) is the
number of starts reaching C. Infinite (reviewed, same source):
Σ_{a in Γ} Δ(a) = d(C_Γ), the component density, by exact telescoping —
the first-entry feeder basins partition the component minus the finite
cycle. Relationship: each of the |C| cycle vertices contributes its own
diagonal unit to the finite sum (a cycle vertex's own start reaches it
without entering through a feeder), so the finite form carries the
correction −|C|, i.e. −|C|/X in density units, which vanishes as
X → ∞ while the feeder density survives. The boundary error of the
finite cycle-flux shadow is therefore not an error term of unknown
origin: it is |C| diagonal units, one per cycle vertex, each of this
type.

**Partial-sum law.** Finite: J_count(N) = Σ_{a ≤ N} Δ_count(a) = X − N
exactly (for N in the verified range, §5). Infinite (reviewed, same
source): J(N) := Σ_{a ≤ N} Δ(a) equals, by pure algebra in the
definition, the shell difference Σ_{N<b≤2N, b even} d_b −
Σ_{(N−1)/3<b≤N, b odd} d_b, with no error term; Δ ≥ 0, J is
nondecreasing, and lim J(N) = Σ over all cycles d(C_Γ), so
lim J(N) = d_1 if and only if there are no nontrivial cycles.
Relationship: Ĵ_X(N) = J_count(N)/X = 1 − N/X at finite scale; the −N
is one diagonal unit for each of the N points summed over (each
nonperiodic a ≤ N contributes its unit; the periodic points' feeder
contributions and the diagonal units combine to the same closed form),
and the limiting J(N) retains the feeder mass while the N units wash
out at rate N/X for fixed N. The criterion lim J(N) = d_1 is a
statement about the infinite form; its finite shadows are typed sums
of this unit plus feeder mass, and quoting a finite Ĵ(N) as if it were
J(N) without the diagonal correction is exactly the bare-zero collapse
this type exists to prevent.

## 4. What a witness of this type is

A witness of UnitDiagonalDefect(a) is the diagonal start itself:
the start n = a, together with the checkable certificate that a is
nonperiodic and that every other start reaching a passes through
exactly one of its predecessor classes (2a, or the odd predecessor
when it exists). The witness is a concrete integer, not an existence
claim: n = a reaches a in zero steps, and reaches it through neither
predecessor class, which is the whole content of the −1. Checking a
witness is finite and exact: confirm f-orbit of a does not return to a
(a nonperiodic), and the predecessor partition identity
count_X[a] − count_X[2a] − count_X[odd pred] = 1 at any scale X ≥ a.

## 5. Finite verification

Prior evidence (other lanes, their receipts): the WCAS frontier scan
verified the point law at all 1,021 nonperiodic a ≤ 1024 at X = 100,000
starts, both signs; the criteria-empirics lane (docs/
CRITERIA-EMPIRICS-20261231.md §3, Unit C) verified all three laws at
X = 1,000,000: point law at every nonperiodic a ≤ 4096 in both systems,
cycle law on the positive cycle {1,2,4} (mass 1,000,000, defect sum
999,997) and the three negative cycles (differences −2, −5, −18 against
masses 327,679 / 323,351 / 348,970), and J_count(4096) = 995,904 =
X − N, with Ĵ(N) tabulated at N = 256..4096.

This lane's independent re-verification (fresh scale, fresh driver,
exact integer arithmetic, stdlib only; driver sha256 d44ac8f6…,
receipt results/f3-unitdiagonaldefect-20261231/f3-receipt-prod3.json,
run detached on prod3, pid 2392504; a local reference run of the same
driver produced byte-identical verdicts): X = 262,144 starts, both
signs.

- Point law: Δ_count(a) = −1 at **every** nonperiodic a ≤ X — all
  262,141 such a in the positive system and all 262,119 in the negative
  system, zero failures. (A stronger range than the prior lanes, which
  bounded a ≤ 4096.)
- Cycle law: positive {1,2,4}: mass 262,144, defect sum 262,141 =
  mass − 3. Negative {1,2}: mass 86,569, sum 86,567 = mass − 2;
  {5,7,10,14,20}: mass 84,441, sum 84,436 = mass − 5; the 18-member
  17-cycle: mass 91,134, sum 91,116 = mass − 18. All exact.
- Partial-sum law: J_count(N) = X − N at N = 512, 1024, 2048, 4096,
  8192 in both systems (261,632 / 261,120 / 260,096 / 258,048 / 253,952),
  all exact.
- Mass conservation holds in both systems (component masses sum to
  262,144); vertex counts 568,838 (positive) and 569,019 (negative).

All three laws hold at the fresh scale, in agreement with the prior
lanes' receipts at their scales. This is finite evidence for the
type's laws as finite identities — the identities themselves are exact
at every scale tested, and the point and cycle laws are, as recorded in
the empirics lane, provable by the predecessor-partition argument of
§4; the verification here is the independent check the frontier item
asked for, not a new proof of the density-layer criterion.

## 6. Where the type would be used

Surfaces in the Collatz tree that currently write the flow defect as a
bare number (grep over the tree, Dec 31, 2026):

1. docs/REVIEW-CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md §(D) and its
   source document docs/CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md —
   Δ(a) and J(N) as bare density quantities; the cycle gate
   lim J(N) = d_1 is stated there. Adoption would annotate the
   nonperiodic vanishing Δ(a) = 0 as the shadow of
   UnitDiagonalDefect(a) and the finite Ĵ bookkeeping with the −|C|
   and −N diagonal corrections named as this type.
2. docs/CRITERIA-EMPIRICS-20261231.md §3 and
   results/criteria-empirics-20261231/receipt-flux.json — Δ_count
   written as the bare integer −1; the receipt fields are the natural
   first carriers of the typed record (the +1 diagonal start is already
   named in the doc's prose; the type gives it a name in the data).
3. docs/DENSITY-ROUTE-BRANCH-20261231.md §§15(D), 17, 22 (H-4) — the
   branch's own bookkeeping of the flux criterion and of this frontier;
   the §15 gate pair (band-max → 0 and J(N) → d_1) is where the type
   would be cited if adopted.
4. The W7 / cycle-exclusion bookkeeping that stands next to this gate:
   docs/LTS-W7-WCAS-ATTACK-20261231.md and
   docs/JOINT-WORD-GATE-20261231.md track the cycle-exclusion side
   (H2 integrality, the joint word gate) whose flux-criterion companion
   is the Δ/J bookkeeping above; any Lean formalization of the flux
   gate (the W7 line's remaining companion) would need the finite
   defect as a record with its witness, not as an integer — this type
   is the proposed shape of that record.
5. The WCAS crosslab scan note (the F-3 source) and the WCAS signature
   atlas: the typed-unit observation is recorded there as a frontier;
   adoption would move it to an atlas entry with this document as its
   record.
6. Cross-lab: the DUO Projection lab's rank-defect typing does not
   contain this type (scan finding). Whether Projection adopts an
   analogous diagonal-unit state for its fibre bookkeeping is that
   lab's decision; this proposal asserts nothing there.

Name-collision warning: the Lean module
lean-modular/CollatzModular/DualBound.lean uses "the defect identity"
for nk · D = n0 · P + S, the dual-bound remainder identity. That is a
different object — an affine remainder, not a predecessor-partition
defect — and this proposal does not rename or retype it. The two uses
of "defect" should be kept distinct in future writing; UnitDiagonal-
Defect refers only to the flow defect of §§1–4.

## 7. What adoption would require (not done here)

Adoption is a programme decision above this lane. On the record above
it would consist of: (i) a DUO-math taxonomy entry for
UnitDiagonalDefect with the signature of §2; (ii) the layer-tagged
writing convention of §2 applied at the surfaces of §6; (iii) if the
flux gate is formalized in Lean, a record type carrying ⟨a, diag(a)⟩
with the three laws as its finite lemmas (the point law by the
predecessor-partition argument, the cycle and partial-sum laws by
summation). Until that decision is taken, the correct citation of this
document is: the type is **proposed** (frontier F-3), its finite laws
are verified at X = 100,000, X = 262,144, and X = 1,000,000, and its
infinite forms are the reviewed conditional statements of the parallel
critical-path review — nothing more.
