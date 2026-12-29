# Ramanujan / polygamma / Kalmár summation certificates vs the infinite barriers

2026-12-29. Associate's question: can nontrivial Ramanujan
summation solutions — including modified, Bernoulli-free variants
and other convergent-series methods, with the lab's polygamma
certificates and the Kalmár surface applied for algebraicity —
be certified with this lab's certificate arsenal, symmetry-broken,
and extended to n complex dimensions to crack the remaining
infinities (as in the infinity-arithmetic PDFs)?  Short answer:
**summation methods can certify values and identities of
specified analytic continuations; they cannot certify
algebraicity, and no summation variant changes that.**  What was
actually attempted with the Kalmár surface in this lab, and
where each method legitimately applies, is itemized below.

## What a summation certificate can and cannot prove

Three regimes must be kept separate (the lab's existing polygamma
lane already lives in the first):

1. **Absolutely convergent series.** Every reasonable summation
   method (partial sums, Abel, Cesàro, Borel, exponential
   regulators, Hurwitz telescoping) gives the same value, and
   finite certificates exist: exact partial sums plus a proved
   tail enclosure. This lab has those: the all-order Hurwitz
   enclosure (`docs/HURWITZ_TELESCOPING.md`,
   `src/hurwitz_telescoping.py`) and the polygamma duplication
   identities and dyadic-cell anchors
   (`docs/POLYGAMMA_TAIL_AUDIT.md`, `src/analytic_tail_audit.py`,
   rerun clean at this checkpoint). The polygamma series there
   converges (order `s > 1`), so its certificates are ordinary
   analysis, no regularization involved.
2. **Analytic continuation values.** Ramanujan summation, zeta
   regularization, and "modified" kernel variants assign values
   to divergent series *by specifying a functional*: e.g. the
   Hurwitz-zeta values `zeta(-n, a) = -B_{n+1}(a)/(n+1)`. Those
   are exact theorems about a meromorphic function, certifiable
   when both sides come with functional equations — and the
   values at negative integers *are* Bernoulli numbers whether
   or not the computation route mentions them (a polygamma
   reflection or Fourier-series route computes the same numbers;
   avoiding Bernoulli numbers computationally does not change
   the mathematical content). What such a certificate proves is
   an identity between analytic continuations. It does not prove
   the corresponding statement about partial sums, which is
   false (partial sums of `1+2+3+...` diverge; `-1/12` is not
   their limit under any finite certificate).
3. **Genuine singularities.** Where the meromorphic function has
   a pole — e.g. the Kalmár Dirichlet series
   `zeta(s)/(2 zeta(s) - zeta(s-1))` at its real abscissa
   `alpha > 2` with `zeta(alpha-1) = 2 zeta(alpha)`
   (`lean/merged/Kalmar.tex`) — no summation method assigns a
   finite certified value; different regulators extract
   different finite parts. A certificate claiming a value at a
   pole without naming the subtraction scheme is not a theorem.

Consequence for admission: a series-based input enters this lab
only through a **Summation Gate** — (S0) any method may propose a
candidate identity; (S1) it is admitted as analysis only after
conversion to a finite exact identity (finite partial sum + proved
tail enclosure in the convergent regime, or a named analytic
continuation with functional equations); (S2) it becomes geometry
only through an explicit algebraic correspondence with nonzero
pairing (Gate 3). No step may promote a regularized value to a
finite rational identity it does not imply. This is the same
discipline as the innovation gate: generation is free,
certification is finite and exact.

## Was the Kalmár surface attempted for algebraicity? Yes — with exact limits

From this lab's own sources (not chat summaries):

- The Kalmár recurrence `K_z` and the identity
  `K_{-1}(n) = prod_{p|n} (1-p)` are kernel-verified arithmetic;
  the source itself states "it is an arithmetic identity, not a
  cycle class" (`lean/merged/Kalmar.tex`).
- The nine conductor K3 double covers are **candidates selected**
  by common prime factors with a Fermat conductor; the toric
  period identities "do not identify a Fermat period" (same
  source). Period similarity was never promoted to a
  correspondence.
- The direct test was made and it *fails* where it was tried:
  the K3 rank gate (`docs/FERMAT_SEED_K3_RANK_GATE.md`) shows
  the frontier seeds at degrees 70/110/114/140 have minimum
  simple block rank 24–40, exceeding a K3 transcendental rank
  (<= 21), so no direct K3 realization exists there; the one
  passing split (degree 168, rank 8, would need Picard rank 14)
  is blocked for the specific weighted Kalmár model `S(2,3)` by
  its Picard bound `rho <= 8`. Degree 168 was instead closed by
  an exact join certificate (`docs/FERMAT_FRONTIER_GEOMETRIC_RESCUES.md`
  §1), with the rank obstruction retained as a restriction on
  direct K3 realization only.

So the Kalmár surface was attempted, as a candidate-and-obstruction
lane, and superseded by exact character certificates plus, at
degree 70, the weighted Delsarte quotient — which *is* the
successful higher-dimensional analogue of the same pattern
(weighted model + character matching), successful precisely
because a geometric correspondence and Conte–Murre supplied the
algebraicity, not because of any series.

## Symmetry breaking and n complex dimensions: what already extends

- The symmetry-breaking step that works is finite, not analytic:
  distribution words `W_{p,q,a}` from the exact distribution
  identity escape the complementary-pair (fully symmetric) span,
  and the formal tuple module (join/deletion/lift) extends them
  to every dimension at the character level; the all-dimension
  Stickelberger theorem does the same for prime degrees. No
  infinite process is involved at any dimension — each dimension
  is a finite tuple identity.
- What does *not* automatically extend with dimension is the
  geometry: Lefschetz (1,1) is surface-specific, Conte–Murre is
  used here for (2,2) classes on uniruled fourfolds, and the
  weighted-quotient carrier argument is fourfold-shaped. The
  length-7 representatives at degrees 44/51/52 are fivefold
  characters; that dimension jump, not any series convergence,
  is the operative barrier (see the companion probe,
  `src/exceptional_degrees_44_51_52_probe.py`).

## Attempted application to the remaining "infinities"

| Barrier | Summation attempt | Verdict |
| --- | --- | --- |
| All primes at once for Stickelberger certificates | Would need `B_{1,chi} != 0` for all odd chi and all p | `B_{1,chi}` is a finite character sum (generalized Bernoulli number); its nonvanishing is analytic number theory about L(1, chi), already in the convergent regime. Regularization adds nothing and cannot prove nonvanishing. |
| Composite-degree directions in every dimension | Formal generating series in dimension | Already settled finitely: kernel directions exist in SOME dimension by row-count (`exists_nonpair_hodge_of_composite`), and joins propagate instances. A generating series repackages, does not strengthen. |
| Kalmár Dirichlet series beyond `Re(s) > alpha` | Analytic continuation via zeta functional equation | Values off poles are certifiable as continuation identities; at `s = alpha` there is a pole, so no finite certificate value exists under any summation naming. |
| Period series of weighted models (e.g. Kalmár `I(t)`, `|t| < 1`) | Tail enclosures like the polygamma lane | Admissible and already the pattern used (`|I - partial| <= |t|^{N+1}/(1-|t|)`-type bounds); certifies period values, not algebraicity of the corresponding classes. |
| Degrees 44/51/52 | Series/period matching against candidate carriers | Candidate generation only (Gate S0). The certified obstruction is finite and discrete: exact order-2 classes in the standard profile lattice saturation quotient (corrected p=2-inclusive lane); no analytic identity removes a lattice obstruction. |
| Universal Hodge (arbitrary variety, arbitrary primitive class) | Regularized infinite correspondence sums | Inadmissible: an infinite formal sum of correspondences is not an algebraic cycle. The reversible-operator criterion `RJ = lambda id` with `lambda != 0` requires actual finite algebraic correspondences J, R (interface now Lean-formalized as `reversible_*` / `contractFirst_*`). |

## Kuga–Satake fourfolds instead of K3 surfaces (associate update)

Replacing the plain K3 lane with Kuga–Satake targets is the
right *shape* of upgrade but does not remove the admission
problem. The Kuga–Satake construction turns a polarized
weight-2 Hodge structure of K3 type into an abelian variety
whose cohomology contains that structure (via the Clifford
algebra), and for special (e.g. CM / low-rank) data the
Kuga–Satake variety can be an abelian fourfold. Its uses and
limits here:

- **Candidate generation (admissible now).** For a target whose
  weight-2 pieces are K3-type characters, a Kuga–Satake model
  proposes correspondences into an abelian variety, exactly
  where the K3 rank gate previously failed to find a surface:
  the missing realization could be searched on Jacobian/CM
  factors of Fermat curves and Kuga–Satake abelian varieties
  rather than on a K3 surface itself. For the order-two
  carriers at degrees 44/51/52 this gives the analytic/Kalmár
  lanes a precise job: propose K3-type substructures and
  period matches for the saturated class `2B` and its missing
  half `B`.
- **Not a theorem substitute.** Algebraicity of the
  Kuga–Satake correspondence itself is the Kuga–Satake Hodge
  problem — known in important cases, not in general — and the
  Hodge conjecture for general abelian varieties is also open.
  Invoking "the class is algebraic on the Kuga–Satake fourfold"
  therefore relocates Gate 3 rather than passing it: admission
  still requires explicit equations for the correspondence,
  a nonzero pairing/projection computation, and transfer
  rules (the five Lean certificate slots of the eleventh
  review: correspondence algebraicity, composition, scalar,
  dual contraction, Galois-orbit descent).
- **Dimension check.** The priority target
  `B * epsilon = (7,19,25,51,60,68,87,91)` is a (3,3) character
  on a Fermat *sixfold* (weight 6), not a weight-2 class, so
  Kuga–Satake applies only after a join factorization isolates
  weight-2 factors (surface characters), which are precisely
  the parts already algebraic by Lefschetz. Any Kuga–Satake
  route to the missing half must therefore supply the
  cross-factor correspondence, i.e. solve the same
  reconstruction problem as `WST-JOIN-DEL-1` in another model.

Status: added as an S0 candidate-generation lane for the
order-two carriers; no claim in this lab currently passes
Gate 3 through Kuga–Satake.

## Bottom line for the associate's proposal

Certified nontrivial Ramanujan-type solutions are welcome in
this lab **as analytic-continuation identities with named
functionals**, and the polygamma/Hurwitz lane is the template
for certifying them (convergent side exact, continuation side
via functional equations, poles excluded). Bernoulli-free
formulations are fine and sometimes cleaner, but they compute
the same continuation values and inherit the same limits. The
Kalmár surface lane was genuinely attempted and produced exact
obstructions and candidate models, not algebraicity; breaking
symmetry to all dimensions was achieved by finite distribution
identities, not series. Cracking the remaining barriers
(44/51/52, then the universal problem) needs new finite
geometric constructions — correspondences with nonzero
pairings — for which summation methods can at most propose
candidates at Gate S0.
