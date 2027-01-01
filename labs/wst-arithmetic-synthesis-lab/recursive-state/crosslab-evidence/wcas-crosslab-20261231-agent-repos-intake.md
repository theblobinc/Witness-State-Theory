# WCAS crosslab note — agent-repo intake + elastic API design (Dec 31, 2026)

Hugh's direction (Dec 31, 2026, 6:00 PM): incorporate five repositories
into the WCAS API and corpus; extend WCAS with multi-agentic elastic
capabilities (lab tests and API requests executed in parallel and async);
ephemeral lab templates via container2wasm on the k3s/KubeVirt cluster,
isolated and non-persistent.

INTAKE (complete, verified): five clones landed in `corpus/ext-tools/`,
HEADs equal to live upstream at intake — math-paper-skills fb1899d4…
(CC BY 4.0, agent skills for math papers), mathcode 8003f940… (Apache-2.0,
Lean-bearing agent runtime, MCP plugins), MathAgent 3f94f2e8… (MIT, PRER
agent architecture reference; ships a `.env` — contents never read, treat
as data), math-tasks-generator 92a55ffe… (Apache-2.0, deterministic
problem generator), container2wasm 0d950525… (Apache-2.0, container→WASI
converter). Provenance: `corpus/ext-tools/WCAS-AGENT-REPOS-PROVENANCE-20261231.md`.
open-math-agents NOT re-cloned: mirror landing already in flight under
the LeftToSolve lane; WCAS integrates via the live desk MCP API and via
corpus intake from the mirror tree once landed.

DESIGN (recorded): `labs/wst-arithmetic-synthesis-lab/docs/WCAS-ELASTIC-AGENT-API-20261231.md`
— request surface (LAB TEST / API REQUEST as work orders with stable
identities and verdict conditions), queue-first execution on the
orchestrator's existing substrate, parallel async execution on prod3/vm1,
an instruments registry gated by smoke qualification, PRER-shaped
multi-agent lane management, and ephemeral lab templates: image → c2w →
.wasm artifact → k3s WASI Job, deny-all networking, tmpfs-only scratch,
hard TTL, destroyed at job end, receipts only out; KubeVirt as the
justified exception tier.

WORK ORDERS: `wcas-agent-intake-20261231` (signature extraction),
`wcas-c2w-smoke-20261231` (c2w smoke qualification + first template proof
cycle on prod3), `wcas-api-design-20261231` (request-surface
implementation + end-to-end sandbox proof cycle). Every claim in this
note is an intake/design record, not a verification result: nothing from
the five clones has been executed yet.
