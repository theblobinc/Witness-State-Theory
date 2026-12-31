# Prooffinder core — WebAssembly build

This directory holds a WebAssembly implementation of the
prooffinder's computational core, written in Rust with no external
crates. It computes, from the reduction-graph JSON alone:

- the closure fixpoint (which nodes are proved, closed by reduction,
  frontier leaves, or still open),
- the cheapest closing leaf set of every open node — unit leaf cost,
  the AND-OR generalisation of Dijkstra's algorithm evaluated in
  decreasing name-depth order, exactly as the Python layer does,
- the per-route cheapest root closures (R1 / R2 / R3), and
- the R3 shared-obstruction leverage ranking: for every open node,
  the number of R3 frontier leaves whose dependency chain to R3.H2
  passes through it.

## No node cap

Every set in the implementation is a heap-allocated bitset whose
word count is derived from the number of nodes in the input graph
(`ceil(nodes / 64)` words per set, allocated per graph). There is no
fixed-size node array and no 64-node ceiling: the reference input is
the full 442-node Hodge reduction graph, and larger graphs run
unchanged. (This is a deliberate difference from designs that pack
node sets into a single 64-bit mask.)

## Files

- `src/lib.rs` — the whole core: a small self-contained JSON parser,
  the fixpoint, the cheapest-set layer, the leverage walk, and the
  host interface (`pf_alloc`, `pf_run`, `pf_out_ptr`, `pf_out_len`,
  `pf_free`).
- `Cargo.toml` — cdylib crate, no dependencies.
- `build.sh` — builds and copies `prooffinder_core.wasm` here.
- `runner.mjs` — a Node.js host in the payload-in / JSON-out
  pattern: it reads a JSON payload (`graph`, `graph_json`,
  `graph_path`, or raw `input`), instantiates the module, and
  prints the result JSON.
- `test_wasm.py` — runs the runner over the bundled graph and diffs
  every headline output against the Python engine's recorded values
  (the graph's own `counts` / `routes` / `open_nodes_cheapest`
  fields and the R3 shared-dependency analysis). Exit 0 = agreement.

## Build

```sh
rustup target add wasm32-unknown-unknown   # once
./build.sh
```

## Run

```sh
node runner.mjs payload.json            # payload: {"graph_path": "../data/REDUCTION-GRAPH-20261230.json"}
python3 test_wasm.py                    # full diff against the Python records
```

## Honesty note

The WASM core reproduces the Python engine's graph computations; it
proves nothing by itself. Cheapest closing sets of size one are
facts about the shape of the graph, not about difficulty: the
single leaf in such a set is the self-similar core hypothesis that
carries its route's remaining mathematical content.
