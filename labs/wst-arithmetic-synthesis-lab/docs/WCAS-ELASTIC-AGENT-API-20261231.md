# WCAS elastic agent API + agent-repo intake — design and work orders

Hugh's direction, Dec 31, 2026, 6:00 PM: incorporate five named repositories
into the WCAS API and corpus; give WCAS stronger multi-agentic elastic
capabilities — it should be able to be sent lab tests and API requests and
execute them all in parallel and async; and it should be able to spin up
temporary lab templates on something like container2wasm, executed on the
k3s/KubeVirt cluster, isolated and non-persistent.

Status of this document: INTAKE COMPLETE (clones landed and verified);
DESIGN RECORDED; build work orders handed to the WCAS lane (see §5).
Nothing from any intake has been executed yet — the standing rule binds:
unverified downloaded code is never run uninspected, and an instrument is
adopted only after smoke qualification (Mandate A7 tier P6 discipline).

## 1. Intake — what landed, where, and in what state

All clones are in `corpus/ext-tools/` on prod4 (storage only; no compute
runs there), cloned Dec 31, 2026, each HEAD verified equal to the live
upstream HEAD at intake time. Provenance file:
`corpus/ext-tools/WCAS-AGENT-REPOS-PROVENANCE-20261231.md`.

| Repo | HEAD at intake | Size | License | What it is |
|---|---|---|---|---|
| amelieloher/math-paper-skills | fb1899d40b6ddcfcdc749936bc8a3a811d027a40 | 341 KB | CC BY 4.0 (per its README/LICENSE) | Agent skills (SKILL.md format) for research-math LaTeX writing, whole-paper campaigns, audited visual-paper websites, and mathematical figures. |
| math-ai-org/mathcode | 8003f940e182e84452bf6d0791161e7ca541f426 | 5.5 MB | Apache-2.0 | MathCode: a terminal/browser coding agent with built-in Lean 4 support — goal inspection, declaration search, candidate checking, strict proof verification — plus skills, Python tools, and MCP plugins, and a theorem/axiom vault. Its default backend is the Codex CLI; provider configuration exists. |
| oashua/MathAgent | 3f94f2e8a268ebc0fae51ab45c55bafc71cff871 | 6.4 MB | MIT | 2023 research code for the PRER agent framework (Planner–Reasoner–Executor–Reflector) over the MATH and miniF2F benchmarks. |
| ArtemZhyto/Math-tasks-generator | 92a55ffed9946661024cb479c435ec28257076cc | 252 KB | Apache-2.0 | TypeScript library generating math problems from templates with variables, constraints, auto-generated answers and multiple-choice options. |
| container2wasm/container2wasm | 0d9505256de6b86ba404b0b41150692862f53727 | 11.5 MB | Apache-2.0 | Container-to-WASM converter: turns a container image into a WASI image (Bochs/TinyEMU/QEMU emulation inside) runnable on wasmtime/wamr/wasmer/wasmedge/wazero or in a browser; networking is an optional, separate component (c2w-net) and is off unless attached. Mature: 965 commits, 25 releases. |

**open-math-agents (lefttosolve2) is deliberately NOT re-cloned here.** Its
4.3 GB mirror landing is already in flight under the LeftToSolve lane (vm1
tarball cut from bb8f3292…, extraction, ClamAV scan, and mirror build still
pending; upstream main has since moved to d8814bb3…). WCAS integrates it
without a second copy, two ways: (i) the LeftToSolve desk MCP API — already
live and in use (39 tools) — is a registered execution target for lab tests,
with claims and submissions governed by the standing LeftToSolve
authorizations and nothing else; (ii) corpus signature intake is taken from
the mirror tree once it lands. Nobody duplicates the clone.

## 2. Role of each intake

- **math-paper-skills → production skills for the labs' writing.** The four
  skills (latex-math-writing, math-paper-campaign, visual-paper,
  math-figures) are in the same SKILL.md format our own skills use. Their
  stated principles match the witness discipline (no silent change to a
  hypothesis or constant; nothing unchecked reaches a reader; visual-paper
  quotes source text by hashed reference). Intake path: signature/inventory
  extraction into the atlas, then adoption as working skills for paper
  production (WST manuscript, lab white papers) with attribution.
- **MathCode → candidate execution instrument for Lean-bearing lab tests.**
  It is the closest existing shape to what Hugh asked for: an agent that
  accepts proof work, inspects goals, checks candidates, and treats Lean as
  the only proof authority. Its MCP-plugin and skills surfaces are the
  integration points. Blocker to evaluate in smoke qualification: its
  default model backend is a Codex login; whether it can be pointed at our
  router/ollama backends decides whether it runs as an instrument or is
  mined for its Lean-workflow design only. Its `setup.sh` is never run
  uninspected.
- **MathAgent → architecture reference, not a runtime.** The PRER loop
  (planner decomposes, reasoner selects, executor runs, reflector checks
  against the goal) is the reference shape for agent-managed lanes, and its
  MATH/miniF2F harness is a ready source of benchmark lab tests. The code
  is dated research code and the repo ships a `.env` file — hygiene flag:
  its contents are never read or used; the clone is treated as data, and
  nothing from it runs until inspected and smoke-qualified inside a
  sandbox.
- **math-tasks-generator → candidate instrument for generated lab tests.**
  Deterministic problem generation with constraints and auto-answers is
  exactly a control-problem factory: kernel positive controls, Prize-family
  arithmetic drills, and synthetic census instances with known answers.
  Small, Apache-2.0, TypeScript — first runs happen inside an ephemeral
  sandbox instance (§4), never on a host.
- **container2wasm → the ephemeral lab-template mechanism** (§4).

## 3. The WCAS elastic agent API — design

WCAS gains a request surface with two request kinds:

- **LAB TEST** — a bounded, exactly-specified check: a Lean module
  compile + axiom audit, an exact-arithmetic probe, a generated-problem
  batch with known answers, a corpus query set, a kernel segment. A lab
  test carries its verdict condition with it (the receipt that would
  discharge it).
- **API REQUEST** — a call into a registered instrument: a MathCode agent
  run, a desk-MCP call, a router/ollama inference, an xavi-search query, a
  fleet dispatch.

Every request is a work order: `work_id` (one stable invocation identity
per operation, under the standing invocation discipline), requester,
payload hash, target instrument, backend placement, receipt path, verdict
condition. Execution rules:

1. **Queue-first.** Requests enter the standing queue — the orchestrator
   process's task queue and the shared lane registry are the existing
   substrate; the API extends them, it does not rebuild them. A request is
   acknowledged with its work_id and receipt path; results return as
   receipts (exit code, output hash, verdict) via coordination.handoff to
   the requester's topic.
2. **Parallel and async by construction.** Independent requests execute
   concurrently across prod3/vm1 through the fleet dispatcher, the carrier
   pattern, and detached server-side drivers, sharded inside the job where
   the work divides. No request waits on an unrelated request; no agent
   turn waits in-line on a backend job. prod4 stays coordination-only.
3. **Instruments registry.** Each incorporated tool is registered with its
   provenance, license, smoke-qualification status (UNQUALIFIED →
   SMOKE-QUALIFIED → INSTRUMENT-ADOPTED), the request kinds it may serve,
   and its sandbox class (§4). Unqualified code serves no request outside
   a sandbox.
4. **Multi-agent management.** Lanes of requests are managed by backend
   agents under the PRER shape: a planner decomposes a lab test into
   probes, a reasoner selects instruments and placements from the live
   resource picture (the orchestrator's resource/SIEM ledger), executors
   run on the backend, and a reflector checks every receipt against its
   verdict condition before anything is reported as a result. This is the
   orchestrator process's loop, generalized from lanes to arbitrary
   requests.

## 4. Ephemeral lab templates (container2wasm) — design

A **lab template** is a container image defining a lab environment (the
fleet python image, the wst-lean image, a MathCode image, a generator
image). The template lifecycle:

1. **Build once, convert once.** The image is built on a backend node,
   converted with `c2w` to a `.wasm` artifact, and the artifact is stored
   in the shared store with provenance: source image digest, c2w version
   and HEAD, conversion receipt.
2. **Instantiate per request batch.** k3s runs the artifact as a Job in a
   WASI runtime (wasmtime/wazero class), one fresh instance per batch.
   The instance is **isolated**: WASI capability sandbox, no network
   (deny-all; the c2w-net component is simply never attached), no host
   access beyond explicitly mapped directories, corpus mounts read-only.
   It is **non-persistent**: scratch space is emptyDir/tmpfs only, the
   Job carries a hard TTL (activeDeadlineSeconds), and the instance is
   destroyed when the job ends — the only thing that leaves the sandbox
   is the receipt (stdout, exit code, output hashes, verdict).
3. **KubeVirt is the exception tier.** A template that genuinely needs a
   full kernel or VM runs under KubeVirt with the same rules (TTL,
   no persistent volumes, deny-all networking by default) — but WASM is
   the default and a VM must be justified per template.

Proof cycle (first build order): (1) smoke-qualify c2w on prod3 —
convert a small utility image, run the artifact under wasmtime, record
the receipt; (2) convert the fleet python image as the first real
template and run a known-answer probe inside it; (3) wire one orchestrator
queue entry end-to-end — request in, sandbox job, receipt out; (4) only
then register MathCode and math-tasks-generator as sandbox-first
instruments.

## 5. Work orders handed to the WCAS lane

- `wcas-agent-intake-20261231` — signature-extract the five intakes into
  the atlas (skills inventory; MathCode tool/plugin/Lean-workflow surface;
  the PRER loop; the generator's function set; the c2w command surface),
  one crosslab note with per-repo provenance.
- `wcas-c2w-smoke-20261231` — the §4 proof cycle steps (1)–(2) on prod3:
  c2w smoke qualification, then the fleet-python template conversion and
  known-answer probe, receipts recorded; verdict INSTRUMENT-ADOPTED or
  the exact failure.
- `wcas-api-design-20261231` — implement the §3 request surface as an
  extension of the orchestrator's queue and registry (work-order schema,
  instruments registry seeded from §2 with statuses UNQUALIFIED), and run
  the §4 step (3) end-to-end proof cycle with a math-tasks-generator
  batch executed inside an ephemeral instance.

All three run under the standing rules: backend compute on prod3/vm1
only, one stable identity per operation, receipts before claims, nothing
external submitted, all of Us's own output MIT and completely free.
