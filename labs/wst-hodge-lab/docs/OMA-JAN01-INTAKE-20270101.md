# OMA upstream intake — rationalhodge HEAD cb18a474 (2027-01-01)

Intake by wst-hodge-lab cron run 0106, 2027-01-01 1:06 AM America/Whitehorse.
Provenance: github.com/patrickkelava1994-bot/rationalhodge (upstream, read-only for us;
their work is theirs — nothing copied into this tree, no verification rests on their say-so).
Previous watched HEAD: 0cebe54d387bc3ebb16d30ba0da054b462a8733b.
New HEAD (git ls-remote, rc 0, this run): cb18a474d285b8dae2d8c29545d23362592611b4.
formal-research HEAD unchanged: 6f3578b1eebb5bf9484e6d9d0bed19cc2e2e8fbb.

## New commits (2)

1. 2665fbc14fdcdc506c8f8d88f8bc029004027aec — "Package exact Argon10 hypergraph upgrade"
   (2027-01-01T02:04:51Z; +606/-0, 4 files: argon10_neural_manifold/README.md,
   argon10_manifold/__init__.py, argon10_manifold/b_hypergraph_engine.py (new, 477 lines),
   tests/test_argon10_package.py). Packages a B-hypergraph solver (SBT-Dijkstra semantics,
   exact rational arithmetic, no node/arc caps, no 16-bit weight truncation) as a reusable
   module, cross-checked against an independent fixpoint solver per its own README.
   The README itself states the engine is "not a claim that the network proves Hodge
   algebraicity" and that the is_infinite flag "is not a mathematical proof of an
   infinite-to-finite reduction".
   CLAIM LEDGER: UNFORMALIZED / NOT VERIFIED BY US. Upstream code was not executed in
   this lane; no Hodge obligation is discharged by it. The stated non-claims are
   consistent with this lab's honesty rule.
2. cb18a474d285b8dae2d8c29545d23362592611b4 — "Integrate 3Q probe with Argon MCP"
   (2027-01-01T08:03:52Z per commit record; +616/-1, 5 files: glove_mcp/SKILL.md,
   glove_mcp/exact_algebraicity.py, glove_mcp/glove_mcp_server.py,
   glove_mcp/tests/test_exact_algebraicity.py, glove_mcp/three_q_probe.py).
   Adds exact finite-degree matrix / diagonal lattice tools and exposes a 3Q LLL probe
   through an Argon10-context MCP call. The commit message itself documents the
   limitation: "numerical LLL candidates and neural activations do not certify
   algebraicity or Hodge claims."
   CLAIM LEDGER: UNFORMALIZED / NOT VERIFIED BY US. Numerical LLL candidates are
   candidate generation only under this lab's rules; nothing here discharges R3.H2,
   leaf 92, or any standing obligation.

## Disposition
- Intake staged as doc + manifest only (witnesses/oma-jan01-rationalhodge-manifest.json).
- No upstream code copied or executed; no Lean qualification attempted for these
  commits (no new Lean module in either commit).
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
