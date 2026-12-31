# U15 — Diagonal decomposition: first host certificate produced (quotient threefold, r = 2)

Date: Dec 31, 2026. Work id: `hodge-u15-diagonal-discharge-20261231`.
Lane: Muse U15 lane (20-lane allocation item U15, "diagonal decomposition",
recorded PARTIAL by `docs/COORD-20LANE-INTAKE-20261231.md`: peer theorem
landed and extraction verified, producing the decomposition unstaffed).
Peer/clinical inputs are cited with attribution; every verdict below rests
on this lane's own recomputation or on named in-tree receipts of our own
lanes, never on peer say-so.

## 0. Naming (read first — the stack uses colliding letters)

Hosts are named by character vector throughout this record. The Fermat
threefold is X = X^3_114, the degree-114 Fermat hypersurface in P^4, with
diagonal group G = {g in (Z/114)^5 : sum g_i = 0} (character group
(Z/114)^4, fifth entry forced by the sum; `docs/FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md`).
For a character v, K_v = ker(chi_v) <= G, |K_v| = 114^3, and Q_v = X / K_v
(singular), with U_v a smooth projective resolution of Q_v.

- v = alpha1 = (1,25,43,57,102): the first quotient Y1 of the join
  (`docs/F05-ALPHA1-RULED-SOURCE-VERIFICATION-20261231.md`). U13 calls this
  quotient "Q_b"; F07 calls it join orbit a. THIS record's certificate host.
- v = (39,57,63,80,103): the bridge character (F07's control A; U13's "Q_a").
- v = (39,63,68,80,92): F07's join orbit b; the Dec31f pencil / split-cylinder
  character (`docs/OMA_DEC31F_INTAKE.md`).

## 1. Verdict summary

- **U_{alpha1}: CERTIFICATE PRODUCED, dimension bound r = 2.** There exist a
  nonzero rational N and rational algebraic 3-cycles A, B on U x U with
  N[Delta_U] = [A] + [B] in CH_3(U x U)_Q (hence in H^6(U x U, Q)), where
  |A| is contained in U x D for a proper closed D, and |B| is contained in
  Z x U with dim Z <= 2. The certificate is existence-level, produced by the
  Bloch-Srinivas construction from a verified domination (Section 3); A, B
  are not exhibited as explicit equations and the value of N is not
  computed (Section 5 states exactly what is and is not verified).
  Consequence: the peer proper-support theorem fires for U_{alpha1} in
  every interior degree, and the L19 composition discharges the
  every-accuracy implication for this host at the classical level
  (Section 4). GAP-PS-3 is discharged for this one host.
- **Q_(39,63,68,80,92): OBSTRUCTED** — precheck passes; the only
  domination input is a peer claim (Section 6).
- **Q_(39,57,63,80,103): OBSTRUCTED** — precheck passes; no support input
  of any kind exists in-tree (Section 6).
- **X^3_114 itself, the Fermat-114 fourfold, the Fermat sextic fourfold:
  OBSTRUCTED BY PROOF** — the falsification precheck excludes certificates
  of this type (Section 6). The transferred half-defect / shared-node
  hosts: OBSTRUCTED, no host-specific support data in-tree.
- Leaf 92 remains OPEN. Obligation (b)'s universal form remains OPEN
  (GAP-PS-1, GAP-PS-2, GAP-PS-4 stand). Obligation (a) is untouched. The
  Fermat-114 carrier — leaf 92's own host family — provably cannot carry
  a certificate of this precise full-diagonal form (in-tree obstruction
  record, coordination event 228658); nothing here changes that.

## 2. This lane's finite verification (own driver, prod3 + vm1 byte-identical)

Driver: pure Python stdlib, exact arithmetic, staged on the recurrence
share at `u15-diagonal-20261231/driver.py` (sha256
`f6ad3d14eeb23c63dd53120eb7b4e6adb055235e6ec9a480d82b273cbd18d58f`).
Detached runs: prod3 pid 2921168, vm1 pid 1055371. Receipts
`receipt-prod3.json` / `receipt-vm1.json` in the same staging folder are
byte-identical, sha256
`271d3f21f45ce56740e421253dddd80e890484a5bc8286921779715b093474c6`
(a third, local run produced the same bytes). Receipt copy landed at
`results/u15-diagonal-20261231.json`.

**Part 1 — the precheck, recomputed.** H^{3,0}(X) has the Griffiths
monomial basis x^e, |e| = 109 (the Jacobian ideal (x_i^113) does not bind
at degree 109). A monomial is K_v-invariant iff
e = s*(1,1,1,1,1) + t*v (mod 114) for some s, t (the annihilator of
ker(chi_v) in the character group of G); since 0 <= e_i <= 109 < 114 the
residue representative is e itself, so invariance is the finite condition
sum_i ((s + t v_i) mod 114) = 109. Results, for each of the three
characters: **invariant count = 0** by two independent implementations
(direct mod-114 enumeration; CRT over 2*3*19), agreeing exactly. The
(s,t) -> residue-class map is injective (12,996 distinct classes), so the
parametrization is faithful. Third check: 300 explicitly constructed
elements of each K_v (solving the defining congruences), and 200 of 200
random monomials of degree 109 witnessed non-invariant by an explicit
group element for each character. Controls: total monomial count
C(113,4) = 6,438,740, matching U13's verified h^{3,0}(X^3_114); the
fourfold control C(113,5) = 140,364,532, matching the obstruction
record; a degree-110 s-only control returns exactly 1 (the machinery
returns nonzero where nonzero is correct). Conclusion: the invariant
part of H^{3,0}(X) under each K_v is zero; with the classical
rational-singularities identification (U13, H-d: h^{3,0}(U_v) =
h^0(Q_v, omega) = invariant part, a classical theorem, not a finite
check), h^{3,0}(U_v) = 0 for all three quotients — the falsification
precheck excludes none of them at r = 2.

**Part 2 — the ruled source's S-side, recomputed independently.**
From upstream SOURCE.md's marked point (digit strings
a=`21220100`, b=`212`, c=`1211`, y=`1101100200120`, constant term first),
with P = a^3 c + a b c^5 + a^2 b^5 + y^2 + T^5 b c computed over F_3 by
exact polynomial algebra linearized in the 28 coefficients (a different
implementation from both upstream's dual-number check and F05's analytic
Jacobian): deg P = 24 exactly; all 25 coefficient residuals vanish mod 3
at the marked point; marks (a(1), b(1), c(1), y(1)) = (2, 2, 2, 0) mod 3,
as required (a(1) = c(1) = -1, y(1) = 3); the derived identity
b(1)^5 + 10 = 0 holds mod 3; **the Jacobian of the 26-equation S-system
(25 coefficient equations + the retained mark c(1) = -1) has rank 26
mod 3** at the marked point, so S is smooth of dimension 28 - 26 = 2
there, with local parameters a(1), y(1); **the augmented 28x28 Jacobian
(25 equations + 3 marks) has determinant exactly 1 mod 3** — the Hensel
unit, agreeing with SOURCE.md's stated value under its stated ordering
conventions.

**Part 3 — the substitution identity.** F = t^{-120} P(t^{19}) for
(A,B,C,Y) = (t^{-35} a(t^{19}), t^{-10} b(t^{19}), t^{-15} c(t^{19}),
t^{-60} y(t^{19})) verified exactly over Q at 5 random rational points
with random integer coefficients: 5 of 5. This is the mechanism by which
points of the coefficient locus give P^1-curves in Y1.

## 3. The certificate for U_{alpha1} (derivation)

Input (verified): the rational map Phi: S x P^1 --> Y1 = Q_{alpha1} is
dominant and generically finite. This is F05's verdict, resting on F05's
own cross-node byte-identical receipt (differential of rank 3 at the
marked point, a smooth source point mapping to a smooth target point;
`results/f05-alpha1-verification-20261231.json`, sha `cd494695...`).
This lane's Part 2/3 independently corroborate every S-side finite fact
that verification consumes (residuals, S smooth of dimension 2 at the
marked point, Hensel unit, substitution identity). Let m = deg Phi >= 1
(a dominant generically finite map between irreducible threefolds has a
degree; its value is not computed and is not needed).

1. Phi lifts to a dominant generically finite rational map
   S x P^1 --> U_{alpha1} (the resolution is an isomorphism over a dense
   open of Y1 and the image of Phi is dense). Resolving indeterminacy by
   blowups of the smooth threefold S x P^1 (centers of codimension >= 2)
   gives a smooth projective W with a generically finite morphism
   Psi: W -> U of degree m.
2. Generic-point relation, explicit: over K = C(S)(t) = C(S x P^1), the
   generic point of S x P^1 is the K-rational point (eta_S, t) of the
   P^1 factor, and div(u - t) = [t] - [infinity] on P^1_K, so
   delta_{S x P^1} is rationally equivalent to (eta_S, infinity) — a
   0-cycle in the image of CH_0(S_K), dim S = 2. By the norm /
   correspondence pushforward along Psi (the theorem document's
   finite-extension clause: a generic-point relation after a finite
   extension suffices after norm pushforward, with N multiplied by the
   degree), m * delta_U lies in the image of CH_0(Z_{C(U)}) for a closed
   Z of dimension <= 2 (the image of the strict transform of S x
   {infinity} together with the exceptional images, all of dimension
   <= 2).
3. Bloch-Srinivas spreading and localization (S. Bloch, V. Srinivas,
   Amer. J. Math. 105 (1983), 1235-1253 — the reference named in the
   theorem document) converts the generic-fibre relation of step 2 into
   the Chow-level identity N[Delta_U] = [A] + [B] in CH_3(U x U)_Q with
   |A| contained in U x D, D proper closed (the localization
   complement), and |B| contained in Z x U, dim Z <= 2. N is a specific
   nonzero rational (m times the standard nonzero resolution factors);
   its value is not computed.

This is precisely the certificate form the peer theorem consumes
(its stronger Chow variant), at dimension bound **r = 2**.

## 4. Consequences (peer theorem + L19 composition)

The peer theorem (`docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md`,
sha `94f9e904...`; extraction and finite-skeleton verification in
`docs/PROPER-SUPPORT-THEOREM-VERIFICATION-20261231.md`, sha `c1efbc4a...`)
applied to U = U_{alpha1}, d = 3, r = 2: for every B-component the source
S_W has dim S_W <= 2, and hypothesis (H2-source) is discharged by
dimension alone in both interior degrees — k = 1 (j = 2): j > s, or
j = s = 2, the endpoint case in the verified discharge set
{0, 1, s-1, s}; k = 2 (j = 1): the named case j = 1. Hence **every
rational Hodge class in H_{2k}(U, Q), k in {1, 2}, comes from a proper
closed subset T of U** — proper support holds for U_{alpha1} in every
interior degree, with no conjectural input.

Composing with the proper-support equivalence
(`docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md`) exactly as in
`docs/L19-EVERY-ACCURACY-20261231.md`: **the every-accuracy conclusion
(leaf 92's H1 shape) is discharged for the host U_{alpha1} at the
classical level.** The discharge carries L19's own standing caveats,
unchanged: GAP-PS-4 / GAP-L19-4 (the shell-to-classical comparison is
assumed, unformalized — the formal port is untouched, and obligation (c)
is not advanced); GAP-L19-3 (no value of the shell's simplexPeriod
exists anywhere in the tree, so the shell statement cannot be
instantiated finitely for this host either — the discharge is classical,
not a finite shell computation). GAP-PS-3 ("no host certificate
supplied") is discharged **for this host**; the host is a quotient
threefold in the Fermat-114 join geometry, not the leaf-92 carrier, and
leaf 92 itself is not advanced by this instance.

## 5. Scope: what the finite check does and does not cover

Covered by exact finite computation (this lane, cross-node): the
precheck arithmetic of Part 1 (invariant H^{3,0} counts for all three
quotients, with controls); the S-side finite facts of Part 2 (residuals,
Jacobian ranks, augmented determinant); the substitution identity of
Part 3.

NOT covered by any finite check, stated plainly:
- The class identity N[Delta_U] = [A] + [B] is **derived, not checked in
  a finite model**: no finite Betti/profile model of U x U exists
  in-tree for this host, and none was constructed. The identity rests on
  the Bloch-Srinivas theorem (published, classical) applied to the
  verified domination, via the explicit generic-point relation of
  Section 3 step 2.
- A and B are **not exhibited as explicit cycle equations**; they are
  produced by the spreading/localization construction. The supports are
  named by construction (D = localization complement; Z = image of the
  S x {infinity} strict transform plus exceptional images, dim <= 2).
- The value of N (equivalently deg Phi) is **not computed**.
- The dominance of Phi itself rests on F05's verified receipt (our own
  lane's cross-node verification), with this lane's Parts 2-3 as
  independent corroboration of its S-side inputs — not on upstream
  say-so; upstream's SUPPORT.md cohomological argument remains a peer
  claim and is **not** used anywhere in this derivation.
- The identification h^{3,0}(U_v) = invariant part of H^{3,0}(X) is the
  classical rational-singularities theorem for finite quotients (as
  recorded by U13), not a finite computation.
- The proper-support theorem and the equivalence used in Section 4 are
  classical inputs (peer theorem, extracted and skeleton-verified
  in-tree; Bloch-Srinivas 1983), cited, not re-proved.

## 6. Per-host verdicts for the remaining in-tree hosts

- **Q_(39,63,68,80,92)** (join orbit b; Dec31f pencil package):
  OBSTRUCTED. Precheck passes (Part 1: invariant count 0). The missing
  input is a verified domination: the only candidate is upstream's
  split cylinder for the second character, whose finite checks the
  Hodge cron replayed rc 0 (run 0333) but whose geometric
  cylinder/projector argument upstream itself labels "under review" —
  a peer claim no lane of ours has verified. An F05-style verification
  of that domination is the exact next step; if it lands, this record's
  Section 3 argument produces the certificate for U_(39,63,68,80,92)
  unchanged, at r = 2 (the cylinder's base dimension to be confirmed by
  that verification).
- **Q_(39,57,63,80,103)** (bridge character; U13's Q_a): OBSTRUCTED.
  Precheck passes (Part 1: invariant count 0). No ruled source, cylinder,
  covering family, or any CH_0-support input for this quotient exists
  in-tree. Missing input, exactly: a dominant rational map to the
  quotient (or a resolution) from Z x P^1 with dim Z <= 2, or any other
  explicit CH_0-support bound of dimension <= 2.
- **X^3_114 (the Fermat threefold itself)**: OBSTRUCTED BY PROOF.
  h^{3,0} = 6,438,740 /= 0 (Part 1 control), so by the theorem's
  falsification precheck no certificate with r <= 2 exists; r = 3 is
  vacuous for a threefold (Z = X recovers B = N*Delta).
- **Fermat-114 fourfold X_114 in P^5**: OBSTRUCTED BY PROOF.
  h^{4,0} = 140,364,532 /= 0 (Part 1 control C(113,5); in-tree
  obstruction record `docs/CHATGPT-F114-DIAGONAL-SCOPE-OBSTRUCTION-20261231.md`,
  coordination event 228658): no full-diagonal certificate with r <= 3
  exists for this host. This is stronger than absence of a certificate.
- **Fermat sextic fourfold**: OBSTRUCTED BY PROOF. h^{4,0} = 1 /= 0
  (Calabi-Yau fourfold); the same precheck excludes r <= 3.
- **Transferred half-defect host Y in sg(E,9) and the shared-node
  fourfolds**: OBSTRUCTED. The peer theorem expressly does not assert a
  certificate for them, and no CH_0-support or domination data for them
  exists in-tree; per U13 (H-e) their missing datum is the primitive
  (2,2) support filtration in the middle degree, which the certificates
  in hand do not reach.

## 7. Landings

- This record: `labs/wst-hodge-lab/docs/U15-DIAGONAL-DISCHARGE-20261231.md`
  (sha-verified on read-back after landing).
- Receipt: `labs/wst-hodge-lab/results/u15-diagonal-20261231.json`,
  sha256 `271d3f21f45ce56740e421253dddd80e890484a5bc8286921779715b093474c6`
  (byte-identical on prod3 and vm1; driver and per-node logs preserved
  on the recurrence share at `u15-diagonal-20261231/`).
- Exactly one STATE.md pointer appended for this work id.
- WCAS-topic coordination.handoff posted (work id in summary).
