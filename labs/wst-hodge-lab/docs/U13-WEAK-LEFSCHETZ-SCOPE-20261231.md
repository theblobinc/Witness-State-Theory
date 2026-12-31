# Lane U13: the exact scope of the Lefschetz-type inputs to the leaf-92 stack

Date: Dec 31, 2026. Work id: `hodge-u13-weak-lefschetz-20261231`.
Lane: Muse main-chat dispatch, 20-lane allocation lane U13 (weak
Lefschetz scope), identified as UNSTAFFED in
`docs/COORD-20LANE-INTAKE-20261231.md` ("No lane delimits the scope in
which the Lefschetz-type inputs to the join/support arguments hold").

Evidence classes used throughout: **VERIFIED-C** = our own exact
computation, cross-node where stated; **CLASSICAL THEOREM** =
literature-anchored statement, named; **PEER CLAIM** = paper-level
argument recorded by an earlier verification lane as not recomputed;
**SHELL HYPOTHESIS** = true classically, but functioning as an
assumption inside the shell/formal layer because the comparison to
classical geometry is unformalized (the GAP-PS-4 package).

Sources read in full or at the cited lines: the intake record above;
`docs/PROPER-SUPPORT-THEOREM-VERIFICATION-20261231.md`;
`docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md` (the peer
proper-support theorem, sha `94f9e904…`);
`docs/R3-LEAF92-HOMOLOGICAL-PROPAGATION-20261230.md` (Proposal B);
`docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md` (§§3–4);
`docs/R3-LEAF92-GEOMETRIC-OBLIGATION-20261230.md`;
`docs/MILLENNIUM_HODGE_MIDDLE_DEGREE_REDUCTION.md` (§§2–3);
`docs/FERMAT114-EXPLICIT-JOIN-PAIRING-20261231.md`;
`docs/FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md`;
`docs/R3-HALF-DEFECT-BOUND-20261230.md`;
`docs/R3H2-R1H3-SHARED-NODE-20261231.md`;
`docs/CLASSICAL_PREMISE_MAP.md`; and grep surveys of `docs/` and
`lean/` for every occurrence of "Lefschetz".

## 1. The inventory: every Lefschetz-type input the stack consumes

- **L-1 — Weak Lefschetz, homology form over ℚ.** For a smooth
  projective X of complex dimension d and a smooth hyperplane section
  Y, inclusion induces an isomorphism on rational homology below
  degree d−1 and a surjection in degree d−1. Consumed by Proposal B of
  the homological-propagation record, where it eliminates the whole
  range 2k ≤ s of leaf 92 (the leaf's hypothesis package has no
  instances there). **CLASSICAL THEOREM** (Lefschetz hyperplane
  theorem). In the shell it is a **SHELL HYPOTHESIS**: the propagation
  record itself names the three identifications it rests on —
  hyperplane sections of X are among the shell's SmoothProj data of
  dimension parameter s; the shell's boundary relation coincides with
  classical homology of rational cycles; the shell's period agrees
  with classical integration. None is proved in the shell.
- **L-2 — Hard Lefschetz injectivity, the Lefschetz primitive
  decomposition, and the Hodge index theorem.** Consumed by §4 of the
  proper-support equivalence record (and restated in the
  geometric-obligation record): 2k < d is vacuous by hard Lefschetz
  injectivity applied to L[η] = 0; for 2k ≥ d only rational primitive
  (d−k, d−k) classes can enter; the endpoint k = d−1 is vacuous
  because its primitive source is a (1,1) class whose pairings with
  every divisor class vanish, and the Hodge index theorem then forces
  η = 0. **CLASSICAL THEOREMS** for every smooth projective X with a
  rational ample class; in the shell, part of the same comparison
  package as L-1 (**SHELL HYPOTHESIS** there).
- **L-3 — Lefschetz (1,1).** Consumed at four sites: §3 of the
  equivalence record (in the fourfold degree-4 case the lifted class
  has codimension ≤ 1 on sources of dimension ≤ 3, hence is algebraic
  by (1,1) or the fundamental class); step (4) of the proper-support
  theorem; §2 of the middle-degree reduction (the final lift at
  support dimension s = k+1 has codimension at most 1); and as the
  named route for a pulled source support class in the draft
  `lean/drafts/Fermat114GeometricRealization.lean` (line 130) and the
  comment at `lean/HodgeConeGeometry.lean` line 48. **CLASSICAL
  THEOREM**, unconditional on every smooth projective variety.
- **L-4 — Hard Lefschetz in the dual codimension.** Step (4) of the
  proper-support theorem: rational Hodge in codimension s−1 on an
  s-fold follows from codimension 1 by hard Lefschetz, so (H2-source)
  is free of conjectural input in codimensions 0, 1, s−1, s on every
  smooth projective source. **CLASSICAL THEOREM**.
- **L-5 — Hard Lefschetz on a surface, inside the join-pairing
  generation argument.** The peer join document generates H³ of a
  uniruled threefold from H¹ of surfaces and curves, using hard
  Lefschetz on the surface to identify H³(S) with H¹(S)(−1).
  The Lefschetz step is a **CLASSICAL THEOREM**; the surrounding
  generation argument is a **PEER CLAIM** (paper level, per
  `docs/FERMAT114-JOIN-PAIRING-VERIFICATION-20261231.md`).
- **L-6 — The integral Lefschetz hyperplane theorem**, listed in
  `docs/CLASSICAL_PREMISE_MAP.md` among the classical premises for
  "pairing, torsion-freeness, algebraic classes", with the map's own
  note that this framework is "not currently formalized as the actual
  Lean Betti/Chow theory". **CLASSICAL THEOREM** classically;
  **SHELL HYPOTHESIS** in the formal layer.
- **L-7 — Hard Lefschetz as named data inside the R3 chain itself.**
  The upstream draft `wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.H1.R1`
  decomposes its H1 into "Segre smoothness, two-Tate directions, and
  Hard Lefschetz tests", its H3 component being a "Complementary-degree
  Hard Lefschetz + Poincaré duality test bound". In the shell, hard
  Lefschetz is therefore carried as a hypothesis/test the H1 data must
  supply, not as a theorem the shell proves. **SHELL HYPOTHESIS**.

Two verified negatives delimit the inventory from the other side.
First, **the stack nowhere consumes the Lefschetz standard conjecture**
(the algebraicity of the inverse Lefschetz operator Λ): the merged
narrative at `lean/merged/OMA.tex` records the opposite discipline
("not an assumed algebraic inverse of Lefschetz"), and no site found
by the survey needs Λ to be algebraic — every use is of the forward
operator L, of injectivity/surjectivity ranges, or of the rational
primitive decomposition, all of which are theorems. Second, the
formal obligation stack proper consumes no Lefschetz input at all:
grep for "lefschetz" over `docs/proof-obligations.md` and
`docs/OBLIGATION-DRAFTS-QUALIFICATION-20261231.md` (the Chow–Betti
CB1–CB7 and residue L1–L8 records) returns no occurrences. The
Lefschetz consumption of the leaf-92 stack is exactly L-1 through L-7.

## 2. The combined pruning reach (finite bookkeeping, VERIFIED-C)

Applying the three pruning rules exactly as the records state them —
Proposal B (eliminated if 2k ≤ s, s = d−1), equivalence §4 (vacuous if
2k < d; endpoint k = d−1 vacuous for d ≥ 3) — to every slot
1 ≤ k ≤ d−1 for d = 2..8 gives: d = 2 fully classical (k = 1 is the
middle (1,1) slot, closed by L-3 itself); d = 3 fully pruned; and for
d ≥ 4 the surviving slots are exactly ⌈d/2⌉ ≤ k ≤ d−2. At d = 4 the
unique survivor is k = 2 — the records' "first genuinely open slot is
the middle degree (d, k) = (4, 2)". This refines the propagation
record's live range (s/2 < k ≤ s, from Proposal B alone) at the top
end: the endpoint k = s is separately pruned by L-2/L-3, so the
combined live range is s/2 < k ≤ s−1 for d ≥ 4. The computation is
bookkeeping over the records' own rules, run identically on prod3 and
vm1 (Part 3 of the receipt below); it is not new mathematics.

## 3. Host-by-host scope

**H-a — The universal H1 host: an arbitrary smooth projective X.**
Every Lefschetz input L-1 through L-4 is a theorem about all smooth
projective varieties, so at the classical level no host in the
universal quantification needs any Lefschetz property as a hypothesis:
weak Lefschetz, hard Lefschetz, and (1,1) hold for the universal host
unconditionally, for every ample class. The hypotheses exist only in
the shell layer (L-1's three identifications; L-7). Any future
argument that lists "weak Lefschetz" as an assumption on a smooth
projective host is mis-scoped: the assumption is the comparison, not
the theorem.

**H-b — The Fermat-114 eightfold (obligation (a)'s host).** X is the
smooth Fermat hypersurface of degree 114 in P⁹ (the join document's
X = X_m^{r+s+2} with two five-coordinate blocks). All of L-1 through
L-4 hold, and weak Lefschetz is maximally explicit for a hypersurface:
H^i(X, ℚ) ≅ H^i(P⁹, ℚ) for every i ≠ 8 (**CLASSICAL THEOREM** —
Lefschetz hyperplane theorem plus Poincaré duality), so every
non-middle class is a power of the hyperplane class and algebraic;
the entire content of the host sits in the middle (4,4) part, where
no Lefschetz theorem gives information. No Lefschetz hypothesis is
needed anywhere on this host. Separately, and decisively for §4
below: h^{8,0}(X) = 5,970,054,457,290 ≠ 0 (**VERIFIED-C**, Part 1:
monomials of degree 104 in 10 variables, counted by binomial and by
an independent DP, agreeing).

**H-c — The Fermat threefold endpoints A and B (join blocks).** Smooth
Fermat threefolds of degree 114 in P⁴. L-1 through L-4 hold
unconditionally. h^{3,0} = 6,438,740 ≠ 0 (**VERIFIED-C**, Part 1).
They are join blocks, not proper-support hosts in the chain; the
number is recorded so the precheck data for every Fermat host in the
stack is on one page.

**H-d — The quotient threefolds Q_a and Q_b.** Q_v = X³_114 / K_v for
v = a = (39,57,63,80,103) and v = b = (1,25,43,57,102), finite
quotients of the Fermat threefold by subgroups of the diagonal group
(`docs/FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md`). Q_v is singular. The
stack consumes **no** Lefschetz input on Q_v: its argument there is
the toric Fine-interior certificate (lane F07's premise, not U13's).
For the record, should a future argument need Lefschetz theory on
Q_v: rational weak Lefschetz descends to finite quotients
(H^*(Q_v, ℚ) = H^*(X, ℚ)^{K_v} and hyperplane restriction is
equivariant for an invariant polarization), and hard Lefschetz holds
on the invariant part for such a polarization — both **CLASSICAL
THEOREMS**; neither is currently consumed. The precheck datum for any
smooth resolution Ũ_v of Q_v is computed in Part 2 below:
h^{3,0}(Ũ_v) = 0 **exactly, for both v** (the invariant part of
H^{3,0}(X³_114) under K_v is zero), while h^{1,0}(Ũ_v) =
h^{2,0}(Ũ_v) = 0 by the hypersurface vanishing H^{p,0}(X³_114) = 0
for 0 < p < 3 plus invariance (**CLASSICAL THEOREM**; the equality
h^{3,0}(Ũ_v) = h^0(Q_v, ω_{Q_v}) = invariant part is the standard
rational-singularities identification for finite quotients). A
resolved quotient threefold is therefore precheck-clean at every r:
the H^{p,0} obstruction that excludes the eightfold is absent here.

**H-e — The transferred and shared-node hosts.** The half-defect host
is an arbitrary smooth projective Y ⊆ E^{4t+1} of dimension 2t
delivered by H3's transfer; the shared-node datum (R3.H2.R1.H3 at
t ≥ 2) is a smooth projective 4-fold Y ⊆ sg(E, 9) with its rational
(2,2)-Hodge lattice and support filtration. For every such Y, L-1
through L-4 hold unconditionally — smoothness and projectivity are
all they ask. Weak Lefschetz's scope boundary is exactly the point
here: it determines cohomology only below the middle degree, and the
missing datum is the primitive (2,2) support filtration in the
middle degree, which no Lefschetz theorem reaches — the shared-node
record's own sentence: "divisor-slot Lefschetz (1,1) does not reach
(2,2) classes; a (2,2) class is not in general supported on a surface
inside Y". These hosts do not *need* weak Lefschetz as a hypothesis;
they need something weak Lefschetz provably does not supply. (For the
abelian hosts E⁴ → E⁹ of the T2 probe, the filtration was determined
by the lab's exact computation, not by any Lefschetz citation —
`docs/R3H2-R1H3-SHARED-NODE-20261231.md` and the T2 record.)

**H-f — The proper-support sources S_W.** In the peer theorem, each
B-component pulls the class back to a smooth projective source S_W of
dimension s ≤ r, and (H2-source) asks for rational Hodge in
codimension j on S_W. Lefschetz discharges (H2-source) with no
conjectural input for j ∈ {0, 1, s−1, s} on **every** such source
(L-3, L-4) — there is no host restriction at all in those
codimensions. The residual content is analysed in §4 (GAP-PS-2).

## 4. Verdicts on the four proper-support gaps

**GAP-PS-1 (host scope) — NOT narrowed by weak Lefschetz.** The gap
is bounded by the Bloch–Srinivas mechanism: a diagonal decomposition
with first-factor bound r forces CH_0 support in dimension ≤ r and
hence H^{p,0}(X) = 0 for p > r. Hyperplane restriction — weak
Lefschetz's entire content — neither produces diagonal
decompositions nor bounds CH_0 support, and no correct scoping of it
changes which hosts are excluded. The exclusion of the chain's
principal host is now a computed fact, not a citation: the Fermat-114
eightfold has h^{8,0} = 5,970,054,457,290 ≠ 0 (Part 1), so it is
excluded from the r ≤ 3 route (and from any r < 8) regardless of any
Lefschetz consideration. One boundary refinement does come out of
this lane's computation, though not from Lefschetz: the resolved
quotient threefolds Ũ_a, Ũ_b are precheck-clean (H-d, Part 2), so if
lane U15 ever proposes a quotient-threefold host, GAP-PS-1's precheck
is not what blocks it — GAP-PS-3 is.

**GAP-PS-2 (degree scope at r ≥ 4) — narrowed in content, not in
range.** Correct Lefschetz scoping sharpens what (H2-source)
actually assumes. The Lefschetz decomposition of a rational Hodge
class over ℚ is a theorem (L-2), the hyperplane class is algebraic,
and the decomposition is one of Hodge structures; induction on
codimension therefore gives, for every smooth projective source:
(H2-source) in codimension j follows from (1,1), from (H2-source) in
codimension j−1, and from the algebraicity of the *primitive*
(j,j) classes alone. Iterating, the entire conjectural residue of
(H2-source) is the primitive Hodge classes in codimensions 2..j.
No (s, j) pair leaves the conditional range — weak Lefschetz does
not discharge a single primitive class — but the hypothesis is now
stated in its minimal form, and its first case is the sharpest
possible: (s, j) = (4, 2) if and only if primitive (2,2) classes on
a smooth projective fourfold are algebraic, the L·(divisor) part
being discharged by (1,1). This matches, and refines, the
verification record's conclusion that the first conjectural case is
codimension 2 on a four-dimensional source. Evidence class:
**CLASSICAL THEOREM** (the reduction), over a **PEER CLAIM** base
(the proper-support theorem itself).

**GAP-PS-3 (no host certificate) — unaffected.** A certificate is
geometric CH_0-support data for a specific host. No Lefschetz
statement produces one or substitutes for one. (Part 2 removes a
would-be *obstruction* for the quotient-threefold class; it supplies
nothing toward a certificate.)

**GAP-PS-4 (formal port) — narrowed as a specification, not
closed.** Before this lane, the comparison package the Dec-30
equivalence record lists as "assumed and unformalized" was
unspecified on its Lefschetz component. It is now an exact list: the
formal implication (lane L20) consumes, in rational form, exactly
L-1 (with its three named shell identifications), L-2 (injectivity,
primitive decomposition, Hodge index), L-3, and L-4 — and, verified
negative, it does not consume the Lefschetz standard conjecture or
any integral refinement beyond the premise line L-6. Each of
L-1 through L-4 is a classical theorem, so the formal content owed
is identifications and formal statements, not new mathematics; but
in the shell as it stands each functions as a hypothesis (L-7 shows
the pattern inside the chain's own H1 data), and the port remains
lane L20's work, untouched by this lane.

## 5. Bottom line

Weak Lefschetz and its companion theorems are, for every smooth
projective host in the R3 chains, theorems and not hypotheses; the
only hypotheses in play are the shell identifications (GAP-PS-4's
package), now inventoried exactly as L-1 through L-4 in rational
form, with the Lefschetz standard conjecture verified absent from
the stack. The Lefschetz inputs are already fully consumed by the
existing records, and their combined reach is computed: leaf 92's
slots are pruned to ⌈d/2⌉ ≤ k ≤ d−2, first open at (4, 2). Weak
Lefschetz narrows GAP-PS-2 in content (the conjectural residue of
(H2-source) is exactly the primitive classes; its boundary case is
unchanged) and GAP-PS-4 in specification (an exact four-item
inventory); it does not narrow GAP-PS-1 — whose exclusion of the
Fermat-114 eightfold is now backed by the exact value
h^{8,0} = 5,970,054,457,290 — and it does not touch GAP-PS-3. The
one new positive datum: the resolved quotient threefolds Ũ_a and
Ũ_b carry no holomorphic top form (h^{3,0} = 0 exactly, both
quotients), so that host class is precheck-clean for any future
diagonal-certificate attempt.

## 6. Receipts

Driver: `results/u13-wl-scope-20261231/check.py`, sha256
`22d1c7a66b12b90323e9be9e2ccdc256e1ea056988c67f937e01312d4503f33a`
(Python stdlib, exact integer arithmetic). Run on prod3 and on vm1;
both rc 0; outputs byte-identical, sha256
`dc4f8c6d01d8e8e86b4f5eb3345b8ab1176b8e9d53572fc5e55457589f0f396c`
(landed as `results/u13-wl-scope-20261231/receipt.json`). Part 1
counts each monomial space two ways (binomial and DP) with agreement
asserted in the output. Part 2 computes the invariant counts by two
independent congruence code paths (direct mod-114 enumeration of
(c, t); CRT enumeration over the components 2, 3, 19) and
cross-checks membership against a direct annihilator test on 300
random compositions plus every counted form, per quotient: all
agree, and the count is 0 for both v = a and v = b. Part 3 is the
slot table of §2. Nothing in this record promotes any peer claim,
supplies a host certificate, or touches a submission file; leaf 92
and the universal proper-support theorem remain open.
