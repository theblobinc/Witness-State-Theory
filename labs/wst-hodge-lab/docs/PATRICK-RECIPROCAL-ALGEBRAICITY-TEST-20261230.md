# Patrick's reciprocal-polynomial idea — exact test on the degree-114 Fermat profile model

Date: Dec 30, 2026 (America/Whitehorse). Lab: WST Hodge lab. Relay: Hugh, for Patrick Kelava.
Instrument: `results/recip114-test-20261230.py` (Python standard library only, exact
integer and rational arithmetic, Bareiss elimination; sha256
`7869c78c85cac5cae1d1dc8dbd4e9c220ae0ec68e2769e6acde98b3d9def3ef4`), run through the
fleet dispatcher on prod3 and on vm1. Witness data:
`witnesses/patrick-reciprocal-test-20261230.json`.

## 1. What Patrick proposed, formalized

Patrick's message (relayed by Hugh, Dec 30, 2026, 8:27 PM) proposes turning a
polynomial upside down: one polynomial evaluated in backwards order, one divided
by the polynomial curve so it gets normalized, the part at the asymptote printed
first on the curve; if those are not algebraic, then the inverse relation may be;
the difference gets too small to evaluate; and a solution other than 1/P(t) that
truncates things, including the roots, quite a bit might be sufficient. This
formalizes into three precise readings:

- **Reading (a), the reciprocal polynomial.** P*(t) = t^deg P · P(1/t): the
  coefficients of P in reverse order; the roots of P* are the inverses of the
  roots of P.
- **Reading (b), the normalized reciprocal at infinity.** The Laurent expansion
  of 1/P(t) at infinity, whose leading part is exactly the reversed polynomial's
  data: "the part at the asymptote printed first" is the top-degree end of P
  read backwards.
- **Reading (c), truncation.** Work with the reciprocal data modulo t^k,
  discarding tails and lower-order terms, as a sufficient statistic.

The rigorous home of the "upside-down" operation in our live machinery is
apolarity / socle duality: for a homogeneous F, the Jacobian ring is Gorenstein
and the socle pairing identifies the degree-k piece with the degree-(socle−k)
piece. That is the same duality the scroll lane uses to recover representatives
(there the socle degree is 12; for the degree-114 Fermat hypersurface in six
variables it is 6·112 = 672). On Fermat character data the corresponding
involution is the complement map on residues, a ↦ −a mod 114.

## 2. The sub-claim settled by proof before any computation (holds with correction)

In the verified degree-114 profile model, a profile is the signed count vector
v_j = #(residue j) − #(residue 114−j) over the 56 residue pairs (j = 1..56).
Under the complement involution a ↦ −a, every word's profile maps to exactly −v:
the involution acts on the profile space as minus the identity. Three
consequences follow by linearity alone, with no computation required. First, the
separating functional λ is anti-invariant: λ(−v) = −λ(v). Second, complementation
preserves both the 38-dimensional Hodge kernel and the rank-37 divisor-generated
span, because both are linear subspaces and negation maps each to itself. Third —
and this is the sharp form of Patrick's "if those aren't algebraic then the
inverse relation may be" — complementation can never produce an
exceptional-direction vector out of a divisor-generated one: if λ(v) = 0 then
λ(−v) = 0. So under the rigorous socle/complement reading, the reciprocal move
is already built into the profile construction (the signed profile is precisely
the quotient by this involution, taken with sign), and it provably does not
reach the exceptional direction.

On Patrick's "difference gets too small to evaluate" concern (holds with
correction): that is a floating-point concern. In the exact rational and integer
arithmetic our instruments use, differences are exact at every size, so the
objection does not apply to this test at all. It would apply to any float-based
pipeline, which is one more reason the exact lane is the right instrument here.

## 3. The model, re-verified before testing

The test script rebuilds the verified model from scratch, following the
construction of `results/fermat114-ourcheck-20261230.py`, and asserts every
headline number before testing anything. All assertions passed on both runs.
The Stickelberger matrix is 18×56 of rank 18, and its recorded 18×18 minor has
determinant −875436994937929381035253426973210245595136, digit for digit as in the
verified receipt. The Hodge kernel has dimension 38. There are exactly 1,799
Hodge quadruple multisets, and their profiles span rank 37. The separating
functional λ derived by the script agrees entry for entry with the verified
certificate λ; it is supported on coordinates 1–39 (it vanishes at coordinates
19 and 38 within that range, and at every coordinate from 40 to 56). The
certificate's 37×37 quadruple minor and its 38×38 quadruple-plus-β minor both
have determinant exactly 2, so the exceptional quotient has dimension 1. There
are exactly 43,677 Hodge sextuple multisets, their profiles span rank 38, and
exactly 108 of them are exceptional, with λ-values +2 on 54 and −2 on 54,
forming three unit orbits of 36 whose representatives are (1, 7, 78, 79, 86,
91), (1, 13, 43, 72, 103, 110), and (1, 13, 43, 80, 102, 103), all primitive.

The computation ran twice through the fleet dispatcher, once on prod3 (job
`wst-python-1c2fa28f15b4d75b9bde`, exit code 0) and once on vm1 (job
`wst-python-45c8524cd1fb122a9aed`, exit code 0), and the two runs produced
byte-identical output logs (sha256
`1ec45427548741737a725037e73cd061bc7048b8a036f1afd2a0804fed45ebba` on both
nodes), so every number below is cross-node verified, not single-run.

## 4. T2 — the literal reversal J: not an operation of this model

Reading (b)'s "backwards order" made literal is the coordinate reversal J on
profiles, (Jv)_j = v_{57−j}, which is *not* the socle involution of §2. The
computation decides it completely, and the answer is negative in every part:

- J does **not** preserve the Hodge kernel: a reversed Hodge profile is in
  general not a Hodge profile at all.
- J does **not** preserve the divisor-generated span.
- λ∘J is **not** proportional to λ on the kernel: it is neither λ nor −λ there.
- Because J preserves neither the kernel nor the span, it does not act on the
  exceptional quotient (kernel modulo span) at all, so it cannot move a
  divisor-generated class into the exceptional direction within the model.
  Evaluated anyway, 98 of the 1,799 reversed divisor-generated profiles pair
  nontrivially with λ (the values are ±1 through ±7: 49 positive and 49
  negative), but those reversed vectors lie outside the Hodge kernel, so they
  are not exceptional Hodge classes and nothing is constructed by them. For
  scale, 8,026 of the 43,677 sextuple profiles acquire a nonzero λ-value under
  reversal, against only 108 that have one before reversal — reversal mostly
  manufactures nonzero readings on vectors that have left the model's Hodge
  space entirely.

## 5. T3 — the dihedral reflections ρ_c: exactly two descend, and only one is a symmetry

For each c in 0..113, the reflection ρ_c sends a residue a to c − a mod 114.
The first question is whether ρ_c descends to profiles at all — whether the
profile of a reflected word is determined by the profile of the word. Exactly
two reflections descend:

- **c = 0**, the complement map a ↦ −a. Its induced profile map is minus the
  identity, it preserves the kernel and the span, it sends λ to −λ, and it maps
  every one of the 43,677 Hodge sextuples to a Hodge sextuple. This is the
  §2 sub-claim, confirmed computationally end to end.
- **c = 57**, the reflection a ↦ 57 − a. It descends to a genuine coordinate
  permutation of the profile space (a permutation matrix, one +1 in each row
  and column), and the induced map agrees with the direct computation on all
  43,677 Hodge sextuples. But it preserves neither the kernel nor the span, and
  λ composed with it is not a scalar multiple of λ on the kernel. On the Hodge
  words themselves it is also only a partial symmetry: 32,908 of the 43,677
  images are Hodge words of the model, 10,769 are not Hodge words at all, and
  5,205 of the images contain residue 0, which the model's words never use.

The other 112 reflections do not descend to profile maps at all: two words with
the same profile can reflect to words with different profiles, so no
profile-level reflection operation exists for them. On Hodge words they are
worse still — for 108 of the 114 values of c, *no* reflected Hodge sextuple is
again a Hodge word of the model. (The two partial exceptions beyond c = 0 and
c = 57 are c = 38 and c = 76, each with 1,668 Hodge images, and c = 19 and
c = 95, each with 108; none of the four descends to profiles, so these are
word-level accidents, not operations.)

## 6. T4 — truncation: sufficient, but only at high order

Patrick's truncation question — whether a truncated profile already determines
the exceptional direction — is decidable exactly: a set of coordinates
determines λ's value on the kernel if and only if λ lies in the span of the
Stickelberger rows together with those coordinate functionals. The computation
gives sharp thresholds in both orientations:

- **Front order** (coordinates 1..k): the smallest sufficient k is **39**. The
  first 39 coordinates determine λ on the kernel, and the first 38 do not. It is
  worth noting that 39 is exactly the extent of λ's own support, yet all 39
  coordinates are needed — including coordinates 19 and 38, where λ itself is
  zero — because determination is modulo the Stickelberger relations, not a
  matter of reading off λ's support.
- **Asymptote-first order** (the last k coordinates, k counting back from
  coordinate 56): the smallest sufficient k is **41**, i.e. coordinates 16–56.
  The last 40 coordinates do not suffice.

So a truncation *can* be a sufficient statistic for the exceptional direction,
exactly as Patrick hoped — but only at these high orders. No truncation at any
smaller order in either orientation suffices, and the asymptote-first
orientation Patrick favoured is the worse of the two, needing 41 of the 56
coordinates against the front order's 39.

## 7. Claim-ledger verdicts

- **Reading (a) — the reciprocal polynomial, in its rigorous socle/complement
  form: HOLDS WITH CORRECTION.** The reciprocal move is real, but it is the
  complement involution, which the signed-profile construction already quotients
  by; it acts on the exceptional quotient as negation and provably cannot
  produce an exceptional-direction vector from a divisor-generated one. It is a
  symmetry of the model, not a new route into the exceptional direction.
- **Reading (b) — the literal backwards reading / normalized reciprocal as an
  operation producing algebraicity: REFUTED on this model.** The reversal J
  preserves neither the Hodge kernel nor the divisor span and does not act on
  the exceptional quotient; of all 114 dihedral reflections only c = 0 and
  c = 57 descend to profile maps at all, and c = 57 preserves neither subspace
  and does not fix λ up to sign. The inverse relation, in every precise form we
  could give it, does not reach the exceptional direction.
- **Reading (c) — truncation as a sufficient statistic: HOLDS WITH
  CORRECTION.** Sufficiency holds, but only at order 39 in front order and
  order 41 in asymptote-first order; no smaller truncation in either
  orientation determines the exceptional direction. "Truncates quite a bit"
  is, on this model, 39 (or 41) of 56 coordinates — a real but modest saving,
  not a dramatic one.
- **The "too small to evaluate" concern: HOLDS WITH CORRECTION.** It is a
  floating-point concern and does not arise in exact arithmetic; every number
  in this record is an exact integer or rational, reproduced byte-identically
  on two machines.

## 8. Scope, stated honestly

Everything above is profile-level evidence on the signed residue-profile model.
It bears on the divisor-correspondence obligation recorded in
`HodgeDivisorExtraction.lean` as `lifts_target_hodge` — whether an actual
divisor correspondence exists with nonzero projection onto the exceptional
direction — but it is not that correspondence, and no outcome of these tests,
positive or negative, produces one or rules one out geometrically. The negative
results say something real and narrower: the reciprocal/reversal moves, in
every precise form tested, do not manufacture exceptional-direction vectors
inside the profile model, so if Patrick's algebraicity hope is to be realized
it will have to come from geometry the profile model does not see, not from
reordering the profile data. Nothing in this record discharges any Hodge
obligation or any of the 92 frontier leaves, and the general Hodge conjecture
remains open.

## 9. Run record and defects encountered (for the lab's bookkeeping)

The script was first staged into the fleet-visible corpus area and dispatched
by path (jobs `wst-python-7034a3d05c1a25831e32` on prod3 and
`wst-python-1d816360d8d7973d2904` on vm1); both failed with exit code 2 because
the fleet corpus volume is a pinned snapshot, not a live view of the tree
directory, so the newly staged file was absent inside the pods. The computation
was then delivered through the dispatcher's own argv channel (gzip + base64
payload, 6,320 characters, inside the 8,192-character argv bound) under fresh
invocation ids. The first payload version (jobs
`wst-python-7389778a0fd9017aeab8` and `wst-python-b0a44685ba9f949f7212`) crashed
in the truncation test on both nodes with the identical Bareiss exact-division
assertion failure on the augmented coordinate matrices; the ranking step was
replaced by exact rational row-reduction and the corrected version (sha256
above) passed on both nodes as recorded in §3. No result in this document comes
from either failed version.
