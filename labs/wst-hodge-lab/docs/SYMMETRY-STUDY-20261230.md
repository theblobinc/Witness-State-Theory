# Exact Symmetry Study of the v5 NTM/WASM Engine (Method 1)

**Date:** Dec 30, 2026
**Prepared by:** tbi / Muse (WST Hodge lab), at the request of Patrick Kelava (S€GF4ULT), relayed by Hugh Armstrong.
**Subject:** the "v5" dual-WASM neural Turing machine engine in the upstream repository `patrickkelava1994-bot/rationalhodge`, commit `7c99f3271a8a3dae45af507dd55a696fa7d9be26`.
**Scope, stated once and plainly:** this study certifies facts about *the engine itself* — how its weights are stored, whether they are symmetric, and whether they change over time. It does **not** prove, disprove, or advance any of the open Hodge-conjecture leaves. Nothing here is evidence for or against any leaf.

**Method in one paragraph.** We read the engine's source text at the pinned commit, extracted every weight, table, and growth rule it actually uses, and tested each one for symmetry in *exact* arithmetic — integers and rational numbers (`Fraction`), never floating-point tolerance. Where a component is transcendental (it involves `exp`/`erfc`), the verdict is structural: it follows from the formula's shape (for example, a strictly positive function cannot be an odd function), and is labelled as such. Every numeric claim below is reproduced by the companion script `symmetry_check_v5.py` (stdlib-only Python; it reads the shipped `.wasm` files only as data for the hash check and imports no upstream code).

---

## 1. What the v5 engine is, exactly

The engine is three pieces:

1. **A Python orchestrator**, `orchestrate_ntm_wasm_v5_all_three_hodge.py` (45,608 bytes, sha256 `23ed6d46740a…`), which prepares jobs, generates the WASM modules (see §5), and — critically — **re-verifies every certificate over the rationals ℚ** at the end, using exact rational arithmetic (python-flint), independently of the WASM run.
2. **Two WebAssembly modules**, living in `argon10_wasm_dual_sandbox/`:
   - Layer 1, the "NTM" sequencer: `layer1_ntm_seam_v5.wasm`, 2,319 bytes, sha256 `c92827cef92b…` (source `layer1_ntm_seam_v5.wat`, 19,459 bytes, sha256 `86dfce036dd4…`).
   - Layer 2, the certificate virtual machine: `layer2_seam_cert_v5.wasm`, 9,952 bytes, sha256 `fb2382f3580a…` (source `layer2_seam_cert_v5.wat`, 92,174 bytes, sha256 `3796f4cc7979…`).
3. **A Node.js runner**, `wasm_ntm_seam_v5_runner.mjs` (5,273 bytes), which receives a JSON job batch on stdin, loads job data into the modules' memories, runs them, and returns status + certificates as JSON on stdout.

The only *neural* component anywhere in this pipeline is an **activation-function bank** (`SiegertPadeGaborActivationBank` in `argon10_neural_manifold/argon10_manifold/wasm_plasticity.py`, 8,468 bytes, sha256 `7ab46d22227d…`). The orchestrator evaluates it once, on a grid, and converts the result into a 256-entry integer lookup table (the "LUT", fixed-point Q16.16) that is loaded into Layer 1's memory. Everything the WASM modules compute after that is exact integer arithmetic modulo a prime.

**Identity check (computationally verified by us).** The shipped report file `ntm_wasm_v5_all_three_hodge_report.json` records `commit_sha256 = b51560021857ab758d1482b196fd3d651dc8d0faa39e911e9355eec90c82a3fa`, defined as `sha256(layer1.wasm ‖ layer2.wasm ‖ seed)`. We recomputed it from the shipped files: **exact match**. The binaries in the repo are precisely the binaries the report describes, with seed `202612305`.

**Our own tree note.** The WST Hodge lab tree on our cluster carries no intaken copy of the v5 engine (verified by a full filename walk, Dec 30, 2026: the only match is `upstream/WATCH.md`). This study therefore works from a fresh read-only clone of the upstream repo at the pinned commit. Upstream material is Patrick Kelava's; it is read and cited, never copied into our tree as ours.

---

## 2. How the weights are represented, and whether they evolve over time

### 2.1 The activation bank's parameters (the engine's only "weights")

The v5 orchestrator constructs the bank with **no arguments** (`SiegertPadeGaborActivationBank()`), so the shipped weights are exactly the class defaults. Written as the exact rationals the decimal literals denote:

| Parameter | Value | Role |
|---|---|---|
| a_lin | 7/20 (0.35) | weight of the linear branch `u` |
| a_sieg | 9/20 (0.45) | weight of the Siegert firing-rate branch |
| a_pade | 9/50 (0.18) | weight of the rational Padé branch |
| a_gabor | 3/25 (0.12) | weight of the periodic Gabor branch `sin(ωu + φ)` |
| p0, p1, p2 | 0, 1, 2/25 (0.08) | Padé numerator `p0 + p1·u + p2·u²` |
| q1, q2 | 9/20 (0.45), 3/25 (0.12) | Padé denominator `1 + (q1·u + q2·u²)²` |
| ω, φ | 5/4 (1.25), 0 | Gabor frequency and phase |
| Siegert params | raw_γ=1/10, v_th=11/20, raw_gap=13/20, raw_tm=−16/5, raw_ts=−24/5, raw_tr=−7/2 | firing-rate curve shape (mapped through softplus/exp for positivity) |

The activation is `f(u) = a_lin·u + a_sieg·sieg(u) + a_pade·pade(u) + a_gabor·sin(ωu + φ)`. The mixture weights sum to 11/10, not 1 — it is not a convex combination (a fact, not a defect).

### 2.2 Time evolution: there is none inside v5

This is the direct answer to "study how it breaks symmetry *in future*":

- **No training or weight update occurs anywhere in the v5 pipeline.** The orchestrator contains no optimizer, no gradient step, and no parameter mutation. The bank is built at its default initial values, evaluated once per run to produce the LUT, and discarded. The package *does* contain a learnable plasticity controller and a rung-router network (`wasm_plasticity.py`, `network.py`), but **the v5 orchestrator never imports or calls them** (verified by reading every use: the only neural call in v5 is the bank evaluation).
- **The WASM modules cannot rewrite their own code.** Layer 1 keeps a baseline snapshot of its memory (`snapshot_baseline`) and the runner checks an FNV-1a hash of Layer 1's raw region before and after every job (`raw_bypass_intact`); a job whose Layer-1 state changed fails that check. The engine is *designed* so that its program region is time-invariant during a run, and it polices that invariance itself.
- **What does change during a run is data, not weights:** job inputs in memory, Layer 2's `memory.grow` from 24 to 200 pages (capacity growth — the "elastic growth" of the v4/v5 names — not parameter growth), and accumulators such as the OP-14 streaming digest.
- **Across versions, change is human, not learned:** v5 is produced from v4 by literal string replacement in the WAT text (see §5). Any such edit changes `commit_sha256`, so a future engine is always distinguishable from this one by hash.

**Verdict (analytically established from the code):** the v5 engine is a *fixed deterministic function*. Same inputs → same outputs, at any future time, for the trivial but airtight reason that nothing in it learns, drifts, or self-modifies at runtime, and any out-of-band edit is hash-detectable.

---

## 3. The symmetry certificate

Groups tested: **sign symmetry** (`u → −u`, the Galois-negation analogue for the activation), **coordinate permutation** S₆ and **SL(6,ℤ)** (the coordinate changes the underlying Hodge algebra actually uses), and **time invariance** (§2.2). "BREAKS" names the exact entries responsible.

| # | Object | Symmetry tested | Verdict | Where it breaks / why it holds |
|---|---|---|---|---|
| 1 | Padé branch `(u + (2/25)u²) / (1 + ((9/20)u + (3/25)u²)²)` | odd: `f(−u) = −f(u)` | **BREAKS** | Exact defect `pade(u)+pade(−u)`: at u=1, `−2129600/146918161`; u=2, `−13438400/21354601`; u=½, `3515200/136064317`; u=3, `−1175198400/740826721` — all nonzero in ℚ. Cause: the `u²` coefficients `p2 = 2/25` and `q2 = 3/25` are nonzero. Scaled by `a_pade = 9/50`, the full rational defect at u=1 is `−383328/146918161`. |
| 2 | Gabor branch `sin((5/4)u + 0)` | odd | **SYMMETRIC** | Phase φ = 0 exactly, so the branch is exactly odd; ω only rescales. |
| 3 | Linear branch `u` | odd | **SYMMETRIC** | Trivially odd. |
| 4 | Siegert branch (firing rate ν(u)) | odd | **BREAKS** | ν is a firing *rate*: strictly positive for all u (the upstream `siegert.py` is built and documented around this positivity). A strictly positive function cannot satisfy `ν(−u) = −ν(u)`. It enters with weight `a_sieg = 9/20 > 0`, so the break is live, not dormant. Structural verdict from the formula (the branch is transcendental; no float evaluation is used or needed). |
| 5 | **Full activation f(u)** | odd | **BREAKS** | Asymmetric exactly at the two located places: the Padé `u²` terms (row 1) and the Siegert summand (row 4). It is not even either. The asymmetry is *controlled*: it is fully accounted for by named parameters, not spread through the function. |
| 6 | Sampling grid for the LUT, `linspace(−4, 4, 256)` | symmetric grid | **SYMMETRIC** | `u_i + u_{255−i} = 0` exactly for all 256 i (checked in ℚ). |
| 7 | The 256-entry LUT loaded into Layer 1 | antisymmetric table: `L[i] + L[255−i] = 0` | **BREAKS** | The grid is symmetric but the function sampled on it is not odd (row 5), so the table is not antisymmetric. The asymmetry lives in the activation, not in the grid or the quantization. |
| 8 | Monomial multiplication tables (`TABLES_PAYLOAD`) | S₆ permutation equivariance | **SYMMETRIC** | Rebuilt from first principles and checked against all 720 permutations in degrees (1,1) and (2,2): exactly equivariant, by construction (they encode polynomial multiplication, which is commutative). |
| 9 | SL(6,ℤ) scramble matrices (`random_sl6_z`) | determinant = 1 | **SYMMETRIC** | Each factor is an elementary shear `I + c·e_ij` (i≠j, c ∈ {−2,−1,1,2}) of exact determinant 1; any product has exact determinant 1 (concrete 5-shear product verified in ℚ). Pipeline verdicts are therefore invariant under SL(6,ℤ) coordinate changes — and under all of GL(6,ℤ) in effect, because the action is ring substitution and final certificates are re-verified over ℚ. This invariance is a theorem of algebra about the *method*, not something the network learned. |
| 10 | Scroll-minor input set {M1, M2, M3} = {z₁z₃−z₂², z₁z₅−z₂z₄, z₂z₅−z₃z₄} | S₆ permutation symmetry of the input | **BREAKS** | Exact orbit count: under all 720 permutations the set has orbit size **720** and stabilizer size **1** — *no* nontrivial permutation preserves it. Its structure is the scroll's own Hankel/catalecticant pattern, not a permutation symmetry. The engine does not assume input symmetry; it scrambles by SL(6,ℤ) and re-derives certificates, which is the correct way to handle asymmetric inputs. |
| 11 | Engine binaries + seed | identity over time | **HOLDS (hash-pinned)** | Recomputed `commit_sha256` matches the shipped report exactly (§1). Any future change to the WAT/WASM or seed changes this hash. |

**Context item (not part of the v5 loop).** The package's `ConeGuardedPlasticityController` builds its preconditioner as `P = I + BᵀB + μ(S − Sᵀ)`. By construction, `I + BᵀB` is exactly symmetric for every B, and `S − Sᵀ` is exactly antisymmetric for every S; so P is *neither* symmetric *nor* antisymmetric in general — the asymmetry there is a deliberate, exactly-located skew term, switched by μ. It is unused by v5, but if it is ever wired in, its symmetry behaviour is already fully characterized by that decomposition.

**Headline, in one sentence:** the engine's algebraic core (tables, scrambles, certificate VM) is exactly symmetric where the mathematics requires it; the one genuinely asymmetric object is the activation function, its asymmetry is confined to two named places (Padé `u²` coefficients `2/25`, `3/25`, and the positive Siegert summand at weight `9/20`), and — see §4 — that asymmetry cannot contaminate a certificate, because certificates are re-verified over ℚ independently of the activation.

---

## 4. What this certifies about the future — and what it does not

Patrick's question, restated precisely: *if the network is symmetric-but-not-uniform, or asymmetric in a controlled way, can we certify now that it will keep producing the right semantic output in future?*

What the symmetry study **does** certify, permanently, about this fixed engine:

1. **Determinism.** The engine has no runtime learning and no self-modification (§2.2), a fixed seed, and a job RNG seeded from the commit hash. Run it in ten years on the same inputs and it returns the same outputs. If the binaries or seed are ever changed, `commit_sha256` changes — drift is detectable, never silent.
2. **Coordinate invariance.** Because inputs are scrambled by SL(6,ℤ) substitutions and every output certificate is re-verified over ℚ, the engine's *verdicts* do not depend on the coordinates a problem is presented in. That invariance is exact and does not degrade over time.
3. **Asymmetry cannot silently corrupt results.** The asymmetric activation only *steers* Layer 1's program emission (which candidates get proposed, in which order). Final admission is by exact rational re-verification in the orchestrator. A worse LUT could make the engine slower or make it miss candidates; it cannot make a false certificate pass, because the certificate check never consults the LUT.

What it does **not** certify:

4. **Correctness on inputs not yet run.** Symmetry turns "check every input" into "check one input per symmetry class" *only when there are finitely many classes*. Here there are not: quartic surfaces vary in continuous families, and degree and dimension are unbounded in the general problem. Even for the fixed scroll-minor input, the permutation orbit is maximal (720 of 720, row 10) — symmetry buys no reduction at all there. So no finite body of successful runs, plus any amount of symmetry, covers future inputs. A future failure on a new input is not ruled out by anything in this study; it is ruled out, input by input, only by the exact ℚ re-verification the pipeline already performs on every run — which is a per-input guarantee, not a blanket one.

**In short:** symmetry + determinism certify that the engine will keep *being the same engine*, and that its accepted outputs will keep being *exactly verified*. They do not certify that it will *find* the right output for every future problem. That distinction — same machine, verified outputs, unguaranteed search — is the exact logical scope of Method 1.

---

## 5. Is the v5 engine executable as shipped?

**Verdict: no — not from the repository alone, as shipped (computationally verified by inspection of paths and imports).** The pipeline is coherent, but four repairs stand between a fresh clone and a run:

1. The orchestrator at the repo **root** expects `layer1_ntm_seam_v4.wat`, `layer2_seam_cert_v4.wat`, the v5 `.wasm` files, and the runner in its own directory. At the root, none of those files exist; they live in `argon10_wasm_dual_sandbox/`. (The sandbox copy of the orchestrator is byte-identical, sha `23ed6d46740a…`, and its folder is complete.)
2. The seam module imports the activation bank from a hard-coded author-machine path, `/home/pat/workspace/weather9_balanced_depth_fork`, although the same package also exists in-repo under `argon10_neural_manifold/`.
3. The atlas PNG output path is hard-coded to `/home/pat/.gemini/antigravity/brain/0de7efd6-…/`.
4. It requires `wat2wasm` (WABT), Node.js, python-flint, PyTorch, NumPy, and Matplotlib. Our fleet's Python image is standard-library-only, so it does not run there unmodified either.

Also, for the record: **the engine emits no Lean proofs.** Its certificates are integer/rational data verified by python-flint inside the orchestrator. Lean enters Patrick's wider stack through the separate GLOVE tools (§6), not through the NTM/WASM engine.

**Does the engine generate its own WASM, or must it be given WASM?** It *generates* it — but from human-written templates, not from a neural network and not from nothing. `build_v5_wat_and_wasm()` reads the v4 WAT (WebAssembly text) sources, applies literal string replacements that add the OP-13/OP-14 dispatch and code, writes the v5 WAT files, and compiles them with `wat2wasm`. Given the v4 WAT sources, no `.wasm` input is needed; given only the repo root, the sources are one folder away (`argon10_wasm_dual_sandbox/`).

---

## 6. How to dispatch calls to the MCP from a terminal

There are **three different things** that could be meant by "the MCP" here. They have different answers, so each gets its own subsection. Copy-paste blocks are literal.

### 6.1 Patrick's GLOVE MCP servers (upstream)

The GLOVE servers are hand-rolled **MCP servers speaking JSON-RPC 2.0 over stdin/stdout** (newline-delimited), with no SDK and no network port. A client (an editor, an agent, or a terminal) starts the server as a subprocess and exchanges JSON lines with it. Registration is a block in an MCP client config — the repo ships one at `mcp_config.json` (paths are the author's machine; adjust them):

```json
{
  "mcpServers": {
    "glove": {
      "command": "python3",
      "args": ["/home/pat/workspace/math/glove/glove_mcp_server.py"],
      "env": { "PYTHONUNBUFFERED": "1",
               "GLOVE_MATH_WORKSPACE": "/home/pat/workspace/math",
               "GLOVE_NEURAL_WORKSPACE": "/home/pat/workspace/weather9_balanced_depth_fork" }
    },
    "glove_gauge": {
      "command": "python3",
      "args": ["/home/pat/workspace/math/glove/glove_gauge_search.py", "--mcp-stdio"],
      "env": { "PYTHONUNBUFFERED": "1" }
    },
    "sigmoid_rule_nn": {
      "command": "python3",
      "args": ["/home/pat/workspace/math/glove/sigmoid_rule_mcp_server.py"],
      "env": { "PYTHONUNBUFFERED": "1" }
    }
  }
}
```

A second, larger server lives at `glove_mcp/glove_mcp_server.py` (sha `bb2f16fd2e06…`) with 11 tools, including `glove_symmetry_breaker_nn` (runs a `SymmetryBreakerSigmoidNet` and emits a Lean lock-in certificate; its input schema is empty — it takes **no arguments**) and `glove_argon10_manifold_forward`. The root `glove_mcp_server.py` (sha `71e42a3f0168…`) registers 9 tools: `glove_siegert_moe_lockin`, `glove_harvest_lean_vortex_cert`, `glove_extract_algebraic_relations`, `glove_derive_infinite_hodge_rules`, `glove_dual_k3_indep_backprop`, `glove_lean_cert_feedback_loop`, `glove_taylor_transcendence_graft_reconstruct`, `glove_verify_lean4_theorem`, `glove_taylor_to_algebraic_poly`.

**Dispatching a call from a bare terminal** (no MCP client) is just three JSON lines into the server's stdin — initialize, list, call:

```bash
printf '%s\n' \
 '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"terminal","version":"1.0"}}}' \
 '{"jsonrpc":"2.0","method":"notifications/initialized"}' \
 '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' \
 '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"glove_symmetry_breaker_nn","arguments":{}}}' \
 | python3 /path/to/glove_mcp/glove_mcp_server.py
```

Each tool's expected input is declared in its `inputSchema` in `TOOLS_MANIFEST` (e.g. `glove_verify_lean4_theorem` takes `{"lean_code": "..."}`; `glove_siegert_moe_lockin` takes integer arrays and step counts). **No GLOVE tool takes WASM as input, and no GLOVE tool runs or generates the NTM/WASM engine.** The two stacks are separate: GLOVE is the MCP face; the WASM engine is driven as in §6.2.

### 6.2 The WASM engine itself (not an MCP tool)

The engine is invoked as a **subprocess pipeline**, not over MCP:

1. (Optional, only if the `.wasm` files are absent) generate the WASM from the v4 WAT templates:

```bash
cd argon10_wasm_dual_sandbox
python3 orchestrate_ntm_wasm_v5_all_three_hodge.py --build-wat   # writes v5 .wat, runs wat2wasm
```

2. Drive the modules directly through the Node runner — one JSON object on stdin, one JSON object on stdout:

```bash
echo '{"layer1_wasm":"layer1_ntm_seam_v5.wasm",
       "layer2_wasm":"layer2_seam_cert_v5.wasm",
       "seed":202612305,
       "custom_lut":[/* 256 integers, or omit */],
       "tables":null,
       "jobs":[{"id":"job1","mode_cmd":5,"x_raw":[0,1,2],
                 "G_mod":[/* 126 ints mod p */],"Sigma_mod":[/* 462 ints */],
                 "mod_p":1000000007,"l2_fuel":8000000}]}' \
 | node wasm_ntm_seam_v5_runner.mjs
```

So, to answer the question directly: **the caller supplies job data (integer vectors `G_mod`, `Sigma_mod`, a prime, a mode), never WASM. The WASM is either already on disk or generated by the orchestrator from the WAT templates.** There is no mode in which a caller pastes WASM bytes into an MCP call, and no component that invents WASM from a seed alone — the "generation" is a deterministic text patch of the previous version's WAT.

### 6.3 Our xavi MCP (for completeness — this is the MCP on Hugh's cluster)

Our own MCP is a hosted server, not a stdio subprocess. From any terminal with the client:

```bash
# list what the server offers
python3 ~/workspace/custom-connectors/custom.xavi-mcp-v3-ops-edit/bin/client.py list-tools

# call one tool: arguments as a JSON file
python3 ~/workspace/custom-connectors/custom.xavi-mcp-v3-ops-edit/bin/client.py \
  call-tool --name <tool-name> --arguments-file <args.json>
```

Conversation-scoped calls carry the conversation arguments (`conversation_id`, `conversation_source`, `source_conversation_id`), and every mutating operation carries an `invocation_id` of 32 hex characters: one intended operation gets one stable id, recorded before starting and reused across retries until a terminal receipt exists — never re-mint an id for an operation that may already have run.

**Wrapping the WASM engine as one of our MCP tools (our construction, not Patrick's):** the engine would be packaged as a bounded server-side job — the job's argv runs the orchestrator (or the Node runner with a prepared job file) on a compute node, the job's stdout stays small, and full results are written to files and read back. That is a wrapping we would build; as shipped, upstream exposes the engine only as in §6.2.

---

## 7. Classifications and provenance

- Engine identification, file sizes, hashes, commit-hash match: **computationally verified** (our recomputation, Dec 30, 2026).
- Activation symmetry verdicts (rows 1–7): **computationally verified in exact rational arithmetic** for the rational branches; the Siegert verdict is **analytically established** from the formula's positivity.
- Tables equivariance, SL(6,ℤ) determinants, scroll-minor orbit/stabilizer (rows 8–10): **computationally verified** in exact integer arithmetic (all 720 permutations enumerated).
- "No runtime weight evolution" (§2.2): **analytically established** by complete reading of the v5 orchestrator and runner.
- Executability verdict (§5): **computationally verified by inspection** — every cited path/import was checked against the repo at the pinned commit. We did not execute upstream code.
- The shipped report's internal results (54/54 nodes, 80 exact-ℚ certificates, anti-oracle ratio 1.389, etc.) are **upstream self-reports (LEAD, unverified by us)**; this study verified only that the binaries match the report's commit hash.
- Companion script: `symmetry_check_v5.py`, sha256 `bf863ef7a03e…`, reproduces rows 1–11: `python3 symmetry_check_v5.py <path-to-argon10_wasm_dual_sandbox>`.

*Upstream repository © its author, used read-only under its own terms; this study is Us's work, released under MIT like the rest of the programme's output.*
