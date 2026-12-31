# Prooffinder queue for the wp-hodge-conjecture tree

This document is the output of the prooffinder engine, a streamlined proof-finding and proof-commit pipeline built over the reduction graph of the Open Math Agents wp-hodge-conjecture tree as imported into our tree. The engine classifies every one of the ninety-two frontier leaves by what kind of work could decide or discharge it, ranks that work into a single queue, and provides a commit pipeline that lands a proof artifact in the tree only when its qualification evidence meets an exact bar. Nothing in this document is a proof, and no classification in it is a claim about how hard a leaf truly is in any absolute sense: the classifications record what the ledger data, the statement shapes and the graph positions support, and leaves whose shape the data does not settle are marked unclassified with the reason stated.

## Classification counts

The ledger classification that the engine starts from divides the ninety-two leaves into 46 leaves of class (i), which concern the shell's own analytic machinery, 37 leaves of class (ii), which carry genuine geometric content, and 9 leaves of class (iii), which are finite and computational in character.

The engine classifies 9 leaves as EXACT-PROBE-DEFINABLE.
The engine classifies 1 leaves as LEAN-DRAFTABLE.
The engine classifies 24 leaves as CORE-BOUND.
The engine classifies 46 leaves as SHELL-INTERNAL.
The engine classifies 12 leaves as UNCLASSIFIED.

On the R1 route the classification is: 8 CORE-BOUND, 1 EXACT-PROBE-DEFINABLE, 16 SHELL-INTERNAL, 1 UNCLASSIFIED.
On the R2 route the classification is: 12 CORE-BOUND, 3 EXACT-PROBE-DEFINABLE, 1 LEAN-DRAFTABLE, 16 SHELL-INTERNAL, 6 UNCLASSIFIED.
On the R3 route the classification is: 4 CORE-BOUND, 5 EXACT-PROBE-DEFINABLE, 14 SHELL-INTERNAL, 5 UNCLASSIFIED.

## The shared obstruction at the head of the queue

The single highest-leverage shared obstruction in the frontier is the internal node wp-hodge-conjecture.R3.H2.R1.H3, which lies on 22 of the 28 chains of the R3 route. It is not itself a frontier leaf, and no finite probe in this engine decides it. It is flagged at the head of the queue because any result that discharged it directly would remove the shared obstruction from more than three quarters of the R3 frontier at once, which makes it the highest-leverage target in the tree even though it is also among the hardest.

## The head of the ranked queue

The queue ranks exact-probe-definable leaves first, because a finite exact computation can settle them outright, then Lean-draftable leaves, then unclassified leaves, then shell-internal leaves, and core-bound leaves last. The first entries of the queue are:

Rank 1: wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H2, on the R3 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt.

Rank 2: wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H2, on the R3 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Finite enumeration and exact rational linear-algebra probe: enumerate the leaf's finite index set, solve its linear conditions exactly over Q, and record the solution set (or the exact obstruction) as the receipt.

Rank 3: wp-hodge-conjecture.R3.H2.R1.H3.R1.H3, on the R3 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Finite enumeration and exact rational linear-algebra probe: enumerate the leaf's finite index set, solve its linear conditions exactly over Q, and record the solution set (or the exact obstruction) as the receipt.

Rank 4: wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H2, on the R3 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt.

Rank 5: wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H3, on the R3 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt.

Rank 6: wp-hodge-conjecture.R1.H2.R1.H1.R1.H2, on the R1 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt.

Rank 7: wp-hodge-conjecture.R2.H1.R2.H1.R1.H3, on the R2 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Finite enumeration and exact rational linear-algebra probe: enumerate the leaf's finite index set, solve its linear conditions exactly over Q, and record the solution set (or the exact obstruction) as the receipt.

Rank 8: wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H3, on the R2 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact Farkas-alternative probe over Q: extract the leaf's finite linear system, decide the alternative exactly with rational arithmetic, and record the Farkas certificate (or the feasible point) as the receipt.

Rank 9: wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1, on the R2 route, classified EXACT-PROBE-DEFINABLE, at cost class S (single exact computation, minutes of fleet time). Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt.

Rank 10: wp-hodge-conjecture.R2.H1.R1.H2.R1.H2.R1.H1, on the R2 route, classified LEAN-DRAFTABLE, at cost class M (one draft generation plus one fleet qualification attempt). Extract the leaf's statement verbatim from its parent reduction file, generate a self-contained Lean draft in the shell's namespace at the leaf's stated finite band, attempt the proof with shell lemmas only, and send the draft to fleet qualification (compile rc 0, axiom audit, sorryAx absent) through the commit pipeline. A draft is not a proof until that qualification receipt exists.

Rank 11: wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H3, on the R3 route, classified UNCLASSIFIED, at cost class S (classification work only, until the shape is settled). No finite probe or draft strategy is named for this leaf, because its classification does not admit one.

Rank 12: wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R2.H2.R1.H1, on the R3 route, classified UNCLASSIFIED, at cost class S (classification work only, until the shape is settled). No finite probe or draft strategy is named for this leaf, because its classification does not admit one.

Rank 13: wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H2.R1.H1, on the R3 route, classified UNCLASSIFIED, at cost class S (classification work only, until the shape is settled). No finite probe or draft strategy is named for this leaf, because its classification does not admit one.

Rank 14: wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H1, on the R3 route, classified UNCLASSIFIED, at cost class S (classification work only, until the shape is settled). No finite probe or draft strategy is named for this leaf, because its classification does not admit one.

Rank 15: wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H2.R1.H1, on the R3 route, classified UNCLASSIFIED, at cost class S (classification work only, until the shape is settled). No finite probe or draft strategy is named for this leaf, because its classification does not admit one.

## Leverage

Leverage in this queue is a graph fact, not a difficulty judgement. A leaf that belongs to its route's cheapest root-closure set is marked as such, because the reduction graph shows that discharging that leaf, with the rest of its chain already closed, would close the root through that route. For the R3 route the queue also carries each leaf's dependency-set size from the shared-dependency analysis, whether the leaf is shielded by an already closed node on its chain, and whether it is independent of every other R3 leaf. The fact that a route's cheapest closing set has size one is a fact about the shape of the graph, not about difficulty: the single leaf in such a set is the self-similar core hypothesis that carries the route's remaining content, and the engine records it as core-bound rather than as an easy win.

## What this engine can and cannot do

The engine can classify and rank the whole frontier mechanically and reproducibly, name a concrete finite exact probe for every leaf whose content is finite, name a draft strategy for every bounded geometric leaf, keep the shared obstructions visible instead of treating the frontier as ninety-two independent problems, and land proof artifacts into the tree through a commit pipeline that refuses anything whose qualification evidence does not meet the bar. The engine cannot prove a core-bound leaf, cannot decide a shell-internal leaf except by proof inside the shell's own analytic model, and cannot turn a graph-shape fact into a difficulty fact. Completion of the tree to the Millennium statement would require discharging the core-bound leaves, which encode the conjecture's own content; the engine's contribution to that completion is to clear everything around the core that can be cleared exactly, to keep the core precisely identified, and to make every genuine discharge land in the tree with its receipts, so that the remaining distance is always measured honestly.
