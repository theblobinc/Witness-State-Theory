# Reduction graph and cheapest closure — wp-hodge-conjecture

Built Dec 30, 2026 by the reduction-graph scaffold (`labs/wst-lefttosolve-lab/src/reduction_graph/`) over the Open Math Agents tree imported at HEAD 5a5887fc, held at `labs/wst-hodge-lab/upstream/open-math-agents/`. The graph is an OR-AND hypergraph: a node is an OR over its reductions, and each reduction is an AND over its hypothesis children. A node's state is derived mechanically from the presence of a proof file and the closure fixpoint over the hypergraph.

## Validation against the known closure picture

The scaffold reproduces, from the graph alone, the closure picture recorded in `REMAINING-20261230.md`: 442 nodes, 233 proof files, 159 reduction files, 249 closed nodes, and 92 frontier leaves (R1 26, R2 38, R3 28). Every compared number matches: True.

## Cheapest closure of the root

The root is open. Its cheapest closure goes through reduction R1 and requires discharging 1 frontier leaves:

- `wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H1`

## Per-route cheapest closure

Route R1: cheapest closure costs 1 leaves (the route's full frontier holds 26 leaves; the difference is alternative reductions lower in the tree that bypass the rest).

- `wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H1`

Route R2: cheapest closure costs 2 leaves (the route's full frontier holds 38 leaves; the difference is alternative reductions lower in the tree that bypass the rest).

- `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1`
- `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H3`

Route R3: cheapest closure costs 1 leaves (the route's full frontier holds 28 leaves; the difference is alternative reductions lower in the tree that bypass the rest).

- `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`

## Method and limits

Leaf cost is uniform (1 per frontier leaf); no effort estimates are folded in yet, so 'cheapest' means fewest leaves, not least work. The cheapest-closure computation is the AND-OR generalisation of Dijkstra's algorithm, evaluated in decreasing name-depth order, which is a valid label-setting order because every hyperedge points to strictly longer node names and the hypergraph is therefore acyclic. Full per-node results, the hyperedge list, and the root's chosen chain are in the companion JSON file. Computational bookkeeping only: nothing here is progress on the Hodge conjecture itself, whose root remains open.
