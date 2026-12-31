# LTS W4 — Attack on the P2 candidate bound

Work identity: `collatz-lts-w4-candidate-bound-20261231`. Date: 2026-12-31.
Status: **the candidate bound is not proved in general** — P2 remains open.
What this run did prove, compute, and refute is recorded below with exact
scope. Nothing computational is presented as proof. Under Hugh's
automatic-posting authorization (Dec 30, 2026, 11:57 PM) a proof of the
bound at the qualified bar would be a submission candidate for the desk
step `…R1.H1.R1.H2`; the desk is paused, and this run's output does not
reach that bar, so nothing is posted and nothing is marked
submission-ready. The proved components are landed as lemmas with their
exact scope; the point where the proof resists is named as a typed
obstruction in §6.

## 1. The statement, exactly as the lab's records define it

Let $n \ge 3$ be an odd start and $x_{j+1} = (3x_j+1)/2^{a_{j+1}}$ its
accelerated orbit, $a_{j+1} = v_2(3x_j+1)$. Write $A_j = a_1 + \dots + a_j$,
$D_j = 2^{A_j}$, $P_j = 3^j$, and
$S_k = \sum_{j=0}^{k-1} 3^{k-1-j} 2^{A_j}$, so that the closed form
$D_k x_k = P_k x_0 + S_k$ holds (the lab's `closed_form`, Lean-proved in
`lean-modular/CollatzModular/CoreArith.lean`). The **first crossing** of the
start is the least $k$ with $D_k > P_k$; the **crossing word** is
$w = (a_1,\dots,a_k)$. Every abstract word is realized by a single residue
class of odd starts modulo $2^{A_k+1}$ (the exact parameterization of
`docs/P2_ENDPOINT_DISPLACEMENT_DUAL.md`), and $Rg(w)$ denotes the least
**genuine** realizer of $w$: the least realizer $> 1$ (the trivial realizer
$1$ of the word $(2)$ is excluded — run 894's recorded constraint on the
statement). With $D = D_k$, $P = P_k$, $E = D - P > 0$, $S = S_k$, the
candidate bound (run 804 form) is

$$N := Rg\cdot E - S \;\ge\; E,
\qquad\text{equivalently}\qquad (Rg-1)\cdot E \;\ge\; S,
\qquad\text{equivalently}\qquad Rg > U_Q := S/E .$$

The least realizer has the residue form $Rg \equiv (D-S)P^{-1} \pmod{2D}$
(the lab's J1, Lean 069 form), advanced by $2D$ when the residue is $1$.

## 2. What is proved

All proofs below are complete. Items marked **[Lean]** are formalized in
`lean-modular/CollatzModular/CandidateBoundW4.lean` (new this run),
compiled and axiom-audited on prod3 — receipts in §7.

**Lemma 1 (factorization; the bound is descent at the least realizer)
[Lean W4.1, W4.2].** Let $m$ be the crossing value of the start $Rg$, so
$Dm = P\cdot Rg + S$ by the closed form. Then
$$N = Rg\cdot E - S = D\,(Rg - m).$$
Consequently, since $D > E \ge 1$: $N \ge E$ if and only if $m < Rg$. The
candidate bound is therefore *exactly* the statement that the least
genuine realizer of every first-crossing word descends at its crossing —
it carries no content beyond descent at $Rg$, and any proof of the bound
is a proof of that descent statement. The skeleton's "full $(D-P)$-sized
slack quantum" framing is, given $D \mid N$, automatic: descent at $Rg$
already gives $N \ge D > E$.

**Lemma 2 (quantization — gap G1 closed, in conditional form) [Lean
W4.3–W4.5, W4.7, W4.8].** Suppose the least realizer descends. Both $Rg$
and $m$ are odd, so the drop $Rg - m$ is even, and Lemma 1 gives
$$2^{A_k+1} \;\mid\; N, \qquad\text{i.e.}\qquad v_2(N) \ge A_k + 1.$$
This identifies the exact modulus the skeleton's G1 asked for:
$m(k, w) = 2^{A_k+1}$ divides $N$ for every crossing word whose least
realizer descends. For depth $k \ge 2$ one has $A_k \ge 4$ (because
$2^{A_k} > 3^k \ge 9 > 8$), so descent gives $v_2(N) \ge 6$ whenever
$A_k \ge 5$. The single remaining case $A_k = 4$ forces $k = 2$ and forces
the word to be $(1,3)$ (the prefix exponent is pinned to $1$ by
non-crossing at depth $1$, the second exponent is then $3$); its least
realizer is $19$, with crossing value $11$, drop $8$, and $N = 128$, so
$v_2(N) = 7 \ge 6$ there as well. **Conclusion: descent at depth $k \ge 2$
implies $v_2(N) \ge 6$, with equality only for $A_k = 5$ and drop $2$
(e.g. the word $(1,4)$ at $Rg = 3$, $N = 64$).** This matches and explains
the run-894 histogram (minimum $v_2(N) = 6$ on $k \ge 2$ classes), and the
run-894 correction stands: at $k = 1$ the minimum is $v_2(N) = 3$, not $6$.

**Theorem 3 (depth $k = 1$ is complete) [Lean W4.6].** Let $r > 1$ be odd
with first crossing at depth $1$: $D = 2^{a_1} > 3$, so $a_1 \ge 2$ and
$D \ge 4$; $S_1 = 1$; the closed form gives $D \cdot x_1 = 3r + 1 < 4r \le
D r$, hence $x_1 < r$: every genuine $k=1$ crossing descends, the candidate
bound holds, and moreover $N = D(r - x_1) \ge 2^{a_1+1} \ge 8$. The constant
$8$ is sharp: it is attained at $r = 9$, word $(2)$, $x_1 = 7$, $N = 8$ —
exactly run 894's recorded $k=1$ minimum.

**Lemma 4 (prefix monotonicity).** If $w'$ is a prefix of the word $w$,
then $Rg(w) \ge Rg(w')$: the realizers of $w$ form a single residue class
modulo $2^{A_k+1}$ contained in the realizer class of $w'$, and the least
positive residue of the smaller class is a lower bound for every member of
the larger one. (From the exact parameterization in
`docs/P2_ENDPOINT_DISPLACEMENT_DUAL.md`.)

**Lemma 5 (the displacement gates — gap G3's bulk case made rigorous).**
For a realizer $n$ of $w$ with endpoint $m$, write $t = (m-n)/2 \in
\mathbb{Z}$ (the *displacement*). The closed form rearranges to
$S = E n + 2 D t$. Let $t_0 \in [0, E)$ be the least residue of
$S(2D)^{-1} \bmod E$ (with $t_0 = 0$ if $E = 1$) and $h = \gcd(S, E)$.

(i) Every realizer's displacement satisfies $t \equiv t_0 \pmod E$ and
$h \mid t$ (because $\gcd(2D, E) = 1$ and $h \mid S$, $h \mid E$).

(ii) Any positive displacement obeys $t \le H := \lfloor (k-1)/6 \rfloor$:
indeed $2Dt < S$ (as $En > 0$), and $S \le k \cdot 3^{k-1}$ because every
proper prefix is non-crossing, $2^{A_j} \le 3^j$, so each of the $k$
summands of $S$ is at most $3^{k-1}$; hence $t < k\cdot 3^{k-1}/(2D) <
k/6$.

(iii) **$t_0$-gate:** if $t_0 > H$ then $Rg$ descends. For $t(Rg) \equiv
t_0 \pmod E$; if $t(Rg) \ge t_0$ then $t(Rg)$ is a positive displacement
exceeding $H$, contradicting (ii); otherwise $t(Rg) \le t_0 - E < 0$.

(iv) **$h$-gate:** if $H < h < E$ then $Rg$ descends. Otherwise
$t(Rg) \in [0, H]$ by (ii) applied contrapositively with (iii)'s case
split, and $h \mid t(Rg)$ with $t(Rg) \le H < h$ forces $t(Rg) = 0$, i.e.
$S = E \cdot Rg$, i.e. $E \mid S$, contradicting $h < E$.

This is the dual document's gcd gate restated at the least realizer, with
the $t_0$-gate made explicit; the proof is complete as written. It is a
paper proof — it is **not** yet formalized in Lean (the formalization gap
is named in §6).

**Corollary of Lemma 5 (the residual is thin and explicit).** If neither
gate fires and $E > H$, then non-descent at $Rg$ would force
$t(Rg) = t_0$ exactly, i.e. $Rg$ would have to equal the specific realizer
$n(t_0) = (S - 2Dt_0)/E$; and that in turn is possible only when
$3 \le n(t_0) \le 2D + 1$ (a larger $n(t_0)$ admits the smaller realizer
at displacement $t_0 + E$). So a counterexample to the candidate bound
must be a word with $t_0 \le H$, $h$-gate silent, and $n(t_0)$ in that
narrow window. §4 measures this class directly.

## 3. What is refuted (routes pruned, recorded so they are not retried)

**Prefix separation is false as a universal lemma.** Run 670 measured
$r_{k-1} > U_Q(w)$ on all 106 genuine merge classes (minimum ratio
$1.7472$), suggesting the route "bound follows from Lemma 4 plus prefix
separation". The abstract enumeration of §4 refutes the universal form:
at the word $w = (1,2,1,1,1,1,2,2,1,2,1,1,2,1,1,1,6)$ ($k = 17$, $A = 27$,
$E = 5{,}077{,}565$, $Rg = 142{,}606{,}363$) the prefix least realizer
satisfies $r_{k-1} \cdot E / S = 137094255/246146159 \approx 0.557 < 1$.
Prefix separation holds on the starts-population in range (§4: minimum
$351/287 \approx 1.223$) but fails in the full word population, so it
cannot carry a proof. This complements run 719's refutation of the
modulus-scale lower bound on $Rg$ for residual prefixes: small-realizer
and prefix mechanisms do not close the bound either. The gates of Lemma 5
are the mechanism that survives contact with the full population.

## 4. Computational evidence (exact arithmetic; verification, not proof)

Script: `tools/w4_sweep_20261231.py` (sha256 `438924c2…`, §7). Every word
below was processed with exact integer arithmetic; every least realizer
was computed by the residue form and **verified by simulating its orbit**
and checking the word, the endpoint, and the identity $N = D\cdot(Rg - m)$
— a failure of any check raises an error rather than recording a pass.

**(a) Abstract first-crossing words, complete to depth 18.** All
$5{,}830{,}290$ abstract first-crossing words of length $k \le 18$ whose
final exponent exceeds the minimal crossing exponent
$\lfloor \log_2 3^k \rfloor + 1$ by at most $4$ (the overshoot cap covers
the convergent band and moderate overshoot; deeper overshoot only
increases $E/P$). Computed independently on prod3 and vm1; the two
summary files are byte-identical (sha256 `ac23ce98…`). Results:

- Violations of the candidate bound: **0**.
- Minimum $N/E = 64/23 \approx 2.7826$, at the word $(1,4)$, $Rg = 3$ —
  the run-804/run-894 argmin, now confirmed over the complete abstract
  population to depth 18 rather than over starts.
- Minimum margin $Rg/U_Q = Rg \cdot E/S = 329/73 \approx 4.507$, at
  $(1,1,2,3)$, $Rg = 7$.
- Minimum $v_2(N)$: $3$ at $k = 1$ (word $(2)$, $N = 8$); $6$ at $k \ge 2$
  (word $(1,4)$, $N = 64$) — exactly the Lemma 2 prediction.
- Gate coverage (Lemma 5): the $t_0$-gate fires for $5{,}830{,}289$ of
  $5{,}830{,}290$ words; the $h$-gate is not needed once in this range.
  The **unique residual word is $(2)$** ($E = 1$, $t_0 = 0 = H$, $h = E$),
  which is a $k=1$ word and is discharged by Theorem 3. The core class of
  §2's corollary is **empty** in this range. In other words: within the
  enumerated population, every word's descent at its least realizer is
  explained by a proved mechanism (the $t_0$-gate, or Theorem 3) — this is
  a finite verification of that statement, not a proof for all words.

**(b) Starts sweep, $20\times$ beyond run 894.** All odd starts
$3 \le n \le 20{,}000{,}001$ (vm1; run 894 covered $n \le 999{,}999$):
$503{,}538$ distinct first-crossing words, every one cross-checked against
the residue-form realizer (the sweep's first sighting of each word equals
the residue-form $Rg$ in all $503{,}538$ cases — an independent check of
J1 at scale). Results (summary sha256 `404ca1ed…`):

- Violations: **0**. Minimum $N/E = 64/23$ at $(1,4)$, as in (a).
- Minimum margin $Rg \cdot E/S = 84244659018371145/48215861999407177
  \approx 1.7472395084$, attained at the word of length $34$ realized by
  $Rg = 63$ — this is exactly the lab's $(63, 34)$ binding class of runs
  670/738, independently reproduced: among all starts in range, the
  tightest approach to the bound is that class, with margin $\approx
  1.747$, still comfortably above $1$.
- Minimum $v_2(N)$: $3$ ($k=1$) and $6$ ($k \ge 2$), as in (a). Gate
  coverage identical in shape: $t_0$-gate $503{,}537$ of $503{,}538$,
  unique residual $(2)$, core empty.

**(c) The convergent tail is the safest region, not the dangerous one.**
For every depth $k \le 200$ whose minimal crossing exponent gives
$E/P < 0.06$ (sixteen depths: $5, 17, 29, 41, 58, 70, 82, 94, 111, 123,
135, 147, 164, 176, 188, 200$), up to $798$ words per depth were sampled
at the minimal crossing exponent (deterministic extremal shapes plus
randomized non-crossing prefixes), $11{,}775$ words in total, all
orbit-verified (prod3; summary sha256 `9d84ebc6…`). Violations: **0**;
residual/core: **0**. The sampled minimum margin grows explosively with
depth — $9.92$ at $k = 5$, $956$ at $k = 17$, $2.1 \times 10^7$ at
$k = 29$, $1.3 \times 10^{14}$ at $k = 41$, $7.6 \times 10^{39}$ at
$k = 94$, $2.8 \times 10^{88}$ at $k = 200$. The skeleton's G2 framing
expected the extremal tail (small $(D-P)/P$) to be where the bound is
tightest; the evidence says the opposite — for typical and sampled
extremal-shape words the margin grows with depth, and the binding
constraints on the bound are the small-depth words ($(1,4)$ for $N/E$)
and the $(63,34)$ class (for the margin). Any proof must still cover the
tail uniformly, but it need not fear it: a failure there would require
the least residue of $(D-S)P^{-1} \bmod 2D$ to land in an interval of
relative size $\sim U_Q / 2D$, which the sampled depths show shrinking
super-exponentially.

## 5. The Lean module

`lean-modular/CollatzModular/CandidateBoundW4.lean` (sha256 `b8d1d62b…`),
core-only Lean (no Mathlib), importing the lab's `CollatzModular.CoreArith`.
It proves: the margin factorization and the bound⟺descent equivalence over
ℤ (W4.1, W4.2); the quantization $2^{A+1} \mid D(r - m)$ under descent
(W4.3); $A \ge 4$ at crossings of depth $\ge 2$ (W4.4); the uniform
$2^6$-divisibility for $A \ge 5$ (W4.5); the complete $k = 1$ theorem with
the sharp constant $8$ (W4.6); the uniqueness of the $A = 4$ word $(1,3)$
(W4.7); and the two binding instances $(1,4)$@$(3)$ and $(1,3)$@$(19)$ by
kernel computation (W4.8). Compile and audit receipts are in §7. The
module is registered in the library root `CollatzModular.lean`.

## 6. The typed obstruction

**OBSTRUCTION W4-G2-CORE (the proof's resistance point).** By §2, the
candidate bound is equivalent to descent at the least realizer, and by
Lemma 5 and its corollary a counterexample must lie in the *core* class:
words with $t_0 \le \lfloor (k-1)/6 \rfloor$, $h$-gate silent, $E > H$,
and $3 \le n(t_0) \le 2D + 1$ — equivalently, words for which the least
positive solution of $Rg \cdot P \equiv D - S \pmod{2D}$ is at most $U_Q =
S/E$ *despite* the displacement class $t \equiv t_0 \pmod E$ having no
small nonnegative representative forced by the gates. The missing
ingredient is a **short-vector lower bound for the specific residue**:
a proof that for first-crossing words, the least residue of
$(D - S) P^{-1} \bmod 2D$ exceeds $S / E$, using the word's prefix
structure (the only data not yet used by any proved lemma: the gates use
only $S \bmod E$ and $\gcd(S, E)$; the factorization uses only the closed
form). The core class is empty in every population computed this run
(depth $\le 18$ abstract-complete; starts to $2 \times 10^7$; sampled tail
to depth $200$), so the obstruction is a uniform statement about a class
with no known members — the same shape as the lab's P2 problem itself,
now with the search space for a counterexample narrowed to an explicit,
per-word decidable condition. Any future counterexample hunt should
enumerate core words directly (the condition is checkable per word in
polynomial time) rather than sweeping starts.

**OBSTRUCTION W4-FORM-GATE (formalization gap, secondary).** Lemma 5 is
proved on paper but not in Lean: its statement needs the displacement
residue $t_0 = S(2D)^{-1} \bmod E$ and the prefix bound $S \le k\cdot
3^{k-1}$ in the lab's `cumAOf/SsumOf` prefix vocabulary. Closing this gap
is mechanical formalization work, not new mathematics; it is the cheapest
next formal step.

**Non-obstructions, for the record.** G1 is closed (Lemma 2). G3's bulk
case is closed (Lemma 5). The $k=1$ case is closed (Theorem 3). The
convergent tail shows no tightness (§4c). Prefix separation and
modulus-scale realizer bounds are refuted as proof routes (§3, run 719).

## 7. Receipts

- Sweep script: `tools/w4_sweep_20261231.py`, sha256
  `438924c21c954a8465cfa109a8d60f510255a692f129713761212db6466b9df5`
  (16,356 bytes, in tree).
- Words sweep (prod3 + vm1, byte-identical): summary sha256
  `ac23ce9825df956b7ddd99660b2cb2132bd6ef1788512098a3a699e6eea6aa6f`;
  $5{,}830{,}290$ words, $0$ violations. Shard counts: root ($k \le 3$)
  $20$; $(1,1,1)$: $3{,}670{,}530$; $(1,1,2)$: $1{,}079{,}870$;
  $(1,2,1)$: $1{,}079{,}870$. Full summaries:
  `data/w4-20261231/words-merged.json`, `data/w4-20261231/starts.json`,
  `data/w4-20261231/tail.json`.
- Starts sweep (vm1): summary sha256
  `404ca1eda3f13e4df128670acc9c048c3033792c8fba097089071df0a0adccee`;
  $503{,}538$ distinct words from odd starts $\le 20{,}000{,}001$,
  $0$ violations.
- Tail sampling (prod3): summary sha256
  `9d84ebc6d012344198dc95e4861b2ad82b6ace86f99e865fe5acf03864fdfa90`;
  $11{,}775$ words, $0$ violations.
- Lean: module `lean-modular/CollatzModular/CandidateBoundW4.lean`,
  sha256 `b8d1d62bf04baccbb27b9dd1f9b80281e125fc150c34f721e51ea88c9dab1e16`;
  compiled on prod3 in the `wst-lean:v4.35.0` podman image against the
  lab's `CoreArith` (tree sha256
  `d602db6aca17726bb264463ce652dba3bdf4c301072888754277456499a90694`):
  `CoreArith` rc 0 (25.4 s), `CandidateBoundW4` rc 0 (89.8 s, empty error
  log), appended-copy axiom audit rc 0 (129.2 s) — every one of the twelve
  W4 declarations depends only on `[propext, Quot.sound]` or fewer
  (`w4_pow_ge_one` and `w4_mul_mono_left` on no axioms at all);
  **sorryAx is absent from every declaration**, and no proof uses
  `native_decide` (the two instances close by kernel `rfl`/`decide`).
  Full audit output: `data/w4-20261231/lean-results.json`.
- This document: `docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md`.

## 8. Standing-queue note

Per the Collatz lab's programme records, the next unclaimed W-series item
after W4 is W5's finite probe family (the eight directed prefix windows);
W4's own follow-on — the Lean formalization of Lemma 5 (W4-FORM-GATE) and
a core-word enumeration to greater depth — is recorded here as available
work under this same work identity's obstruction section, not as a new
claim on the queue.
