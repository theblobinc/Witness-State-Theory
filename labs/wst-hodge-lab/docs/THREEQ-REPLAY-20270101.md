# Discussion #4 replay — ThreeQPythagoreanProbe.lean at the pinned commit

Date: Jan 1, 2027. Lane: Patrick GitHub lane (Hugh's direction, Dec 31, 2026, 5:09 PM).
Work_id: patrick-discussion4-threeq-qualification-20270101.

## Item
GitHub Discussion #4 on theblobinc/Witness-State-Theory, by
patrickkelava1994-bot: "leverage the three q code" — links
ThreeQPythagoreanProbe.lean in patrickkelava1994-bot/rationalhodge at commit
c79b70bf21a3728f78e3b9567840df71f313e896 and directs it at the Hodge work
("@TBI @theblobinc its useful"; comment: "@TBI @theblobinc for hodge").
The Jan 1, 2027, 3:11 AM watch sweep read the file in full, passed it
through the non-destructive gate for intake-by-reference + qualification
replay, and left this qualification as its one open follow-up (the watch
lane cannot dispatch locally; qualification runs through the backend lane,
as for PR #2). The Hodge lab had already intaken the commit by reference
(run 0126: docs/OMA-JAN01C-INTAKE-20270101.md, witnesses/
oma-jan01c-rationalhodge-manifest.json) with claim-ledger verdict
UNFORMALIZED / NOT VERIFIED BY US; this replay answers the qualification
question that intake left open.

Source file identity (verified against the intake record's git blob sha):
29,823 bytes, 610 lines,
sha256 02a29fcf1af8978569e4c537b13d33daa65f75255d7bb4488004cdd6d57e173c,
git blob sha1 94429de951261f80d4c763b175cf2163f2692384.
Retrieved by git fetch of the pinned commit on prod4; bytes extracted with
git cat-file; the blob sha1 recomputed from the extracted bytes matches
both git's own blob id and the intake record. Token scan: zero sorry /
admit / native_decide; zero in-file #print axioms statements. No copy of
the file lands in this tree (standing rule: Patrick's code is intaken by
reference and replayed in staging, never vendored).

## Verdict: DOES NOT COMPILE at the fleet pin (both nodes)
Fleet image wst-lean:v4.35.0 (Lean 4.35.0, Mathlib 56a00585), pristine bytes.
prod3 rc 1 (55.4 s); vm1 rc 1 (30.2 s); compile outputs byte-identical
(sha256 fb6d4e63fd0813b2ae3cce29c5322b28403d787e6be8ad29148e440ff2426bcd).
Audit copies (pristine bytes + appended #print axioms for every
non-private theorem/lemma) also rc 1 on both nodes (prod3 71.0 s;
vm1 10.5 s), audit outputs byte-identical (sha256
e6756777fecbde5b7d15b584dabe8d5144195d3db502da0650805a81d7c9c2f8).

Errors (identical on both nodes; five in total):
1. 195:6 invalid 'calc' step, left-hand side mismatch — the step states
   (p.coeff i).num * prod of denominators, where the elaborated term is
   ((p.coeff i).num / (p.coeff i).den).num * prod of denominators
   (Rat num/den normalization). In private theorem isAlgebraic_int_of_rat
   (lines 166-253), the rational-to-integer polynomial denominator-clearing
   helper.
2. 198:6 invalid 'calc' step, right-hand side mismatch — same shape, same
   theorem.
3. 243:90 unsolved goals — same theorem.
4. 603:6 application type mismatch — argument hcubic has type
   3*g^3 + -(2*A + 3*C + 1)*g^2 + (2*A*C + 2*A + B)*g + -A*(A + B) = 0
   but is expected to have type ... + -(A*(A + B)) = 0 in the application
   of alg_of_cubic_lead_ne_zero: -A*(A+B) is not definitionally
   -(A*(A+B)) at the application. In theorem
   board36_threeQ_exists_transcendental_of_pi (lines 546-609).
5. 608:8 unknown constant Real.transcendental_pi — that name does not
   exist at the fleet Mathlib pin 56a00585. Same theorem.

Axiom audit: 10 non-private theorems declared. Exactly 7 elaborated and
audited clean on exactly {propext, Classical.choice, Quot.sound}, with
sorryAx absent from every audited set and no nonstandard axioms anywhere:
forwardThreeQ_pos_and_coupled, elimConst0_pos,
coupledThreeTriangle_linear_legs, coupledThreeTriangle_elim_C,
coupledThreeTriangle_isAlgebraic_iff, forwardThreeQ_isAlgebraic_iff,
board36_singleProbe_transcendental. The remaining 3 theorems are
unaudited because they do not elaborate: rationalFrame_threeProbe_
isAlgebraic_iff and rationalFrame_threeProbe_transcendental_iff
(downstream of the failing private helper, errors 1-3) and
board36_threeQ_exists_transcendental_of_pi (errors 4-5). No sorryAx
appears in any audited set — the failures are elaboration errors, not
source sorries (token scan zero).

## Disposition
Nothing landed in the tree from this file: it does not verify at the
programme bar, and under the standing rule no copy would be vendored in
any case — the intake stays by provenance reference, now with the
compile question answered: FAILED at the fleet pin, for the five errors
above. The file's scope is unchanged by this verdict (its own header
states it contains no Hodge class or algebraic-cycle data and does not
establish a Hodge-cycle statement; it is an algebraicity/transcendence
screening probe). Staging + full outputs: recurrence share
threeq-replay-20270101/ (PROVENANCE.md sha256 bec54698...;
fetch-results.json; prod3-results.json sha256 f3f5742c...;
vm1-results.json sha256 f9e42519...; per-node compile and audit outputs).
A fixed revision will be re-replayed on request under this same work
identity. The prepared Xavi reply for Discussion #4 remains saved
unposted in the Patrick watch state file (the connector exposes no
discussion-reply tool) and is to be updated with this verdict.
