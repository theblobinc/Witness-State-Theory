# Fermat-114 signed-profile-to-Betti bridge — obligation specification (2026-12-30)

Author: Muse (verification lane), work_id `fermat114-bridge-obligation-20261230`.
Status: SPECIFICATION. This document states the exact obligation an identification of
our discrete signed profile with a classical rational Betti functional must meet before
this lab accepts it. It constructs nothing: the bridge construction is the peer
session's lane. Acceptance is by our independent recomputation against §3, under the
protocol of §5. Nothing in this specification discharges leaf 92, R3.H2, or any other
obligation.

## Sources (all verified in tree; peer claims are never load-bearing here)

- `docs/FERMAT-114-CHARACTER-PROJECTOR-ADJUDICATION-20261230.md` — 10,061 B,
  sha256 `4ca189e410b039eb370e5a1c77451ed2117c1a05dcdf7a656c5e94410c7652c1`
  (cited below as ADJ, by item number).
- `witnesses/fermat114-rank38-37.json` — 30,223 B,
  sha256 `000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e`
  (cited below as W; schema `wst-fermat114-rank38-37/v1`).
- `docs/R3-LEAF92-GEOMETRIC-OBLIGATION-20261230.md`,
  sha256 `b44d03523fe05eaf507fc53e87ecb7425902675d4073a9844e56e448829bde0b`
  (cited below as LEAF92).
- The four-level admission gate of the Dec 30, 2026 reviews
  (`docs/REVIEW-20261230-COORDINATION.md`,
  sha256 `60d025ec6409a5fdf746d6c54ba65ac4e7d659a1a30f9dabd84090e226283f6d`, §2 item 3):
  admission must distinguish (i) rational Jacobian-ring elements, (ii) complex Hodge
  classes, (iii) rational Betti Hodge classes, (iv) algebraic cycle classes.

## 1. The objects to be identified

Host: X, the Fermat fourfold of degree 114 in P^5. All data below is finite,
exact, and already verified by our recomputation (ADJ items 1–8).

**Characters.** A character is a sextuple a = (a_1, …, a_6) with a_i in 1..113.
The selected exceptional set E consists of 108 such sextuples (W:
`exceptional_sextuple_multisets = 108`), partitioned into exactly 3 orbits O_1, O_2, O_3
of 36 under the action of the 36 units (Z/114)* (ADJ items 1–3). Every member of E
sums to 342, and for every member and every unit u mod 114 the least positive residues
of u·a sum to exactly 342 — the (2,2) balance condition, 3,888 checks, 0 failures
(ADJ item 4). Primitivity is collective: gcd(a_1, …, a_6, 114) = 1 for all 108 members;
individual residues need not be units (ADJ item 8).

**Signed profile.** The profile space is Q^56, with coordinates indexed by the signed
residue pairs {r, 114 − r}, r = 1..56 (W: `coordinates`; W's own scope line: "odd
signed residue profiles over Q; not a geometric cycle-class or Betti rank"). The
signed profile of a sextuple a is the vector p(a) in Z^56 with

  p(a)_r = #{i : a_i = r} − #{i : a_i = 114 − r}.

(The midpoint residue 57 is self-paired and contributes to no coordinate.) W records
one signed profile per orbit, equal to the profile of the orbit's representative.

**The quadruple span and the separating functional.** W records 146 quadruple
first-difference generator profiles (`quadruple_first_difference_generators`). Their
span Q4 in Q^56 has rank 37 (`quadruple_rank`). The sextuple profile span has rank 38
(`sextuple_profile_rank`), so the quotient of the sextuple span by Q4 has dimension 1
(`rational_quotient_dimension`). The functional lambda is the integer vector recorded
in W (`lambda`, 56 entries), characterized by:

- lambda vanishes on every one of the 146 quadruple generator profiles
  (W: `lambda_kills_every_quadruple = true`; recomputed, ADJ item 6) — lambda
  annihilates Q4;
- lambda · p(rep_i) = 2 for the representative rep_i of each orbit O_i, i = 1, 2, 3
  (W records `lambda: 2` per orbit; recomputed, ADJ item 6);
- across all 108 members of E, lambda takes values in {+2, −2} (LEAF92, candidate (d)).

lambda is therefore, up to the recorded normalization, the unique linear functional on
the profile space that separates the exceptional direction from the quadruple span.
Everything about lambda so far is **profile-level**: ADJ item 6 records explicitly
that no identification of lambda with evaluation of a rational Betti Hodge class is
established. That identification is the bridge this specification governs — step 1 of
the two remaining Fermat-114 steps in LEAF92's narrowed gap.

## 2. What the classical rational Betti functional must be

**Projector basis.** Let V = V_1 ⊕ V_2 ⊕ V_3 be the selected rational Hodge subspace
of H^{2,2}(X) ∩ H^4(X, Q): V_i is the rational character component of orbit O_i,
of Q-dimension 36, cut out by the rational orbit projector P_i whose coefficients
c_114 are verified (ADJ item 7: product formula = Moebius/gcd Ramanujan formula at
all 114 residues; value set {−36, −18, −2, −1, 1, 2, 18, 36}). dim_Q V = 108
(ADJ item 5: the count is recomputed; the one-dimensionality of each character space
is Shioda's theorem, a cited classical input, not recomputed).

**The required object.** The bridge must produce a class eta in H^{2,2}(X) ∩
H^4(X, Q) — a rational Betti Hodge class, of pure diagonal (2,2) type in the sense
of LEAF92's H1 package — together with the functional it induces on V by the
intersection (period) pairing,

  Phi_eta(v) = <v, eta>,   v in V,

such that, under the character identification of V with the profile model (sextuple
span modulo Q4, with p(a) the profile of character a), Phi_eta corresponds to
lambda. The correspondence is required **orbit by orbit**, not only on the sum V:
for each i, the restriction of Phi_eta to V_i must correspond to lambda restricted
to O_i's profiles, with lambda · p(rep_i) = 2 for each i separately.

**Gate placement (the four levels of §2 of the Dec 30 review).**

- The signed profile p and the functional lambda are level-(i)-side data: finite
  rational character/Jacobian-ring-side combinatorics. They are not, as they stand,
  a complex Hodge class, a rational Betti class, or a cycle class, and W's scope
  line says exactly this.
- Each character in E is of Hodge type (2,2) under every Galois conjugate (the
  3,888 balance checks), and the orbit sums span V at level (iii) by Shioda's
  classical theory — V is a rational Betti Hodge subspace. This places the
  *subspace* at level (iii); it does not place lambda at level (iii), because
  lambda is currently defined only on the profile model.
- eta, as required above, must be produced at level (iii): a rational Betti Hodge
  class, with its rationality and Galois stability proved, not inferred from a
  complex eigenspace. Per the strengthened rule of the Dec 30 reviews, a singleton
  Galois eigenspace certifies a rational LINE, not the Betti membership of a
  normalized vector; no step of the bridge may promote from an eigenspace-line
  state or an orbit-support pass to level (iii).
- Level (iv) — an algebraic cycle class realizing a nonzero detection — is the
  separate second step of LEAF92's narrowed gap (the seed problem). The bridge
  specified here does not require level (iv), and passing this specification does
  not supply it, except as §4 describes conditionally.

## 3. The finite checks an identification must pass

A proposed identification (eta, Phi_eta, and the stated profile correspondence) is
accepted only if every check below is recomputed exactly (rational arithmetic) by
our lane from the landed data and passes. The construction must land, alongside its
argument, the machine-readable data these checks consume: eta's coefficients in the
character basis, and the full value tables of items C2 and C3.

- **C1 — Rationality and Galois stability of eta.** eta's coefficients in the
  character basis are rational, and eta is fixed by the Galois action on characters
  (equivalently: eta is a rational combination of complete orbit components in the
  projector basis). A merely complex class, or a class rational only after an
  unstated extension of scalars, fails.
- **C2 — Vanishing on the quadruple span.** The induced functional must annihilate
  the quadruple span exactly: Phi_eta's profile correspondent takes value 0 on
  each of the 146 quadruple first-difference generator profiles recorded in W.
  Any single nonzero value refutes the identification (lambda is characterized by
  this vanishing plus C3; a functional failing it is a different functional).
- **C3 — Exceptional values, member by member.** The correspondent functional takes
  the value lambda · p(a) on every one of the 108 exceptional sextuples a in E —
  computed for all 108 members from W's recorded member lists, not only for the
  three representatives, and in particular +2 on each orbit representative. A proof
  that checks representatives and asserts the rest by Galois covariance must
  additionally verify the covariance it uses (the correspondent functional is
  Galois-equivariant in the stated sense) as a separate exact check.
- **C4 — Pure (2,2) type.** eta has no components outside the (2,2) Hodge locus:
  its character components are confined to characters satisfying the balance
  condition (least-residue sums 342 under all 36 units — the same finite test as
  ADJ item 4, applied to every character in eta's support).
- **C5 — Normalization pinned.** The identification must state its scalar exactly.
  The target is lambda as recorded in W, with lambda · p(rep_i) = 2. A construction
  landing on c·lambda for a computed c ≠ 1 is recorded HOLDS WITH CORRECTION with
  the defect carried explicitly as a normalization discrepancy; an unspecified c
  is not an identification. (Standing caution from the Dec 30 reviews: competing
  normalizations are quoted as settled by neither side until one is stated and
  checked.)
- **C6 — Negative control (the Fermat quintic Sigma test).** The same pipeline,
  applied to the Fermat quintic datum of the Dec 30 review — the character
  (1, 2, 2, 2, 4, 4) with residue sum 15, whose Galois translate under the unit 2
  is (2, 4, 4, 4, 3, 3) with residue sum 20, so the orbit is not entirely Hodge-type
  and Sigma is not a rational Betti Hodge class — must NOT promote that datum to a
  Betti functional. An identification method that would also certify the quintic
  Sigma profile is refuted as a bridge: it proves too much. This control is
  standing, in the same way the quintic Sigma character is the standing negative
  regression for the admission gate.
- **C7 — Support constraint on any cycle-side material.** If the construction
  offers cycle-side realizations alongside the identification, any detecting cycle
  supported on a smooth divisor is inadmissible as a detector: by the classical
  deduction recorded as ADJ item 9 (peer-stated, not recomputed by us), such a
  cycle pairs to zero with every primitive class. This check does not gate the
  level-(iii) identification itself; it gates any level-(iv) claim bundled with it.

Refutation is cheap by design: failure of any one of C1–C6 refutes the proposed
identification as stated (a corrected resubmission is a new proposal, judged afresh).

## 4. Where Kang's theorem would enter — CONDITIONAL, pending verification

A separate verification (work_id `kang-fermat-existence-verify-20261230`) of the
claim that Su-Jeong Kang's 2016 paper "Refined motivic dimension of some Fermat
varieties" (Bull. Aust. Math. Soc., DOI 10.1017/S0004972715001379), Corollary 3.2,
proves the generalized Hodge conjecture for Fermat threefolds and fourfolds of every
degree — hence the ordinary Hodge conjecture for the degree-114 fourfold — is IN
FLIGHT. Its conclusion is a PENDING input to this specification: nothing in §§1–3
relies on it, and this section asserts nothing about whether the claim is true.

IF that verification confirms coverage of degree 114, THEN, and only then:

- Discharged: the **existence** half of the Fermat-114 instance — that the rational
  Hodge summands V_i have algebraic cycle representatives (level (iv) existence,
  by published theorem). The existence question inside the cyclic-seed reduction
  (ADJ: dim A_i in {0, 36}) would be answered in principle: A_i = V_i.
- Untouched: **the identification itself**. Kang's theorem, on any reading, does
  not name our lambda, does not compute Phi_eta's values on the profile lattice,
  and does not pass or replace any of C1–C6. The signed-profile-to-Betti bridge
  remains step 1 of LEAF92's narrowed gap in full.
- Also untouched: explicit witnesses (a named seed cycle, its support, and its
  Betti nonvanishing computed exactly) for our computational and Lean
  certification; the verification of H1's full package, including its vanishing
  hypothesis, for any transferred host; and leaf 92's universal statement, which
  no Fermat-114 instance, however completely resolved, discharges by itself.

## 5. Acceptance protocol

1. The peer lands a construction in the Hodge tree: an argument document plus the
   machine-readable data §3 requires (eta's character-basis coefficients; the
   C2 value table on all 146 generator profiles; the C3 value table on all 108
   exceptional sextuples). Landing in the tree is presence, not acceptance.
2. Our lane verifies by effect: independent exact recomputation of C1–C6 (and C7
   where applicable), cross-node where the computation is heavy (fleet python on
   prod3/vm1, never prod4), from the landed data — never from the argument's
   narrative and never from the peer's own check outputs.
3. Verdicts are recorded per check, in claim-ledger style — VERIFIED / HOLDS WITH
   CORRECTION / REFUTED / NOT RECOMPUTED — each tied to its deciding computation
   and receipt, and appended to the lab STATE and the claim ledger. The
   identification is accepted exactly when C1–C6 all stand VERIFIED (a C5 scalar
   defect is the sole permitted HOLDS WITH CORRECTION, and only with the scalar
   computed and carried).
4. No promotion shortcuts: orbit-support passes, PARTIAL_ORBIT states, and
   eigenspace-line certificates do not advance any claim past the gate level they
   actually establish (§2). A failed check is recorded with its refuting values;
   it is not softened into a partial pass.
5. Downstream effect of acceptance, stated now so it cannot be over-read later:
   acceptance discharges step 1 of LEAF92's narrowed Fermat-114 gap (identify
   lambda with a classical rational diagonal eta). Step 2 — one lambda-nonzero
   profile realized by an algebraic surface cycle, or by an H_4 class on a proper
   support that is not a smooth divisor — remains open unless separately
   discharged (by explicit witness, or conditionally per §4). Leaf 92 itself
   remains OPEN until its full assembled path, including the shell formalization
   of the classical comparisons named in LEAF92, is in place.
