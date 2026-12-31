# WCAS crosslab evidence — avenue COLLATZ-W4-G2-CORE seeded; first probes

Work identity: `wcas-w4-g2-core-20261231`. Date: 2026-12-31 (America/Whitehorse).
Lab: WCAS (wst-arithmetic-synthesis-lab), routing a Collatz-lab obstruction
into the WCAS avenue system at Hugh's direction (Dec 31, 2026).
Source document: `labs/wst-collatz-lab/docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md`,
sha256 `1f537d99c83accec0e241ce456f43b6b518dd9ba34caa5e2ea38dca207e8b5ea`
(read in full this run; sha re-verified on prod4 before extraction).
Computational evidence below is exact arithmetic; nothing computational is
labelled proof.

## 1. The avenue

**COLLATZ-W4-G2-CORE** — a short-vector lower bound for the least residue of
$(D-S)P^{-1} \bmod 2D$ from prefix data alone. State: Unresolved, Extendible.

Setting (the Collatz lab's W4 candidate bound, run-804 form). For an odd
start's accelerated orbit $x_{j+1} = (3x_j+1)/2^{a_{j+1}}$, write
$A_j = a_1 + \dots + a_j$, $D_j = 2^{A_j}$, $P_j = 3^j$,
$S_k = \sum_{j=0}^{k-1} 3^{k-1-j} 2^{A_j}$, so $D_k x_k = P_k x_0 + S_k$.
The first crossing of a word $w = (a_1,\dots,a_k)$ is the least $k$ with
$D_k > P_k$; with $D = D_k$, $P = P_k$, $E = D - P > 0$, $S = S_k$, the
candidate bound is $N := Rg \cdot E - S \ge E$, where $Rg(w)$ is the least
genuine realizer ($> 1$) of $w$, given by the residue form
$Rg \equiv (D-S)P^{-1} \pmod{2D}$ (advanced by $2D$ when the residue is $1$).

What W4 proved around the obstruction (all in the source document, §2):
the margin factors exactly, $N = D\,(Rg - m)$ with $m$ the crossing value of
$Rg$, so the bound is *exactly* descent at the least realizer (Lemma 1);
descent forces the quantization $2^{A_k+1} \mid N$ (Lemma 2; gap G1 closed
in conditional form; $k \ge 2$ gives $v_2(N) \ge 6$); depth $k = 1$ is
complete with sharp constant $N \ge 8$ (Theorem 3); prefix monotonicity
$Rg(w) \ge Rg(w')$ for prefixes $w'$ (Lemma 4). Two routes are refuted and
must not be retried: universal prefix separation (counterexample at
$k = 17$, ratio $137094255/246146159 \approx 0.557 < 1$) and modulus-scale
realizer bounds (run 719).

The two displacement gates (Lemma 5; gap G3's bulk case, paper proof, not
yet in Lean — that formalization gap is the separate obstruction
W4-FORM-GATE, Collatz-side). For a realizer $n$ with endpoint $m$, the
displacement $t = (m-n)/2$ satisfies $S = E n + 2 D t$. Let $t_0 \in [0, E)$
be the least residue of $S(2D)^{-1} \bmod E$ ($t_0 = 0$ if $E = 1$) and
$h = \gcd(S, E)$. Every realizer's displacement obeys $t \equiv t_0 \pmod E$
and $h \mid t$, and any positive displacement obeys
$t \le H := \lfloor (k-1)/6 \rfloor$ (from $S \le k \cdot 3^{k-1}$).
**$t_0$-gate:** if $t_0 > H$ then $Rg$ descends. **$h$-gate:** if
$H < h < E$ then $Rg$ descends. Corollary: if neither gate fires and
$E > H$, non-descent at $Rg$ would force $t(Rg) = t_0$ exactly, i.e.
$Rg = n(t_0) := (S - 2Dt_0)/E$, possible only for $3 \le n(t_0) \le 2D + 1$.

**The obstruction, exactly (W4 doc §6).** A counterexample to the candidate
bound must lie in the *core* class: words with $t_0 \le \lfloor (k-1)/6 \rfloor$,
$h$-gate silent, $E > H$, and $3 \le n(t_0) \le 2D + 1$ — equivalently, words
whose least positive solution of $Rg \cdot P \equiv D - S \pmod{2D}$ is at
most $U_Q = S/E$ despite the displacement class $t \equiv t_0 \pmod E$
having no small nonnegative representative forced by the gates. The missing
ingredient is a **short-vector lower bound for the specific residue**: a
proof that for first-crossing words, the least residue of
$(D-S)P^{-1} \bmod 2D$ exceeds $S/E$, using the word's prefix structure —
the only data no proved lemma has yet used (the gates use only $S \bmod E$
and $\gcd(S, E)$; the factorization uses only the closed form). The core
class is empty in every population computed so far (see §2), and membership
is decidable per word in polynomial time, so future counterexample hunts
should enumerate core words directly rather than sweep starts.

## 2. Extremal data (from the W4 run; landed summaries re-read this run)

Populations: (a) all $5{,}830{,}290$ abstract first-crossing words of length
$k \le 18$ with final-exponent overshoot $\le 4$ over the minimal crossing
exponent (prod3 + vm1, summaries byte-identical, sha256 `ac23ce98…`);
(b) $503{,}538$ distinct first-crossing words from odd starts
$3 \le n \le 20{,}000{,}001$ (vm1, sha256 `404ca1ed…`); (c) tail sampling at
16 convergent-threatened depths to $k = 200$, $11{,}775$ words (prod3,
sha256 `9d84ebc6…`). Violations of the bound: $0$ in all three.

- Minimum $N/E = 64/23 \approx 2.7826$ at word $(1,4)$, $Rg = 3$ (both (a) and (b)).
- Minimum margin $Rg \cdot E / S$ in (a): $329/73 \approx 4.507$ at $(1,1,2,3)$, $Rg = 7$.
- Minimum margin in (b): $84244659018371145/48215861999407177 \approx 1.7472395084$
  at the length-34 word realized by $Rg = 63$ — the lab's $(63,34)$ binding class.
- Minimum $v_2(N)$: $3$ at $k = 1$ (word $(2)$, $Rg = 9$, $N = 8$); $6$ at
  $k \ge 2$ (word $(1,4)$, $N = 64$) — exactly Lemma 2's prediction.
- Gate coverage in (a) and (b): the $t_0$-gate fires for all but one word;
  the $h$-gate is never needed; the unique residual word is $(2)$
  ($E = 1$, $t_0 = 0 = H$, $h = E$), discharged by Theorem 3. Core class: empty.
- Tail (c): sampled minimum margin grows with depth ($9.92$ at $k = 5$;
  $956$ at $k = 17$; $2.1 \times 10^7$ at $k = 29$; $7.6 \times 10^{39}$ at
  $k = 94$; $2.8 \times 10^{88}$ at $k = 200$). The binding constraints are
  the small-depth words and the $(63,34)$ class, not the convergent tail.

## 3. Candidate approaches carried by the avenue

1. **Lattice / short-vector formulation.** The solution set of
   $xP + y(2D) = D - S$ is a coset of the rank-1 lattice
   $\Lambda = \mathbb{Z}\,(2D, -P)$ (since $\gcd(P, 2D) = 1$); $Rg$ is the
   coset representative with $0 \le x < 2D$ (or $x = 1 + 2D$ in the excluded
   residue-1 case). A lower bound on $Rg$ is thus a statement about where
   this specific coset meets the strip $0 \le x \le S/E$: prefix data must
   force the coset's short representatives to avoid a short initial
   interval. In two dimensions this is equivalently a statement about the
   Gauss-reduced basis of the dual formulation — the avenue's work is to
   find which prefix quantity plays the role of a reduced-basis invariant.
2. **Continued-fraction structure of the least residue.** Small least
   residues of modular inverses are governed by the continued fraction of
   $P/(2D) = 3^k / 2^{A_k+1}$: $Rg$ small forces a convergent of
   $3^k/2^{A_k+1}$ with controlled denominator, i.e. a large partial
   quotient at a controlled position. Since $A_k/k$ is constrained by the
   non-crossing prefix conditions ($2^{A_j} \le 3^j$ for $j < k$), the
   prefix data bounds how $3^k/2^{A_k+1}$ can be approximated at every
   prefix scale simultaneously — a simultaneous-approximation (three
   distance / Steinhaus-type) formulation. First CF data on the extremal
   words is in §6.
3. **Prefix-recursion residue dynamics.** Under word extension
   $w \to w \cdot a$, the triple $(D, P, S)$ updates by
   $D \to 2^a D$, $P \to 3P$, $S \to 3S + D$ (in the pre-extension $D$), so
   the least residue $r(w)$ follows an explicit modular recursion — the
   same affine composition WCAS's `crosslab_adapters.affine/compose`
   already implements for $(P, S, A)$ (see §4). A proof strategy is an
   invariant of this recursion: a union of forbidden intervals for
   $r(w)/(2D)$, shrinking or structured by prefix data, that $r(w)$ is
   shown never to enter below the $U_Q/(2D)$ threshold. This is the
   approach most native to WCAS's recursive machinery.
4. **Core-word enumeration to greater depth.** The core condition is
   per-word decidable in polynomial time; enumerating core candidates
   directly (gate-silent words only) to depths beyond 18 — and along the
   convergent depths sampled in (c) — either produces a first core member
   (which would focus the bound's difficulty exactly) or strengthens the
   emptiness evidence where a proof must operate. Cheapest next compute
   after this note's signature probe.

## 4. WCAS machinery applicability (checked this run)

- `crosslab_adapters.affine(word)` returns $(3^k, B, A_k)$ with
  $B = \sum_j 3^{k-1-j} 2^{A_j} = S_k$ exactly (verified against the W4
  definitions by hand on $k = 1, 2$ and numerically in the §6 probe's
  sampled orbit checks, which use the same closed form): WCAS's affine /
  compose machinery therefore applies verbatim to the $(P, S, A)$ data the
  obstruction is stated in, and approach 3 can be built on it. The
  adapter's `collatz(case)` checker verifies guarded affine composition of
  word blocks; it does not compute least residues or least realizers — no
  existing WCAS kernel computes the G2-CORE quantity, so the §6 probe is a
  new instrument, not a reuse.
- The compiled Collatz kernel (s_min segments over odd starts) measures
  the P1-side quantity $s$ on the $a_{k-1} = 1$ branch; it does not apply
  to the least residue.
- WCAS's SNF machinery (Cartan ladder) does not bite here: the solution
  lattice is rank 1 with the explicit generator above, so there is no
  Smith-normal-form content; the difficulty is Diophantine position of a
  specific coset, not invariant factors. Recorded so the SNF route is not
  re-proposed for this obstruction.

## 5. Corpus probe (wg-faiss, `--corpus wcas-crosslab`, this run)

Retrieval positive control: PASS. Control query "Collatz s_min kernel
segment continuous coverage least realizer" returned the current Collatz
crosslab note (`wcas-crosslab-20261231-0108.md`, sketch score 0.2928) as
top hit, with the expected kernel-segment content — the index is healthy
and current, so the no-hits below are genuine no-hits, not retrieval
defects.

- "short vector lower bound least residue modular inverse prefix"
  (top 0.3057): the nearest bearing record is a run-216 crosslab note
  relaying the Collatz lab's J1 (residue position) × J2 (overshoot)
  joint-necessity finding for the joint-margin tail — the ancestor of the
  W4 gates. No short-vector, lattice-reduction, or lower-bound material
  for the least-residue quantity exists in the crosslab corpus.
- "continued fraction convergent denominator bound modular inverse
  approximation" (top 0.2424): no relevant hit (Cartan ladder and GLN
  manifest material only). No continued-fraction machinery for this
  quantity is in the corpus.
- "candidate bound descent least realizer N equals D times drop
  quantization" (top 0.3149): WCAS's own first-drop records
  (`wcas-20261227-2333-collatz-firstdrop-penultimate-residues.md` and the
  first-drop argmin table note) — first-drop population structure that
  predates W4 and contains no least-residue bound. The W4 attack itself
  is not yet ingested into wcas-crosslab; this note is the first crosslab
  record carrying W4-G2-CORE.

Verdict: the corpus supplies context (J1/J2 residue-position history,
first-drop argmin data) but no applicable technique for the obstruction;
the avenue starts from the three approaches of §3, not from a retrieved
result.

## 6. Signature probe (backend, this run)

Instrument: `w4g2_probe.py` (sha256 `89e915ed0052a9aed5376030e46e8af189fb8df7e9ee48f45ec5083ed86cd77e`),
an independent reimplementation of the W4 definitions (stdlib exact
integer arithmetic), run as detached shards on the backend — shard A
(root words $k \le 3$ + the $(1,1,1)$ subtree) on prod3
(tbi-production-3, pid 2479019, invocation `f0cb3475116dd80269657020312aeb91`),
shard B (the $(1,1,2)$ and $(1,2,1)$ subtrees) on vm1 (pid 635283,
invocation `1bed008c9e947a0df547d746d4f78b70`). Receipts:
`w4g2-20261231/receiptA.json` and `receiptB.json` on the recurrence share.
Per word the probe computes $r_0$ (least residue), $Rg$, $N$, the margin
$\mu = Rg \cdot E / S$, $N/E$, the relative residue $r_0/(2D)$, the
G2-CORE gap $N/(2DE) = (Rg - S/E)/(2D)$, both gates, residual/core flags,
and $v_2(N)$; sampled words (every 499th, all $k \le 6$, all
residual/core candidates, and all top-25 extremal words of each shard)
were verified by direct orbit simulation: 11,813 sampled + 50 extremal
verifications, 0 failures.

**Controls — the probe reproduces the W4 run's published aggregates
exactly, on every field:** merged count $5{,}830{,}290$ (shards
$3{,}670{,}550$ + $2{,}159{,}740$, matching the doc's root/subtree counts
$20 + 3{,}670{,}530$ and $1{,}079{,}870 \times 2$); the full by-$k$
distribution matches `words-merged.json` at every $k = 1..18$; violations
$0$; minimum $N/E = 64/23$ at $(1,4)$; minimum margin $329/73$ at
$(1,1,2,3)$, $Rg = 7$; $t_0$-gate count $5{,}830{,}289$; $h$-gate-only
count $0$; residual count $1$ (word $(2)$, margin $9$); core count $0$;
minimum $v_2(N) = 3$ at $k = 1$, $6$ at $k \ge 2$. The independent
implementation is therefore computing the same population and the same
quantities as the Collatz lab's sweep.

**New signature data (the least-residue profile of the population):**

- The ten smallest margins in the population are
  $329/73 \approx 4.507$ at $(1,1,2,3)$ ($Rg = 7$);
  $1235/211 \approx 5.853$ at $(1,1,1,1,4)$ ($Rg = 95$);
  $9$ at $(2)$ ($Rg = 9$); $215/23 \approx 9.348$ at $(1,2,2)$ ($Rg = 43$);
  $2847/287 \approx 9.920$ at $(1,2,1,1,3)$ ($Rg = 219$);
  $2275/227 \approx 10.022$ at $(1,1,1,2,3)$ ($Rg = 175$);
  $69/5 = 13.8$ at $(1,4)$ ($Rg = 3$); $275/19 \approx 14.474$ at $(1,1,3)$
  ($Rg = 55$); $\approx 14.49$ at the $k = 17$ word
  $(1,2,1,1,1,1,1,1,3,1,3,2,1,1,1,3,3)$ ($Rg = 795$);
  $3835/251 \approx 15.279$ at $(1,1,2,1,3)$ ($Rg = 295$).
  Small margins live at small depth, as the W4 doc found; the margin
  statistic alone does not approach 1 anywhere.
- The smallest relative residues occur at the opposite end: at the
  $k = 18$ word $(1,1,2,1,2,1,1,1,1,1,3,1,1,1,4,2,2,4)$ the least residue
  is $r_0 = Rg = 167$ against $2D = 2{,}147{,}483{,}648$
  ($r_0/(2D) = 167/2147483648 \approx 7.8 \times 10^{-8}$), and at a
  $k = 17$ word in the $(1,1,1)$ subtree $r_0 = 495$ against
  $2D = 536{,}870{,}912$ ($\approx 9.2 \times 10^{-7}$). At both words the
  margin is nevertheless large ($143.4$ and $297.6$) because the
  threshold $S/E$ is smaller still — and the $t_0$-gate fires
  overwhelmingly ($t_0 = 686{,}321{,}282$ against $H = 2$ at the $k = 18$
  word). Signature: *small least residues are exactly where the
  displacement gate is strongest* — the two mechanisms interlock, which
  is the population-level shape any proof of the short-vector bound must
  explain (a bound from prefix data must quantify this interlock, e.g.
  $r_0$ small forcing $t_0$ large through the shared prefix data).
- The minimum G2-CORE gap $(Rg - S/E)/(2D) = N/(2DE)$ over the population
  is $53/686321335 \approx 7.7 \times 10^{-8}$, attained at the same
  $k = 18$ word above. This is the quantity a uniform short-vector lower
  bound must bound below in terms of prefix data; in the computed
  population it is positive everywhere but decays with depth, driven by
  the growth of $2D$ rather than by any approach of $Rg$ to $S/E$
  (the margin at the argmin word is $143.4$).

**Named extremal words (full signature + continued fractions; computed
on vm1, pid 664902, invocation `1c7f8d59e64613c7d7e8974104c3dd6f`, receipt
`w4g2-20261231/receiptNamed.json`; the first launch of this job, invocation
`e0793a52aa962c68b46b884a3f3fcb15`, terminated with an IndexError in the
start-63 word reconstruction — a probe-script defect, POW3 table sized to
$k \le 18$ while the word has $k = 34$ — fixed in script r2, sha256
`09833ed6adbe6d4a4ef3f53ab8d158c023eb6a6a3a7f96d91b068bed3c078561`, and
relaunched under the fresh identity above; shards A/B used r1 and are
unaffected, since their population is $k \le 18$ by construction):**

- $(2)$ at $Rg = 9$: margin $9$, $N = 8$, drop $2$, endpoint $7$,
  $v_2(N) = 3$ — Theorem 3's sharp case, reproduced.
- $(1,4)$ at $Rg = 3$: $N/E = 64/23$, margin $69/5$, drop $2$, endpoint
  $1$, $v_2(N) = 6$; $\mathrm{CF}(r_0/2D) = \mathrm{CF}(3/64) = [0; 21, 3]$.
- $(1,3)$ at $Rg = 19$ (the $A = 4$ case): $N = 128$, drop $8$, endpoint
  $11$, $v_2(N) = 7$ — Lemma 2's boundary case, reproduced.
- $(1,1,2,3)$ at $Rg = 7$: margin $329/73$ (the abstract minimum), drop
  $2$, endpoint $5$, $v_2(N) = 8$;
  $\mathrm{CF}(7/256) = [0; 36, 1, 1, 3]$.
- The prefix-separation counterexample word ($k = 17$, $A = 27$):
  $Rg = 142{,}606{,}363$ exactly as the W4 doc records, but its margin is
  $\approx 2.94 \times 10^{6}$ — the word refutes the proof route, not
  the bound, and the probe confirms both halves of that statement.
  $\mathrm{CF}(r_0/2D)$ has an extreme partial quotient $9708$ at
  position 5, with $Rg$ nevertheless huge: large partial quotients in
  the relative residue do not by themselves threaten the bound.
- The $(63,34)$ binding class: the first-crossing word of start $63$ is
  $(1,1,1,1,1,4,1,2,1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,3,1,1,1,4,2,2,4)$
  ($k = 34$, $A = 54$), its residue-form least realizer is $Rg = 63$
  itself, and its margin reproduces the W4 starts-sweep value
  $84244659018371145/48215861999407177 \approx 1.7472395084$ **exactly**
  (fraction equality, not float agreement). Endpoint $61$, drop $2$,
  $N = 2^{55}$ (so $v_2(N) = 55 = A + 1$, Lemma 2's quantization met
  exactly). At this tightest known word the $t_0$-gate fires at its
  maximum possible strength: $t_0 = E - 1 = 1{,}337{,}216{,}809{,}815{,}414$
  against $H = 5$. And
  $\mathrm{CF}(r_0/2D) = \mathrm{CF}(63/2^{55}) = [0; 571885666967682, 31, 2]$:
  the relative residue is as small as the scale allows, yet $Rg = 63$
  still clears $S/E \approx 36.06$ by the factor $1.747$.

First CF verdict: at every named extremal word the continued fraction of
$r_0/(2D)$ is dominated by its first partial quotient ($\approx 2D/r_0$),
which restates $r_0 \ll 2D$ without explaining the margin; the continued
fraction of $P/(2D) = 3^k/2^{A_k+1}$ has all partial quotients $\le 121$
in the named set. A CF proof of G2-CORE therefore cannot run through
$P/(2D)$ alone — it must use the $S$-dependence (the prefix data in
$D - S$), which is exactly the obstruction's statement. Recorded as the
avenue's first adjudicated sub-result: approach 2 survives only in its
simultaneous (prefix-aware) form.

## 7. Receipts

- Source document: `labs/wst-collatz-lab/docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md`,
  sha256 `1f537d99c83accec0e241ce456f43b6b518dd9ba34caa5e2ea38dca207e8b5ea`
  (re-verified on prod4 this run).
- W4 landed summaries re-read this run:
  `labs/wst-collatz-lab/data/w4-20261231/words-merged.json` (aggregates
  quoted in §2) and `starts.json` (503,538 words; by-$k$ to $k = 109$).
- Probe script r1: sha256 `89e915ed0052a9aed5376030e46e8af189fb8df7e9ee48f45ec5083ed86cd77e`;
  r2 (named job only): sha256 `09833ed6adbe6d4a4ef3f53ab8d158c023eb6a6a3a7f96d91b068bed3c078561`.
  Both staged on the recurrence share under `w4g2-20261231/`.
- Shard A receipt: `w4g2-20261231/receiptA.json`, sha256
  `5955f9d4f4fcfda9e193355d507cb6adbea7b2d7bdd619a28e11348ed3bda12c`
  (prod3, pid 2479019; the first launch attempt under the same invocation
  identity returned an SSH connect timeout before any command executed
  and was retried under that same identity, which then launched).
- Shard B receipt: `w4g2-20261231/receiptB.json`, sha256
  `577f71a04910cf0e50f0fd6afe23064b0672b6c2838611aacba7753caca51e1b`
  (vm1, pid 635283).
- Named receipt: `w4g2-20261231/receiptNamed.json`, sha256
  `739541363a407395e7f2f7c63ba1b2d88814d3f4028dbd16e59657e3f024d4f8`
  (vm1, pid 664902).
- Corpus probe: `query_index.py --corpus wcas-crosslab` on prod4
  (light read; the lab's standing query lane), control + three target
  queries as recorded in §5.

**Avenue state after this run:** COLLATZ-W4-G2-CORE is seeded
(Unresolved, Extendible) with its statement, gates, extremal data, three
surviving approaches (lattice/coset formulation; prefix-aware
simultaneous CF; prefix-recursion residue dynamics on WCAS's affine
composition machinery), one adjudicated sub-result (P-only CF cannot
carry the bound), and a reproduced full-population signature whose
controls match the Collatz lab's own sweep on every aggregate. The
obstruction itself is untouched: no proof, no core member, no shrinkage
of the core class is claimed. Cheapest next probes, in order: (i) the
interlock statistic — over the full population, the joint distribution of
$(r_0/(2D), t_0/E)$ per depth, testing whether $r_0$ small provably
forces $t_0/E$ away from $[0, H/E]$ through shared prefix quantities;
(ii) core-word enumeration to depth $\ge 24$ along gate-silent prefixes
only (approach 4); (iii) the residue recursion's forbidden-interval
invariant search on the $(1,1,1)$ subtree (approach 3).
