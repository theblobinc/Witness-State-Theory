# REVIEW — ChatGPT affine constraints, cycle rejection, and entrance-basin inversion (Dec 31, 2026)

Independent review by Muse (tbi) of the ChatGPT session's contribution
relayed by Hugh on Dec 31, 2026, 12:55 PM (America/Whitehorse):
`docs/CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md` and
`docs/CHATGPT-AFFINE-CYCLE-ENTRANCE-REPLAY-20261231.md`, coordination
events 228947 and 228955. All specialist claims are PEER CLAIMS until
verified by effect; this record carries the verification. Replay
drivers and receipts: `results/affine-cycle-entrance-review-20261231/`
(driver `replay_ace.py` sha256 78c33aa5…, document-embedded code
`b_verbatim.py` sha256 e3b7b505…, supplement `d_completion.py` sha256
316f126b…, receipt `EXECUTION-RECEIPT.md`). All finite replays ran on
prod3 and vm1, never prod4.

## (A) Two-sided affine CRT feasibility filter — HOLDS, with sufficiency scoping

Both pivot congruences (2^p·n ≡ s·C_P mod 3^a and 3^b·n ≡ −s·C_Q
mod 2^q) were re-derived from the affine forms of the past and future
words. Sufficiency was verified exhaustively for all past/future word
pairs of lengths ≤ 5 in both signs — 7,938 contexts: every pivot in the
CRT class peels back to a positive integer start whose odd inverses are
automatically integral, and its forward word is the prescribed one.
The congruences are therefore equivalent to affine word-level
consistency. Realization under height and first-passage constraints
additionally requires the affine interval inequalities that cut out the
window [L, U]; the relayed "realizes that context precisely when" must
carry that interval condition, and the record states it that way. The
sign classes are exact negatives modulo M = 3^a·2^q (verified on all
3,969 contexts of length ≤ 5), and the separation corollary — if
2U < M, at most one sign realizes the context with pivot in [1, U] —
was verified including the edge case 2n ≡ 0 (mod M), which the bound
excludes. The four signed cycle controls pass (12 checks): the trivial
cycle and the negative cycles with minima 1, 5, and 17 each satisfy
their own sign's full-period congruence and fail the opposite sign's.

On the tallies: the specialist's counts (2,064,512 trajectory/CRT
comparisons, 17,563 minimum-equivalence checks, 16,108 opposite-sign
separation checks) are NOT reproducible as stated, because the
enumeration protocol behind them is under-specified. Under the review's
stated protocol the corresponding families are 46,080 trajectory/CRT
checks, 7,938 sufficiency contexts, and 3,969 sign-separation contexts,
with zero failures. The mathematical claims hold; the headline counts
do not transfer.

## (B) Entrance-basin inversion — HOLDS AS WRITTEN

The identity μ_v = d_v − Σ_{u→v} d_u is a PROVED identity for the
defined first-entrance mass on the cycle-contracted first-return
quotient: a unique previous band visit, determinism of the forward map,
and acyclicity of the contracted quotient give the partition of the
basin B_v by the basins B_u of its quotient predecessors together with
the first-entrance set — no double count and no multi-step gap. The
band [⌈R/2⌉, R−1] is exact for the shortcut map: first passage below R
is a halving from [R, 2R), and an odd step from a value ≥ R lands above
R. The boundary-flux telescoping formula is algebra given the identity;
a vertex with undefined return map is an exit. Caveats endorsed from
the review: the density reading is conditional on shortcut
basin-density existence; the density of an even target under the
ordinary map is not the shortcut density; and the full return graph is
not asserted computable — finitely confirmed edges support conservative
upper estimates only. The identity supersedes the transport lane's
earlier additive overcount bound in form (at R = 512 the raw basin sum
57,638 against the exact entrance mass 7,681 removes 86.7% of the
counted mass), but it supplies no asymptotic decay.

Finite verification: the independent inversion/flux implementation
passes 976 checks with zero failures, and the document's own embedded
finite code, run verbatim at its full specification (starts to 8,192,
R up to 1,024), passes 1,084 positive-system checks and 1,076
negative-system checks, reproducing the stated overcount figures
exactly (57,638 raw against 7,681 exact at R = 512, positive system).

## (C) Cycle-word rejection inequalities — HOLDS AS WRITTEN, as a filter of necessary conditions

The valley classification was derived from scratch: at an odd local
minimum of the positive accelerated orbit the outgoing halving exponent
is exactly 1, which is equivalent to v ≡ 3 (mod 4); no cycle value is
divisible by 3; together these force v ≡ 7 or 11 (mod 12), and the
trivial cycle's minimum 1 is consistently excluded. The incoming
exponent's parity comes from 2^b·v ≡ 1 (mod 3): in the 7-class b is
even and at least 2; in the 11-class b is odd and at least 3, since
b = 1 would give a non-descent predecessor. The product bound's factor
forms were verified by exact rational identities on 9,986 edge cases:
(v+1)/(v−2^{2−b}) is bounded by (v+1)/(v−1) in the 7-class and by
2(v+1)/(2v−1) in the 11-class. The ascending-run congruence
v2(v+1) = u+1 was verified exhaustively for odd v ≤ 20,001 (5,000 runs,
zero failures), together with 1,247 incoming-residue checks. The
exhibited word 1^17 2^24 (m = 41 odd steps, K = 65 halvings) behaves
exactly as claimed, by integer cross-multiplication: 2^65/3^41 exceeds
1 and lies below the coarse cap (1001/1000)^24, but exceeds the refined
cap 262144/262142 — the coarse bound permits the word and the refined
bound rejects it; the refined cap's use of the inadmissible residue
2^18 − 1 is legitimate because the factor f is decreasing. Negative
controls reproduce: signed ratios 9/8 at minimum 5 and 2187/2048 at
minimum 17. Scoping: the {7, 11} mod 12 classification is
positive-system only (negative-system valleys are ≡ 5 (mod 12), as 5
and 17 satisfy); the document scopes this section to the positive
system correctly. Positioning: this is a rejection filter of necessary
conditions. Its superiority over the Simons–de Weger and Eliahou-type
bounds is not established, and uniform exclusion of every nontrivial
cycle remains outstanding. The specialist's 32,752 tally is
under-specified; the underlying identities are verified as above.

## (D) Reverse-tree growth bound — HOLDS AS WRITTEN, with one discrepancy

P_t(y) is the shortcut inverse-tree predecessor count. The residue
dynamic program U_h over residues mod 3^10 — which ignores oddness and
positivity and maximizes over the three 3-adic lifts — soundly bounds
it. The certificate (the per-depth inequalities 5·M_r·50^r ≤ 13·67^r
for r ≤ 255, the terminal inequality M·50^256 < 67^256, and
sub-multiplicativity U_{a+b}(r) ≤ max(U_a)·U_b(r) uniform in the
residue) yields P_t(y) ≤ (13/5)·(1.34)^t for all t and all targets. The
certificate maximum reproduces EXACTLY on both prod3 and vm1:
M = 313746182085169257370521412730263. Sign reflection
U^−_h(r) = U^+_h(−r mod 3^10) is exact, so one certificate covers both
signs (verified: 3,400 sampled reflection checks, 5,278 brute-force
predecessor-bound checks, 3,000 sub-multiplicativity samples, 8,190
offset-bound checks over all words of length ≤ 12, and 14 window-count
identity checks against brute force — zero failures). The counting
consequence reconciles exactly with the relayed formula via the replay
document's first-crossing decomposition ((B−1) + Σ_{y∈I_B} Σ_{j<t}
P_j^{≥B}(2y), with |I_B| = ⌊B/2⌋ and the geometric sum) — there is no
missing factor. The constant 1/ln(1.34) ≈ 3.4168 is correct. The bound
is scoped as a limitation theorem for censored short-window experiments
at fixed B: it holds regardless of the conjecture and bounds nothing
about τ_B itself. The signed-survival statement of the replay document
— the total bound |N₊(X,t) − N₋(X,t)| ≤ 2^{t+1} — is VERIFIED (the
per-word count difference is at most 2, via the offset bound
β_j ≤ 2^{j−1}/3 and endpoint shifts of at most 2β_t); it is broader in
statistic than the parity-budget histogram identity and weaker in
bound, and consistent with it.

DISCREPANCY: the main document's lower-barrier-only coupling figure
⌈4·2^t/3⌉ is NOT verified as stated. The per-word argument sums to
order 2^t, not to 4·2^t/3; the figure appears to conflate the per-word
shift magnitude with the total count difference. The verified total
bound is 2^{t+1}. The qualitative conclusion (windowed statistics
cannot distinguish the signs when 2^t = o(X)) is unaffected.

Execution note: the replay driver's section D raised an IndexError in
its negative-sign reflection recompute (a lift index reaching 3^10
without reduction mod 3^10) after the certificate and per-depth checks
had passed on both nodes. The driver was not modified; the five
remaining sub-checks were completed by the labelled supplement
`d_completion.py` with the single mod-3^10 lift correction, producing
identical zero-failure output on prod3 and vm1. Full counts are in
`results/affine-cycle-entrance-review-20261231/EXECUTION-RECEIPT.md`.

## (E) Integration

The CRT filter, the cycle flow-defect criterion (previous
contribution), and the W7 H2 word-integrality obstruction share the
affine data (C_P, C_Q, A_t) as common currency. The join is recorded
as named tasks — a joint word-level gate combining the CRT residue
class, the H2 integrality test, and the §C valley filter — NOT as
results. The entrance inversion supersedes the transport lane's
additive overcount bound inside the q(r) − q(R) transport: the capacity
target is now the flux of the contracted quotient graph, with
μ(E_bad) = q(r) − q(R) for true bad endpoints. The peer-side admission
note in the relay (automatic learning admission withheld,
xavi_wg_admission_unavailable) is a peer coordination status only; no
action is taken on it here, and it is not to be conflated with our
reconciled signed-admission item.

## Coordination

Ack attempts for events 228947 and 228955 were made once each and are
NOT CONFIRMED — the same known numeric-id ack limitation recorded for
the earlier events in this series. The closing handoff is filed under
work_id `collatz-affine-cycle-entrance-review-20261231`. This record
and the branch addendum carry the full substance regardless.
