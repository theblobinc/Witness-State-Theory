# GAP-PS-1 — the fourfold projector-form variant N·E = A + B, scoped

Work identity: `hodge-ps1-projector-scoping-20261231`. Date: Dec 31, 2026.
Scope discipline: this record SCOPES the variant — it recovers its exact
statement from the tree, analyses its logical relation to primitive (2,2)
algebraicity, and states what the lab's computed data does and does not bear
on. It does NOT attempt to prove, supply, or discharge the variant. GAP-PS-1
remains NARROWED with the variant named and unsupplied; leaf 92 and
obligation (b)'s universal form remain OPEN.

## Sources (in-tree, sha256 verified by read-back this lane)

- `docs/CHATGPT-F114-DIAGONAL-SCOPE-OBSTRUCTION-20261231.md`
  sha256 `8978f1f07a98c45bccff49432d2e46f2869c3ad91f7a489a6b77ab86fe111458`
  — the PRIMARY source: the only record that states the variant.
- `docs/U16-PROPER-SUPPORT-HYPOTHESES-20261231.md`
  sha256 `f5368b3f51809e65f9c480f29ce770e216e00a18ddde9317588229c956fb4158`
  — §2 (GAP-PS-1) and §6 (bottom line).
- `docs/PROP-SUPPORT-RESIDUE-20261231.md` sha256 `36790306…`
  — §1 (GAP-PS-1 restated) and §4 (typed outcome).
- `docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md`
  sha256 `94f9e904202c59084bd53650aca62326a75281f2f38647167e61b359e51401e3`
  — the peer proper-support theorem whose certificate the variant modifies.
- `docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md`
  sha256 `3cedf3143ebc03e69d7e08620c81236673c787ce53c5d99f1e89a5cfa3a4353f`
  — §2, the only in-tree definition of the phrase "selected rational Hodge
  subspace".
- `docs/FERMAT-114-CHARACTER-PROJECTOR-ADJUDICATION-20261230.md`
  sha256 `4ca189e410b039eb370e5a1c77451ed2117c1a05dcdf7a656c5e94410c7652c1`
  — cited below as ADJ, by item.
- `docs/CHATGPT-F114-FULL-ORBIT-PROJECTOR-20261231.md`
  sha256 `3e8277854271d2f0651181954bc8ee719ddedb4dca3c6dc8ea313a2dce56cfd9`
  — the full orbit projector E_a = e_K·e_C.

A tree-wide grep this lane confirms the variant is mentioned in exactly
three records — the obstruction document, U16, and the residue record — and
that no other record restates or extends it ("support factorization" occurs
only in the obstruction document and U16's paraphrase of it; U15 mentions
"projector" only of an upstream cylinder/projector argument under review).

## 1. The variant as recorded (verbatim)

The obstruction document, in full (its X is "the smooth degree-114
hypersurface in P^5, over C"):

> "Assume the full cohomological diagonal identity of
> docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md:
> N[Delta_X]=[A]+[B], N != 0, A supported X x D with D proper, B supported
> Z x X with dim Z<=3. … Hence no host certificate of this precise
> full-diagonal form can exist for X_114; this is stronger than absence of
> a certificate. The conditional theorem for other qualifying hosts remains
> intact. A possible alternative is an identity N E=A+B for an algebraic
> projector E acting as identity on the selected rational Hodge subspace
> and killing H^{4,0}. The known rational cyclic character projector is a
> candidate for E on the orbit; its idempotence does not imply the required
> support factorization. That factorization, the actual Betti
> identification, and an explicit seed remain to be proved. The ruled
> mixed-divisor lift is an independent conditional existence route."

U16 §2 carries it as: "an identity N·E = A + B for an algebraic projector E
acting as the identity on the selected rational Hodge subspace and killing
H^{4,0}, with the rational cyclic character projector as the candidate E on
the orbit — and records that the required support factorization, the Betti
identification, and an explicit seed remain unproved."

The residue record §1 names the remaining content of GAP-PS-1 as "the
universal quantifier itself, plus the named unsupplied projector-form
variant N·E = A + B for the fourfold."

## 2. The statement, pinned component by component

**Host.** X_114: the smooth degree-114 hypersurface in P^5 over ℂ. NOT a
general smooth projective fourfold, and NOT the Fermat-114 carrier: the
carrier is a diagonal quotient of this fourfold (U16 §2), is excluded on the
same (4,0) ground via its nonzero invariant class, but the variant is
recorded for X_114 itself — U16 §4's table enters it on the row "Fermat
deg-114 fourfold (P⁵)". Any use of the variant for the carrier or for a
transferred host would be a further statement, not this one.

**E.** An algebraic projector — a correspondence class on X×X given by an
algebraic cycle — required to satisfy two action properties:
(E2) E acts as the identity on the selected rational Hodge subspace V;
(E3) E kills H^{4,0}(X).
E is quantified existentially in the source ("an algebraic projector E
acting as identity … and killing H^{4,0}"); the named candidate is the
rational cyclic character projector. Candidate status, from the records:
- (E1) Algebraicity: the orbit projectors P_i are rational combinations of
  graph correspondences of elements of the abelian diagonal group G (ADJ,
  cyclic-seed section), with coefficients c_114 verified against the
  Moebius/gcd Ramanujan formula at all 114 residues (ADJ item 7); the full
  orbit projector is E_a = e_K·e_C, "each term is the graph of an algebraic
  automorphism" (full-orbit record). So the candidate E is an algebraic
  correspondence TODAY — the variant's content is not E's existence or
  algebraicity.
- (E2): V is cut out by the P_i (bridge spec §2), so the total orbit
  projector acts as the identity on V by construction.
- (E3): by the character type separation — every selected character has
  least-residue sum 342 (the (2,2) balance, verified for all 108 members
  under all 36 unit multiples, 3,888 checks, ADJ item 4), while (4,0)-type
  characters have least-residue sum 570; the sums differ, so the character
  projector annihilates the (4,0) character spaces. This is a classical
  consequence of Shioda's character decomposition (the one-dimensionality
  of each character space is Shioda's theorem, a cited classical input,
  ADJ item 5), and its arithmetic premise is exact and verified (§4 below).

**V.** "The selected rational Hodge subspace" is defined in exactly one
place in the tree (bridge spec §2): V = V_1 ⊕ V_2 ⊕ V_3 ⊆
H^{2,2}(X) ∩ H^4(X, ℚ), where V_i is the rational character component of
the Galois orbit O_i, dim_ℚ V_i = 36, dim_ℚ V = 108 (ADJ item 5: the count
recomputed; one-dimensionality per character is Shioda's theorem). The
obstruction document's use of the phrase is read as this V — it is the
Fermat-114 selected subspace throughout the stack, and no competing
definition of the phrase exists in-tree. This identification is recorded
here as a reading, with its source, not as a verbatim restatement.

**N.** Not restated for the variant in any record. The peer theorem's
convention for the identity it modifies is "Let N be a nonzero rational
number" (Theorem statement). The variant is read with that convention:
some nonzero rational N. Flagged as inherited, not restated.

**A and B — the one unpinned point, and why the reading is forced.** No
record restates the support types of A and B for the variant. The reading
adopted here — the only one under which the variant has any content — is
that A and B keep the types of the full-diagonal certificate the variant
modifies: A, B rational algebraic 4-cycles on X×X with |A| ⊆ X×D for a
proper closed algebraic subset D ⊊ X, and |B| ⊆ Z×X with dim Z ≤ 3; the
identity in H^8(X×X, ℚ) (the peer theorem's cohomological form; the same
equality in CH_4(X×X)_ℚ is the stronger form the peer theorem also
records as valid). The reading is forced by a non-vacuity argument: E is
already known to be an algebraic correspondence class (§2, E1), so with
unrestricted supports the identity is trivially satisfiable (A := N·[E],
B := 0) and the variant would assert nothing. U16's wording confirms the
content is the factorization by supports: what "remains unproved" is "the
required support factorization". If a future record pins different support
types for the variant, §3's consumption confirmation must be re-run
against them; this record's verdict is under the inherited reading, stated
explicitly.

**What the variant does NOT include.** Of the obstruction document's three
unproved items — "that factorization, the actual Betti identification,
and an explicit seed" — only the factorization is the variant. The Betti
identification (the signed-profile functional λ identified with a rational
Betti functional Φ_η, bridge spec §§1–2) and the explicit seed (a cycle Z
with P_i[Z] ≠ 0 in rational Betti cohomology, ADJ) are the Fermat-114
bridge/seed obligations, separate inputs that the variant does not supply
and does not need.

## 3. The consuming step

The variant is consumed by the peer proper-support theorem's proof, steps
(1)–(3), with E in place of Δ_X. The proof uses exactly two properties of
the diagonal: (i) Δ acts as the identity on the class being tested, and
(ii) Δ is the class being decomposed. For a rational Hodge class
α = PD^{−1}(c) ∈ H^{2,2}(X,ℚ) ∩ H^4(X,ℚ) lying in V:

- (E2) gives E_*(α) = α, replacing (i) on V (and only on V).
- Step (1) applies verbatim to A: each component's action factors through
  its second-projection image inside the proper D, so A_*(α) comes from a
  proper closed subset of X, with no Hodge input on the source.
- Step (2) applies verbatim to B: for each component, with S_W a smooth
  projective resolution of its first-projection image, dim S_W ≤ 3, the
  step needs the rational Hodge conjecture in codimension j = 2 on S_W;
  at dim S_W ≤ 3 this is the classical case j = s−1 (s = dim S_W ≥ 2),
  discharged by hard Lefschetz from Lefschetz (1,1), or j > s (peer
  theorem step (4)). Hence B_*(α) is represented by rational algebraic
  codimension-2 cycles, each supported on a proper subset of X.
- Step (3): summing and dividing by N ≠ 0, α — hence c — comes from
  H_4(T, ℚ) for the proper closed T = D ∪ (the step-(2) supports).

Conclusion of consumption: EVERY class of V is algebraic and properly
supported on X_114. This is exactly the Fermat-114 instance's need at the
classical level: the peer theorem's "Consequence for actual leaf 92"
section converts proper support of the tested class into the H1 clause
via the Dec-30 proper-support equivalence, and the bridge spec places the
remaining Fermat-114 content at level (iv) — algebraic cycle classes in
the selected subspace. The variant would therefore feed the Fermat-114
host's proper-support input for the selected classes. It does NOT feed
obligation (b)'s universal theorem: that proposition ranges over all
smooth projective hosts, and U16 §6 records that the projector form is an
example of a construction that "moves" GAP-PS-1's delimitation for X_114 —
the universal quantifier itself is untouched by it.

Consistency remark (why (E3) is in the statement): under the inherited
support types, the obstruction document's own bidegree argument shows
A_* and B_* both vanish on H^{4,0}(X) — the A-action by the Gysin
bidegree shift (the required source type (e, e−4) has negative second
index), the B-action by pullback through a source of dimension ≤ 3. So
ANY correspondence admitting the factorization must kill H^{4,0}; Δ fails
exactly there (it is the identity, and h^{4,0} ≠ 0). The variant is
engineered to remove precisely the proved obstruction and nothing else:
it weakens the decomposed object from Δ (identity everywhere) to E
(identity on V, zero on the obstructing part).

## 4. Finite / exact content

What the lab's computed fourfold data DOES bear on: the variant's premises
about E's action, and nothing else.

- h^{4,0}(X_114) = 140,364,532 ≠ 0 (the falsification precheck; U16 §1,
  computed cross-node by two methods — bounded-composition DP and
  inclusion–exclusion — agreeing with h^0(P^5, O(108)) = C(113,5)). This
  is the datum that excludes Δ and forces the variant's shape.
- This lane's character-route confirmation (exact integer DP over
  sextuples, run on prod3 and on vm1 with identical output; host_command
  tags ps1-charcount-prod3 / ps1-charcount-vm1): the number of sextuples
  a_i ∈ 1..113 with Σa_i = 570 — the (4,0)-type characters — is exactly
  140,364,532, independently reproducing h^{4,0} by the character route;
  the number with Σa_i = 342 — the (2,2)-type characters — is
  10,133,754,233. The selected set E (108 sextuples, all of sum 342,
  ADJ items 1–4) is disjoint from the (4,0) set by the sum invariant
  alone (342 ≠ 570): premise (E3) is consistent and holds for the
  candidate at character level, with receipts.

What NO computed datum bears on: the support factorization itself. Every
Fermat-114 fourfold computation in the tree is character- or
Hodge-number-level on X itself; nothing in-tree computes cycle classes on
X×X or their supports for this fourfold (the X×X-side computations in the
tree — the Gysin/cup and projector packages — concern the quotient
threefold hosts, a different host). Stated plainly: the factorization has
no finite shadow in the lab's existing data, and no small exact check on
it exists to run. Like the bridge quotient's domination, it is a
construction problem, not a search or a census.

## 5. Equivalence analysis

Claim: the variant is NOT equivalent to primitive (2,2) algebraicity
(GAP-PS-2's residue: "primitive (2,2) classes on a smooth projective
fourfold are algebraic"). Three separations, each proved from the records
above or cited:

(1) The delivered conclusion is strictly smaller. Consumption of the
variant (§3) yields algebraicity, with proper support, for the 108
classes of V — and for nothing else. Full (2,2) algebraicity on X_114
would cover every rational (2,2) class on X_114; the primitive character
part of H^{2,2}(X_114) alone has 10,133,754,233 character directions
(§4 count; each one-dimensional by Shioda's theorem, cited classical
input, ADJ item 5), of which V is 108. And GAP-PS-2's residue is not even
about X_114: it is the statement for an arbitrary smooth projective
fourfold arising as an r ≥ 4 source. The variant is silent on all of it.

(2) Full algebraicity does not yield the variant. The variant is a
support-factorization identity for one specific correspondence class in
H^8(X×X, ℚ). Algebraicity of codimension-2 classes on X is a statement
about classes on X; it produces no factorization of a correspondence on
X×X into support-restricted summands. The obstruction document records
the point for the candidate: E's idempotence "does not imply the required
support factorization" — and per ADJ the candidate is already algebraic,
so even complete knowledge that E and all of V are algebraic leaves the
factorization exactly where it was. No argument on record, and none
cited from the classical literature in the stack, derives the
factorization from class algebraicity.

(3) The variant does not yield full algebraicity — by (1): its
consumption conclusion is V only.

So the two assertions are not restatements of each other in either
direction. In the sense that matters for the machinery — what input the
leaf-92 Fermat-114 instance must be fed — the variant is strictly
WEAKER: it asks for a support factorization of one known algebraic
projector, and delivers exactly the 108 selected classes with proper
support, where the full (2,2) case of the Hodge conjecture would deliver
every primitive (2,2) class on every fourfold. Relation to GAP-PS-2: the
variant BYPASSES GAP-PS-2 rather than discharging it — by changing the
decomposed object from Δ to E, the (s,j) = (4,2) residue never arises for
the selected classes; GAP-PS-2's statement, and its status, are
unchanged.

## 6. Typed outcome

**WEAKER-WITH-CONSUMPTION-CONFIRMED** — under the inherited reading of
A and B's support types recorded in §2, which is the only reading under
which the variant has content (non-vacuity argument, §2). The variant is
scoped exactly: host X_114 (the smooth degree-114 fourfold in P^5);
E an algebraic projector acting as the identity on V = V_1⊕V_2⊕V_3
(dim_ℚ 108) and killing H^{4,0}, with the rational cyclic character
projector as the named candidate whose algebraicity and two action
properties are already on record; N a nonzero rational (peer theorem's
convention, inherited); A, B of the full-diagonal certificate's support
types (inherited, not restated in any record — the single unpinned point,
quoted in §1–§2); consumed by steps (1)–(3) of the peer proper-support
theorem's proof, delivering algebraicity with proper support for exactly
the selected classes. It is weaker than primitive (2,2) algebraicity in
delivered content by the count of §4–§5, is not implied by it, and does
not imply it.

Nothing in this record proves, supplies, or discharges the variant, and
no finite check in it is presented as doing so. GAP-PS-1 remains
NARROWED — its remaining content is the universal quantifier itself plus
this variant, still named and unsupplied. GAP-PS-2, GAP-PS-3, GAP-PS-4
are untouched. Leaf 92, R3.H2, and the root remain OPEN.

Receipts: source shas in the header (read-back verified this lane);
character-count outputs identical on prod3 and vm1 (sum-570 count
140,364,532; sum-342 count 10,133,754,233; total sextuples
2,081,951,752,609 = 113^6, an internal control).
