# Reduction graph scaffold

This package ports the hypergraph / cheapest-path reduction concept
proposed in `labs/wst-hodge-lab/docs/OUR-SIDE-REPORT-20261230.md`
(Section 6, scaffold components 1 and 4) into our own stack, on Hugh
Armstrong's go-ahead of Dec 30, 2026. It is a Python job over data we
already hold; no WASM is involved.

- `graph_builder.py` parses the imported Open Math Agents
  wp-hodge-conjecture tree (statement, reductions, proofs) into a typed
  directed OR-AND hypergraph and derives every node's state (proved /
  closed / leaf / open) from the closure fixpoint.
- `dijkstra_layer.py` computes, for every open node, the cheapest set of
  frontier leaves whose discharge would close it: the AND-OR
  generalisation of Dijkstra's algorithm, with uniform leaf cost.
- `run_reduction_graph.py` builds the graph, validates it against the
  known closure picture in `challenges/hodge/REMAINING-20261230.md`
  (442 nodes, 233 proofs, 249 closed, 92 frontier leaves split
  R1 26 / R2 38 / R3 28), and writes the results JSON and markdown
  summary into `challenges/hodge/`.

Run it with:

    python3 run_reduction_graph.py
