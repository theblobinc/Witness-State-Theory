# U16 — Proper-support hypotheses, discharged gap by gap

Lane: 20-lane allocation lane U16 ("Universal proper-support
hypotheses"), recorded PARTIAL in
`docs/COORD-20LANE-INTAKE-20261231.md`: the hypotheses of the peer
proper-support theorem were precise after extraction, but discharging
them was unstaffed. Work_id:
`hodge-u16-proper-support-hypotheses-20261231`. Date: Dec 31, 2026.

Scope discipline: this lane works the four gaps GAP-PS-1..4 named in
`docs/PROPER-SUPPORT-THEOREM-VERIFICATION-20261231.md` (sha256
`c1efbc4a…`), against the peer theorem in
`docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md` (sha256
`94f9e904…`). **The universal proper-support theorem is NOT claimed
by this lane.** Certificate *production* for a host is lane U15's
assignment; this lane does hypothesis bookkeeping, exact precheck
computation, and the formal-port specification. Evidence classes:
VERIFIED-C = our own exact computation with receipts; CLASSICAL
THEOREM = literature-anchored, named; PEER CLAIM = paper-level,
recorded as not recomputed by the citing lane.

Inputs read in full or at cited lines: the intake record; the peer
theorem; its verification record; `docs/U13-WEAK-LEFSCHETZ-SCOPE-
20261231.md` (sha `3ffac0f4…`); `docs/U14-COUNTERMODELS-20261231.md`
(sha `45d586f7…`); `docs/CHATGPT-F114-DIAGONAL-SCOPE-OBSTRUCTION-
20261231.md`; `docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md`
(sha `4327a3f3…`, opening comparison line and §§1–4);
`docs/L19-EVERY-ACCURACY-20261231.md` (sha `58d29cc6…`, gap mapping
at its lines 42–49).

## 1. This lane's own computation: the precheck table

The peer theorem's falsification precheck: a diagonal certificate
N[Δ_X] = [A] + [B] at threshold r (B supported on Z × X, dim Z ≤ r)
forces H^{p,0}(X) = 0 for every p > r (on A the action vanishes by
the Gysin bidegree shift; on B by pullback through a source of
dimension ≤ r). For a smooth hypersurface, H^{p,0} = 0 for 0 < p < dim
is classical (Lefschetz hyperplane theorem), so the precheck turns
entirely on the top form h^{dim,0}. For a smooth Fermat hypersurface
of degree d in P^{n+1}, Griffiths residues identify h^{n,0} with the
degree-(d−n−2) part of the Jacobian ring; the Fermat Jacobian ideal
is (x_i^{d−1}), so h^{n,0} counts monomials x^a with |a| = d−n−2 and
0 ≤ a_i ≤ d−2.

This lane recomputed that count for every Fermat hypersurface host
named in the stack, with an independently written stdlib driver
(share: `u16-psbook-20261231/u16_precheck.py`, sha256 `4a15aac7…`),
each count by two methods (bounded-composition DP and
inclusion–exclusion closed form), run on prod3 and on vm1 with
byte-identical output (receipt
`u16-psbook-20261231/out-{prod3,vm1}.json`, sha256 `f518cfcc…`):

| Host | h^{dim,0} | Precheck consequence |
|---|---|---|
| Fermat sextic fourfold (P⁵) | 1 | excluded at every r ≤ 3 |
| Fermat degree-114 fourfold (P⁵) | 140,364,532 | excluded at every r ≤ 3 |
| Fermat degree-114 eightfold (P⁹) | 5,970,054,457,290 | excluded at every r < 8 |
| Fermat degree-114 threefold (P⁴) | 6,438,740 | not excluded at r = 3 (dim 3 ≤ r); excluded at r ≤ 2 |

All methods agree on both nodes. These agree with the values already
on record by independent routes: the eightfold and threefold counts
with U13's Part 1 (binomial + DP), the fourfold count with U14's
Part B (character-criterion DP) and with the obstruction document's
adjunction computation h⁰(P⁵, O(108)) = C(113,5). The table is a
consolidation under this lane's own receipt, not a first computation.

## 2. GAP-PS-1 (host scope) — NARROWED

The gap as recorded: the theorem covers all interior degrees only
for hosts admitting the decomposition with r ≤ 3; the universal
proposition ranges over all smooth projective X; the theorem
expressly does not assert the certificate for the Fermat-114 carrier
or the transferred half-defect host.

What is discharged here: the *delimitation* is now exact and
completely determined for every concrete host in the stack. The
precheck is a proved necessary condition (it is the peer theorem's
own falsification precheck, and for the degree-114 fourfold the
obstruction document proves the stronger statement that **no**
full-diagonal certificate of this form exists at r ≤ 3 — both the A
and B actions vanish on H^{4,0} while the diagonal acts as the
identity — which is non-existence, not absence of evidence).
Per-host determinations:

- **Fermat-114 eightfold** (obligation (a)'s join host): EXCLUDED at
  every r < 8, by the computed h^{8,0} ≠ 0 (§1; U13 VERIFIED-C).
- **Fermat degree-114 fourfold in P⁵** (ambient side of the
  Fermat-114 carrier): EXCLUDED at every r ≤ 3 (h^{4,0} =
  140,364,532, §1; U14 Part B), with non-existence of an r ≤ 3
  full-diagonal certificate proved (obstruction document). The
  carrier itself is a diagonal quotient of this fourfold; its
  invariant (4,0)-class is nonzero by the campaign's character
  computations already on record (U14, citing them; not re-derived
  here), so the carrier is excluded on the same ground.
- **Fermat sextic fourfold** (the lab's benchmark host; not an
  R3-chain host): EXCLUDED at every r ≤ 3 (h^{4,0} = 1, §1; U14
  Part B). Rational Hodge is established for this host by other
  routes; the r ≤ 3 diagonal route is provably not one of them.
- **Fermat degree-114 threefold endpoints** (join blocks, not
  proper-support hosts in the chain): h^{3,0} ≠ 0, but at r = 3 the
  precheck does not bite (p must exceed r); recorded for
  completeness of the precheck data (U13 H-c).
- **Resolved quotient threefolds Ũ_a, Ũ_b**: precheck-CLEAN at every
  r — h^{3,0}(Ũ_v) = 0 exactly for both v (U13 Part 2, two
  independent congruence code paths, cross-node byte-identical), and
  h^{1,0} = h^{2,0} = 0 classically. This is the only host class in
  the stack that passes the precheck.
- **Transferred half-defect host** Y ⊆ E^{4t+1} (dim 2t) and the
  **shared-node fourfold** Y ⊆ sg(E, 9): not fixed hosts but
  arbitrary members of families delivered by the chain's transfers;
  they carry no fixed Hodge numbers, so the precheck cannot be run
  on them as stated. Status: UNDETERMINED BY TYPE. The peer theorem
  expressly does not assert a certificate for the half-defect host.
- **Universal H1 host**: the quantification itself, not a host.

Exact remaining content of GAP-PS-1: the universal proposition
still ranges over the excluded hosts, and for those hosts
obligation (b) needs a construction of a different shape. For the
degree-114 fourfold the obstruction document names the candidate
shape — an identity N·E = A + B for an algebraic projector E acting
as the identity on the selected rational Hodge subspace and killing
H^{4,0}, with the rational cyclic character projector as the
candidate E on the orbit — and records that the required support
factorization, the Betti identification, and an explicit seed
remain unproved. Nothing in GAP-PS-1 is any longer a question of
fact about a named host; what remains is the universal quantifier
itself. **Verdict: NARROWED** (criterion exact, determinations
complete; the gap qua universal scope is unchanged and cannot be
narrowed by scoping — only a new construction on excluded hosts
would move it).

## 3. GAP-PS-2 (degree scope at r ≥ 4) — NARROWED

The gap as recorded: on a host whose best decomposition has r ≥ 4,
interior degrees 2 ≤ j ≤ r−2 are covered only under hypothesis
(H2-source), the rational Hodge conjecture in codimension j on the
auxiliary sources S_W.

Discharged part: the hyperplane-multiple part of (H2-source) is
discharged classically, and the reduction is on record with its
evidence class marked. By the rational Lefschetz decomposition
(L-2: hard Lefschetz injectivity, primitive decomposition, Hodge
index — CLASSICAL THEOREMS), the hyperplane class being algebraic,
and induction on codimension, (H2-source) in codimension j on any
smooth projective source follows from Lefschetz (1,1) (L-3), from
(H2-source) in codimension j−1, and from the algebraicity of the
primitive (j,j) classes alone (L-4 discharges the dual codimension
s−1 the same way). U13 §4 records this reduction; U14 independently
recomputed the underlying coverage predicate on prod3 and vm1
(byte-identical output files, sha256 `e768a40e…`; driver sha256
`302dae81…`, preserved on the share at `u14-countermodels-20261231/`): the undecided set at threshold r is
exactly {(s, j) : 4 ≤ s ≤ r, 2 ≤ j ≤ s−2}, of cardinality
(r−3)(r−2)/2 — empty at r ≤ 3, exactly {(4, 2)} at r = 4 — and no
Fermat host in its grid (m = 2…12, d = 1…8, plus specials) realizes
(4, 2) as an obstruction.

Exact remaining content: (H2-source) is equivalent, after the
classical reduction, to the algebraicity of primitive (j,j) classes
in codimensions 2..j on the B-sources, and its first case is
(s, j) = (4, 2) if and only if primitive (2,2) classes on a smooth
projective fourfold are algebraic. That is a codimension-2 case of
the Hodge conjecture itself: a countermodel to the naive r = 4
extension would be a codimension-2 Hodge counterexample, which no
finite Hodge-data search can produce (U14 §4 trichotomy). This
residue is not dischargeable by exact computation or by citation —
discharging it would prove that case of the conjecture. One
bookkeeping consequence worth stating: at r ≤ 3 nothing of GAP-PS-2
survives (the undecided set is empty), so GAP-PS-2 binds only a
hypothetical r ≥ 4 route; since no chain host currently carries a
decomposition at any r (GAP-PS-3), GAP-PS-2 is presently latent — it
prices the r ≥ 4 route, it does not block the r ≤ 3 route.
**Verdict: NARROWED in content, not in range** (U13's verdict,
confirmed and carried into the hypothesis bookkeeping here).

## 4. GAP-PS-3 (no host certificate) — OPEN, bookkeeping complete

The gap as recorded: even inside the qualifying class, the theorem
is an implication whose antecedent is a geometric certificate, and
no specific host in the R3 chain has been supplied with one. The
dischargeable part of this gap is the inventory itself — which hosts
have been checked against the precheck, with what result, and what
their certificate status is. That inventory is now complete:

| Host | Precheck (§1, §2) | Diagonal certificate |
|---|---|---|
| Universal H1 host | n/a (quantified) | none possible in general — supplying one uniformly is the universal statement |
| Fermat-114 eightfold | EXCLUDED, every r < 8 | none; none can exist at r ≤ 7 |
| Fermat deg-114 fourfold (P⁵) | EXCLUDED, r ≤ 3 | none; non-existence at r ≤ 3 PROVED (obstruction doc); projector-form variant N·E = A+B named, unsupplied |
| Fermat sextic fourfold (benchmark) | EXCLUDED, r ≤ 3 | none of this form |
| Quotient threefolds Ũ_a, Ũ_b | CLEAN at every r | **NONE — the sole remaining blocker for this host class** |
| Half-defect host; shared-node fourfold | undetermined by type | none; theorem expressly does not assert (half-defect) |

Certificate count for R3-chain hosts: **zero**. The quotient
threefolds are the unique host class where GAP-PS-3 is the only
blocker: the precheck passes, the dimension-only discharge at r ≤ 3
covers every interior degree (verification record §3, recomputed
skeleton; U14 Part A), and the single missing datum is the
certificate itself — equivalently, by Bloch–Srinivas (Amer. J. Math.
105 (1983) 1235–1253, cited in the peer theorem), a proof that
CH_0(Ũ_v) is supported on a closed subset of dimension ≤ 3 (for a
threefold: any proper closed subset), or the peer theorem's
generic-fibre criterion (N times the generic point in the image of
CH_0 of a ≤ 3-dimensional source over the function field, up to
finite extension and norm).

Coordination with U15: producing or verifying such a certificate
for a named host is lane U15's assignment (intake §U15), and this
lane has not duplicated it. As of this run, no U15 production
record has landed in the tree (no U15-named file anywhere under
`labs/wst-hodge-lab/`; STATE.md contains no U15 pointer — grep
count 0), so there is no production receipt to fold into this
bookkeeping yet; when U15 lands one, this table's Ũ_v row is the
entry it changes. What U15 must deliver for a discharge is exact:
explicit N, A, B with algebraic verification of the support
containments and of the cycle-class equality in H^{2d}(X×X, ℚ) (or
the stronger Chow identity), or a CH_0-support bound proof for a
named host — arithmetic rank probes alone cannot establish one (the
peer theorem's own falsification discipline). **Verdict: OPEN** —
unchanged as a mathematical gap; its bookkeeping content is
discharged, and the blocker is localized to one host class and one
named production lane.

## 5. GAP-PS-4 (formal port) — DISCHARGED as a specification

The gap as recorded: the theorem is classical; the desk's H1 is a
formal statement in the shell formalism; the bridge is the
comparison package the Dec-30 equivalence record lists as assumed
and unformalized, so the formalized implication (obligation (c))
cannot be assembled from the theorem document alone. This lane's
deliverable for GAP-PS-4 is the specification of exactly what the
formalization — lane L20, which staffs last and consumes this
section — must carry. The port itself is not attempted here, and
GAP-PS-4 remains open as a formalization task; what is discharged
is its previously unspecified content.

**Specification for L20: the formal proper-support implication must
carry exactly the following five packages, each either proved
in-shell or carried as an explicit hypothesis. Any hypothesis not
on this list is a spec deviation to flag; any list item silently
dropped is a soundness gap.**

- **P1 — The theorem's classical machinery, as formal statements.**
  The correspondence action W_*(α) = p_{2*}(p_1^*α ∪ [W]); the
  projection formula; Poincaré duality over ℚ; compatibility of
  cycle classes with products and proper pushforward; the
  strict-transform lift of a component over the dense open where a
  resolution is an isomorphism, with pushforward multiplicity one;
  existence of smooth projective resolutions of the projection
  images. Plus the certificate source: the Bloch–Srinivas
  decomposition (Bloch–Srinivas, Amer. J. Math. 105 (1983)
  1235–1253) or the peer theorem's generic-fibre criterion, in the
  form the port actually uses.
- **P2 — The equivalence record's assumed comparisons** (its
  opening line, verbatim content): shell smooth singular chains
  compute ordinary rational homology; periods are de Rham pairings;
  SmoothProj and HolLiftInto implement the corresponding smooth
  projective manifolds and holomorphic charts. The equivalence
  record states these are assumed, not formalized; the port must
  either formalize them or inherit them as named hypotheses of the
  implication — it may not use them silently.
- **P3 — L-1's three named shell identifications** (from the
  homological-propagation record, via U13 L-1): hyperplane sections
  of X are among the shell's SmoothProj data of the dimension
  parameter the propagation argument uses; the shell's boundary
  relation coincides with classical homology of rational cycles;
  the shell's period agrees with classical integration.
- **P4 — The Lefschetz inventory, rational form, exactly L-1..L-4**
  (U13 §§1, 4–5): L-1 weak Lefschetz in homology form over ℚ; L-2
  hard Lefschetz injectivity, the rational primitive decomposition,
  and the Hodge index theorem; L-3 Lefschetz (1,1); L-4 hard
  Lefschetz in the dual codimension. All four are classical
  theorems about every smooth projective host — the formal content
  owed is identifications and formal statements, not new
  mathematics. **Verified negatives, binding on the port:** the
  Lefschetz standard conjecture (algebraicity of Λ) is consumed
  nowhere in the stack and must not be introduced (U13's survey;
  the merged narrative records the opposite discipline); no
  integral refinement is consumed beyond L-6, the integral
  Lefschetz hyperplane theorem as listed in
  `docs/CLASSICAL_PREMISE_MAP.md`, whose own note records that the
  framework is "not currently formalized as the actual Lean
  Betti/Chow theory" — if L20 needs L-6 it carries it as a named
  premise, not as established formal content. L-5 (hard Lefschetz
  on a surface, inside the join-pairing generation argument)
  belongs to obligation (a)'s stack, not to this port. L-7 records
  that the R3 chain's own H1 data carries hard Lefschetz as
  supplied test data: for each such site L20 must record whether
  the shell discharges it or the implication carries it as a
  hypothesis.
- **P5 — Scope and input discipline.** The formal implication is
  proved only for hosts carrying a certificate: the certificate is
  *data* to the implication (N, A, B, the proper closed D, the
  first-factor support Z with dim Z ≤ r, and for each B-component
  either the dimension-only discharge or an (H2-source) input), not
  an assertion the port may make. The finite content that can be
  ported as a proved finite lemma is identified: the (s, j)
  coverage predicate (undecided set empty at r ≤ 3; closed form
  (r−3)(r−2)/2 in general), already machine-verified twice
  (verification record §3 skeleton, prod3 + vm1; U14 Part A,
  independent implementation, prod3 + vm1). The η-period hypothesis
  of H1 (η(c) > 0) and the equivalence's classical hypotheses travel
  with the implication unchanged.

Acceptance shape: a Lean implication whose hypothesis list is
exactly P1–P4 (proved in-shell or explicitly hypothesized, item by
item), taking the certificate as P5 data, with the standard axiom
audit and sorryAx absent. **Verdict: DISCHARGED as a
specification** — GAP-PS-4's unspecified content is now an exact
list; the formal port itself is L20's work and remains open.

## 6. Bottom line

| Gap | Verdict | Exact remaining content |
|---|---|---|
| GAP-PS-1 host scope | NARROWED | Criterion exact; every named host determined (§§1–2). The universal quantifier still ranges over excluded hosts; only a new construction there (e.g. the named projector form for X_114) moves it. |
| GAP-PS-2 degree scope r ≥ 4 | NARROWED | Residue is exactly the primitive (j,j) classes; first case (4,2) ⟺ primitive (2,2) algebraicity on a fourfold — a Hodge-conjecture case, not computable or citable away. Latent while no host has any decomposition. |
| GAP-PS-3 host certificates | OPEN | Bookkeeping complete (§4): zero certificates for chain hosts; the quotient threefolds Ũ_a, Ũ_b are the sole-blocker class; production is U15's lane, nothing landed from it yet. |
| GAP-PS-4 formal port | DISCHARGED as a specification | §5 is L20's exact carry-list (P1–P5). The port itself is unattempted and remains L20's. |

The universal proper-support theorem — obligation (b) as leaf 92
needs it — remains **OPEN**, for exactly the reasons in the rows
above and no others: this lane found no additional gap, and none
of the four gaps is any longer unspecified. L19's mapping is
consistent with this table throughout (its GAP-L19-1 = GAP-PS-3,
GAP-L19-2 = GAP-PS-1, GAP-L19-4 = GAP-PS-4). Nothing in this record
is a Lean claim, and no part of it promotes the peer theorem beyond
its recorded evidence class: its finite skeleton is CONFIRMED by
independent recomputation (verification record §3; U14), and its
classical proof remains a PEER CLAIM resting on the named published
inputs.

Receipts and staging: driver and cross-node outputs on the
recurrence share at `u16-psbook-20261231/` (driver sha256
`4a15aac7…`; outputs sha256 `f518cfcc…`, byte-identical prod3/vm1);
local staging copy of this record and the driver in the Hodge goal
workspace `hidden_files/`.
