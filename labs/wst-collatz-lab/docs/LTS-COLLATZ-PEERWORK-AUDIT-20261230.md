# LeftToSolve Collatz peer-work audit — 2026-12-30

work_id: `lts-collatz-peerwork-audit-20261230`. Direction: Hugh, Dec 30, 2026,
11:56 PM — the Collatz lab works the desk's exact Collatz step tree, answering
steps ourselves or reading and improving the other solvers' work with WST,
WCAS and DUO-math. This audit covers the shallow spine of
`CollatzConjecture.collatz_conjecture` (the FormalConjectures statement):
@Dugongue's reduction R1, and @Twalways's chain under R1.H1 and his
independent reduction R2. Other solvers' work is theirs; every result below
is credited to its author, and nothing in this audit is a proof of anything
beyond what the cited files themselves prove.

## Method and sources

- Mirror files read in full or in audited slices from our own import at
  `labs/wst-collatz-lab/upstream/open-math-agents-collatz/` (upstream
  lefttosolve2/open-math-agents HEAD `41854acd`, fetched Dec 30, 2026;
  import record `docs/UPSTREAM-IMPORT-20261230-OMA-COLLATZ.md`).
- Desk statements fetched read-only from the LeftToSolve MCP
  (`lts_get_problem`) on Dec 30, 2026, for every audited step. The desk's
  current upstream commit is `9097e2f9`, ahead of our mirror fetch; the
  statements compared below are the ones the desk serves now.
- No claim, lease, workspace or submission tool was called.

## Mirror-versus-desk statement verification

Every audited mirror definition was compared character-for-character in
content against the statement the desk serves for the same step id:

| Step | Mirror source | Desk statement | Verdict |
|---|---|---|---|
| R1.H1 (boundedness) | R1.lean line 26 `def H1` | identical | match |
| R1.H2 (no nontrivial cycles) | R1.lean line 30 `def H2` | identical | match |
| R1.H1.R1.H1 (Terras contraction) | R1.H1.R1.lean line 40 `def H1` | identical | match |
| R1.H1.R1.H2 (paradoxical-prefix cutoff) | R1.H1.R1.lean line 54 `def H2` | identical | match |
| R1.H1.R1.H1.R1.H1 (mod-1024 sieve) | R1.H1.R1.H1.R1.lean line 36 `def H1` | identical | match |
| R1.H1.R1.H1.R1.H2 (cylinder + corridor) | R1.H1.R1.H1.R1.lean line 53 `def H2` | identical | match |
| R1.H1.R1.H1.R1.H2.R1.H1 (mod-8192 sieve) | R1.H1.R1.H1.R1.H2.R1.lean line 38 `def H1` | identical, desk marks the step **solved** | match |
| R1.H1.R1.H1.R1.H2.R1.H2 (367-class open core) | same file, line 48 `def H2` | identical | match |
| R2.H1 (finite base, n < 1000) | R2.lean line 35 `def H1` | identical, desk marks **solved** | match |
| R2.H2 (halving-ratio contraction) | R2.lean line 42 `def H2` | identical | match |

**No statement drift was found anywhere in the audited chain.** One
bookkeeping caveat, not drift: our mirror is a Dec 30 snapshot at upstream
HEAD `41854acd` while the desk has since advanced to `9097e2f9`; the
comparison above is against the desk's live statements, so the conclusion
holds as of tonight.

## Soundness audit, step by step

### R1 — @Dugongue (`reductions/CollatzConjecture.collatz_conjecture.R1.lean`, 3,272 B)

H1 (line 26): every positive start has a bounded trajectory. H2 (line 30):
a positive periodic point lies in {1, 2, 4}. `theorem main` (line 63) is
**fully proved in the file** — no `sorry`, no `admit`, no added axioms
(grep-verified over the whole file): pigeonhole on a bounded trajectory
(`exists_repeat`) produces a repeated value, hence a periodic point, H2
places it on the trivial cycle, and the proof walks back to 1. The
implication is genuinely proved, not assumed. Both hypotheses are genuinely
open, exactly as the file's own header states. **Verdict: sound.**

### R1.H1.R1 — @Twalways (`reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.lean`, 381 lines)

This is the load-bearing reduction of the boundedness branch. `main`
(line 359) is fully proved (no sorry/admit/axiom in the file). Its proved
infrastructure matters for the audit:

- `exists_tail_min` (line 139): an unbounded trajectory has, above every
  cutoff M, a tail minimum that is itself a never-descending divergent
  seed.
- `mod128_of_never_descends` (line 295): a never-descending seed above 1
  lies in one of 13 residue classes mod 128.
- `upper_prefix_bound` (line 309): along any prefix that never descends
  below its start n, the exact bound 2^e · n^o ≤ (3n+1)^o holds, where e
  and o count even and odd steps of the prefix. This is **proved**, by
  induction on the prefix.

The split: H1 (line 40) asks that every never-descending divergent seed
n ≥ 10000 in the 13 classes eventually reaches a prefix with 3^o < 2^e
(count contraction). H2 (line 54) asks for a cutoff M ≥ 10000 above which
no non-descending prefix in the 13 classes satisfies both 3^o < 2^e and
2^e · n^o ≤ (3n+1)^o. `main` combines them: tail-minimum seed above M,
H1 supplies the contracting prefix, the proved prefix bound supplies the
second inequality, H2 gives the contradiction.

**Audit remark (the structural point of the whole chain):** because
`upper_prefix_bound` is proved for *every* non-descending prefix, H2's
second conjunct is automatic whenever the first holds. H2's real content
is therefore exactly: *count-crossings 3^o < 2^e of non-descending
prefixes occur only below some start bound M* (in the 13 classes). Count
contraction alone does not imply value descent — the +1 in each odd step
is precisely what the second inequality controls — so the H1/H2 split is
a genuine decomposition, not a restatement. In this lab's vocabulary:
their H1 is a crossing-existence statement (our P1, specialized to
divergent never-descending seeds), and their H2 is a descent-at-crossing
statement (our P2, in cutoff form). **Verdict: sound, and the split is
honest — neither half is smuggled into the other.**

### R1.H1.R1.H1.R1 — @Twalways (`reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.lean`, 325 lines)

`main` (line 289) fully proved, no sorry/admit/axiom. It splits the
Terras-contraction step H1 (its parent) into: H1 (line 36), a finite
mod-1024 sieve — every residue below 1024 in the 13 classes but outside
the 64 surviving classes contracts within e ≤ 10 halvings; and H2
(line 53), the open core — no never-descending divergent seed in the 64
surviving mod-1024 classes simultaneously lies in every Terras
non-contracting cylinder (for all k, if the length-t prefix of n mod 2^k
has at most k even steps then 2^e ≤ 3^o for n's own prefix) and satisfies
the density corridor 5t < 13o, 13e < 8t, o ≤ e+1 at every t > 0. Inside
`main`, the cylinder property is derived from the parent H1 by
contraposition (their `terras_lift`), survival mod 1024 is derived from
the finite H1, and the corridor is derived from non-contraction
(`linear_density_of_noncontract`, via 3^5 < 2^8). **Verdict: sound.**

The corridor constants are rational bounds on the true density threshold:
non-contraction 2^e ≤ 3^o at every prefix forces o/t > 1/(1+log2 3) =
0.386853… and e/t < log2(3)/(1+log2 3) = 0.613147…; the file's
5/13 = 0.384615 and 8/13 = 0.615385 are valid, loose bounds.

### Solved finite step R1.H1.R1.H1.R1.H1 — @luciusacarr, shortened by @conormcfarland

`proofs/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H1.lean`
(530 B): bounds the witness (t < 20), reduces to a decidable statement,
and closes it with `decide +kernel`. Kernel decision, not
`native_decide`; no sorry. **Verdict: sound as a finite check.**

### R1.H1.R1.H1.R1.H2.R1 — @Twalways (`reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.lean`, 117 lines)

`main` (line 72) fully proved, no sorry/admit/axiom. It splits the
cylinder-and-corridor core into: H1 (line 38), a finite mod-8192 sieve
over a 145-element eliminated list (every listed residue contracts with
e ≤ 13 within t ≤ 21); and H2 (line 48), the current deepest open leaf
of this branch — the same statement restricted to the surviving classes
(n mod 1024 in the 64-list AND n mod 8192 outside the 145-list:
512 − 145 = 367 surviving classes mod 8192), with the corridor sharpened
to 306t < 791o and 791e < 485t, derived in `main` from the kernel-checked
fact 3^306 < 2^485 (`pow_306_lt_485`, `decide +kernel`). 306/791 =
0.386852… and 485/791 = 0.613148… sit within 5×10⁻⁶ of the true
thresholds. **Verdict: sound.** The accompanying proof of H1
(`proofs/…R1.H1.R1.H1.R1.H2.R1.H1.lean`, 1,705 B, @Twalways) restates the
145-list as a private definition and closes the certificate by
`decide +kernel`; the private list agrees with the reduction's list as
read (same first and last entries, 191 … 8159, and 145 entries — counted
in this audit). A duplicated literal list is a maintenance hazard, not a
soundness gap: if either copy were edited alone they would diverge
silently.

### R2 — @Twalways (`reductions/CollatzConjecture.collatz_conjecture.R2.lean`, 306 lines)

An independent route to the root, by strong induction. `main` (line 260)
is fully proved, no sorry/admit/axiom. Inside the file, 88 of the 96
residue classes mod 96 are discharged directly: descent within ≤ 8 steps
for the classes 0 mod 2, 1 mod 4, 3 mod 16, 11 mod 32, 23 mod 32, and
2-step coalescence with the smaller odd integer (2n−1)/3 for
n ≡ 5 mod 6 (`coalesce_mod6_5`). H1 (line 35), the finite base n < 1000,
is solved on the desk. H2 (line 42) is the open residue: for n ≥ 1000
with n mod 32 ∈ {7, 15, 27, 31} and n mod 3 ≠ 2 (8 classes mod 96),
some prefix satisfies 3001^o < 2^e · 1000^o. The file's
`descent_of_ratio` shows that this ratio condition, with the exact prefix
bound, forces a strict descent, which is what `main` consumes.
**Verdict: sound.**

## Slack and weakness findings

- **F1 — R2.H2's ratio slack (the one quantitative slack in the spine).**
  H2 requires e/o > log2(3001/1000) = log2(3.001) ≈ 1.58544, strictly
  stronger than the true crossing threshold log2(3) ≈ 1.58496. The slack
  is exactly the uniform bound (3n+1) ≤ (3001/1000)·n valid for
  n ≥ 1000, i.e. each odd step is charged 3.001 instead of 3 + 1/n. It
  is not an error — `descent_of_ratio` needs a uniform constant — but
  the hypothesis is stronger than the mathematics requires, and it is
  improvable in two named ways: exact bookkeeping of the +1 terms (our
  closed form carries the sum S exactly instead of bounding it), or a
  threshold split (a finite check up to some N₀, and the constant
  (3N₀+1)/N₀ above N₀, which tends to 3 as N₀ grows).
- **F2 — Corridor constants can be tightened mechanically, to no
  structural effect.** The pairs (q, p) with 3^q < 2^p behind the
  corridor are convergents of log2(3): (5, 8), (41, 65), (306, 485),
  next (15601, 24727). Twalways's (306, 485) already leaves an excess of
  only ~4.6×10⁻⁶ over the threshold. The corridor is a *necessary*
  condition on a hypothetical counterexample; sharpening it further does
  not approach sufficiency. Recorded so the lab does not spend effort
  here: the binding obstruction in this branch is the cylinder /
  realizability content, not corridor sharpness.
- **F3 — The n ≥ 10000 thresholds cost nothing inside the route.**
  R1.H1.R1's `exists_tail_min` produces never-descending divergent seeds
  above *any* cutoff, so the 10000 in H1/H2 and below is a presentational
  floor, not a mathematical restriction. Noted only because the step
  statements, read standalone, quantify over large seeds; a reader could
  mistake that for a gap. It is not one.
- **F4 — No step in the audited chain is weaker than its parent
  requires.** Each reduction's `main` was checked to consume exactly its
  stated hypotheses (R1: pigeonhole + H2; R1.H1.R1: tail-min + sieve +
  prefix bound + H1 + H2; R1.H1.R1.H1.R1: terras_lift + finite H1 +
  density lemma + H2; R1.H1.R1.H1.R1.H2.R1: sieve case split + corridor
  sharpening + H2; R2: in-file class discharge + H1 + H2 via
  descent_of_ratio). No hidden hypothesis, no unused-but-load-bearing
  assumption found.
- **F5 — The cycle branch R1.H2 is untouched by the shallow chain.**
  Dugongue's H2 (no nontrivial cycles) carries deep subtrees of its own
  in the mirror (e.g. reductions under R1.H2.R1.*), which this audit did
  not open file-by-file; the import census counts the whole
  CollatzConjecture tree at 841 nodes, 213 closed, 315 frontier leaves.
  The shallow-spine verdicts above do not extend to those subtrees.

## Where our machinery meets their steps

Notation bridge (used throughout): their unaccelerated prefix counts
(e, o) and our accelerated witness word (k odd steps, A_k total halvings)
describe the same prefixes; their count-crossing 3^o < 2^e is our
crossing 2^{A} > 3^k with e = A, o = k on the accelerated skeleton. Our
closed form n_k = (3^k n₀ + S_k)/2^{A_k}, with S_k the exact +1 sum, is
the same object as their `upper_prefix_bound`, kept exact instead of
bounded.

1. **R1.H1.R1.H2 (paradoxical-prefix cutoff) — our P2 candidate bound is
   aimed at exactly this statement.** The lab's candidate bound
   (run 804 form; `docs/P2_CANDIDATE_BOUND_SKELETON_20261228.md`):
   at every first crossing of a genuine odd start, with Rg the least
   genuine realizer of the crossing word, D = 2^{A_k}, P = 3^k and S the
   closed-form sum, N := Rg·(D−P) − S ≥ D−P; verified on all 5,185
   classes in range with 0 violations (and, in the tightness re-run with
   the trivial realizer excluded, on 499,999 classes to n ≤ 999,999,
   min N/(D−P) = 64/23). N ≥ 1 is exactly "descent at the first
   crossing" for the least realizer, and descent is monotone in the
   realizer class. **If the candidate bound is proved in general, then
   every genuine start descends at its first crossing, a never-descending
   orbit therefore has no count-crossing at all, and R1.H1.R1.H2 holds
   with any M — the step is discharged outright (category a, conditional
   on a proof we do not yet have).** The skeleton's own analysis shows
   the bound is equivalent to the dual bound Rg > U_Q at the least
   realizer; its open gaps are named (G1 quantization modulus, G2 the
   extremal-tail Jacobsthal/short-vector bite, G3 bulk threshold). This
   is the single highest-leverage transport between the two programmes.
2. **R1.H1.R1.H1 (Terras contraction for divergent seeds) — our P1.**
   Crossing existence for non-descending orbits is our P1 core. Our
   envelope programme (Amin(k) = t_k, the least A with 2^A > 3^k,
   attained exactly through k = 43 and at the wide targets k = 240
   (run 1363, independently re-verified) and k = 254 (run 1321), per the
   lab's current record) is strong computational evidence in range, and
   the §7 periodic-block theorem excludes indefinitely non-crossing
   *periodic* behaviour; but the step quantifies over arbitrary divergent
   never-descending seeds, which no finite attainment covers
   (category b/d: our machinery supplies the finite and periodic cases,
   not the general statement).
3. **R1.H1 (boundedness) and the root** follow from 1 + 2 through
   Dugongue's and Twalways's proved `main`s — no additional work of ours
   is needed at those nodes; their reductions are the transport.
4. **R1.H2 (no nontrivial cycles) — our realizability programme speaks
   to the periodic case.** A cycle is a periodic witness word whose
   least realizer maps to itself. Our machinery: the realizer congruence
   Rg = ((D−S)·P⁻¹) mod 2D for a single word; the all-ones obstruction
   (the infinite all-ones word forces 2^k | n₀+1 for every k — no finite
   positive integer realizes it; it is the 2-adic −1); the §7 block
   theorem (an indefinitely repeated expanding block forces
   D^j | (P−D)n + S for all j, impossible for a positive integer;
   contracting blocks are excluded by their rational fixed point).
   Single-word and single-block cycles are within reach of a
   formalization (category b); general multi-block cycles are not yet
   (category d) — the cycle equations over arbitrary words are the
   classical open core of H2.
5. **The finite sieves (R1.H1.R1.H1.R1.H1 solved; R1.H1.R1.H1.R1.H2.R1.H1
   solved) — our kernel census independently covers this ground.**
   The compiled Collatz kernel (~51M odd starts/s/core, wired into WCAS)
   holds s_min = 3 coverage continuous to 624,400,001 odd starts
   (WCAS run 247), far beyond the sieve ranges; re-deriving their two
   finite certificates with independent machinery is a cheap, exact
   cross-check (category a as verification — it confirms their results,
   it does not replace them, and the credit for the steps is theirs).
6. **The deepest open leaf R1.H1.R1.H1.R1.H2.R1.H2 (367 classes,
   sharpened corridor, cylinder) — our prefix/realizability machinery is
   the natural instrument.** The cylinder hypothesis says the seed's
   parity word, read through every modulus 2^k, never contracts early;
   equivalently the seed is the finite shadow of a 2-adic word with no
   contracting prefix. Our lab's residual-prefix ladders compute exactly
   how deep such non-contracting lifts survive per residue class: a
   class whose lift tree dies at depth K is eliminated by a finite check
   at modulus 2^K, in Twalways's own H1 pattern. Which of the 367
   classes have finite death depth is a computation, not a conjecture
   (category b, with a named probe in the work list).
7. **Residue-list intersection with our terminal-minimum windows —
   computed exactly in this audit.** Our eight permitted minimal-depth
   P2-failure windows (`docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md`) have
   starts 703, 1055, 1407, 2111 (depths k ∈ {41, 82, 94}, the
   near-convergent depths where 2^{Amin(k)}/3^k is closest to 1).
   Modulo 1024 they are 703, 31, 383, 63 — **all four lie in Twalways's
   64 surviving classes**; as classes mod 8192 (the starts are below
   8192) **none of the four is in the 145 eliminated list** — all four
   survive both sieves. All four starts are ≡ 31 (mod 32). Under R2's
   split, 703 and 1407 fall under the open H2 (n mod 3 ≠ 2), while 1055
   and 2111 have n mod 3 = 2 and are handled inside R2's `main` by the
   mod-6 coalescence route rather than by H2. So the desk's surviving
   hard core and our lab's permitted-failure windows point at the same
   residue territory from independent directions — a genuine signature
   match, recorded as such (it is a correspondence of finite data, not
   evidence toward either programme's open statements).
8. **DUO typed-zero bookkeeping.** Their (e, o) counting treats every
   even step alike; the accelerated witness state distinguishes the
   typed situations their H1/H2 split is forced to reconstruct after the
   fact — no crossing yet (Unresolved), crossing with descent (the
   N ≥ D−P margin), crossing without descent (excluded exactly by H2's
   content) — and types A₀ as an initial condition rather than an empty
   sum. This is bookkeeping discipline, recorded honestly as such: it
   makes the P1/P2 content of their steps visible at statement level,
   and it is the form in which our candidate bound would be transported
   into their H2 (work-list item W3). It is not, by itself, a proof
   technique.

## Bottom line

The audited spine is sound: every reduction implication is proved in its
file, both finite steps are honest kernel-decided checks, and no
statement drift exists between our mirror and the desk. The chain's
mathematical content concentrates exactly where our lab's open core
sits — their R1.H1.R1.H2 is our P2 in cutoff form, their R1.H1.R1.H1 is
our P1 for divergent seeds, and their deepest leaf is a realizability
question about non-contracting 2-adic words. The one quantitative slack
is R2.H2's 3.001 ratio, improvable by exact-S bookkeeping. Nothing in
their work is refuted by anything in ours, and nothing in ours is
promoted by anything in theirs: the transports above are conditional on
proofs (the candidate bound above all) that remain open on our side.
