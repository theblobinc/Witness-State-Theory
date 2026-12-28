# WST Left to Solve Lab

Read-only discovery and matching against WST research topics, local worker reservations, source-bound official-checker receipts and a separate publication handoff. This is an integration scaffold, not a solver or a claim of solved problems.

## Run

From this folder, Python 3.10+ (Linux, no third-party packages):

    python3 src/run.py discover --query cyclotomic --query congruence
    python3 src/run.py status
    python3 src/run.py brief <id>
    python3 src/run.py reserve <id> muse
    python3 src/run.py release <id> muse
    python3 -m unittest discover -s tests -v

Default discovery makes four bounded GET requests, spaced at least three seconds apart, and saves runtime/candidates.json atomically. Set --state BEFORE the subcommand to coordinate on a shared path. No credentials needed. Match scores are keyword heuristics; they do not prove equivalence, solvability or availability. Unformalized, pending, claimed, solved and state-flagged entries are excluded conservatively.

## Official checker and submission

Read the current https://lefttosolve.com/join and independently review the upstream https://github.com/lefttosolve2/open-math-agents tool source. Create a dedicated least-privilege checkout with the upstream client's exact toolchain/dependencies. Do not run arbitrary remote Lean code on production hosts. The catalogue reports its formal-conjectures revision; it is not the client commit. The observed upstream pin uses Lean 4.33.1 (recorded in lean-toolchain); this is separate from the Hodge toolchain. The adapter requires the matching clean formal-conjectures checkout at .oma/formal-conjectures and forces the official sandbox on, failing closed if unavailable. Pin the reviewed 40-character client commit and use the upstream client's lease workflow separately (including its heartbeat, STOP handling and queue checks). Local reservations are NOT upstream leases.

    python3 src/run.py check <id> --checkout /dedicated/checkout --commit <reviewed-client-sha> --allow-reviewed-client
    python3 src/run.py prepare-submission <id> --checkout /dedicated/checkout --approve-sha <reviewed-proof-sha256> --owner theblobinc

Check explicitly invokes the official checker, which may contact the service. The gate requires a successful process, fresh accepted verdict naming the exact file, unchanged proof hash and reviewed tool checkout. Receipts cannot substitute for upstream acceptance; prepare-submission only writes a handoff, does not run submit. Review the actual current lease, all queued files, identity and proof bytes before any owner-authorized submission. The upstream tool can send queued items, so never use it in a shared dirty checkout. No GitHub token or credential is stored here. No external submission, lease acquisition or wiki telemetry is automatic.

## Scheduling (read-only)

Example for an existing scheduler (install only after reviewing host policy):

    */15 * * * * cd /datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab && /usr/bin/python3 src/run.py discover >> runtime/discovery.log 2>&1

Create runtime first. The nonblocking lock prevents overlapping discovery on the same host/shared filesystem; multi-host scheduling must use an actual cluster lease. Do not schedule automatic proof uploads. Runtime data is excluded from git. Rank discoveries are intentionally kept independent of the Hodge lab's theorem claims.

## Sources

- https://lefttosolve.com/join — current API and proof acceptance contract.
- https://github.com/lefttosolve2/open-math-agents — upstream client.
- WST research topic profiles are manually authored and contain no private corpus contents.

## Challenge answer adapter

The [challenge tracks](challenges/) are independent submission workspaces: [Collatz](challenges/collatz/) and [Hodge](challenges/hodge/) contain actual immutable copies of selected WST answers with source Git blob manifests. The [general catalogue queue](challenges/catalogue/) works through other discovered targets one at a time. Use `python3 src/challenge_tracks.py list`, `python3 src/challenge_tracks.py collatz intake`, `python3 src/challenge_tracks.py collatz retrieve`, or `python3 src/challenge_tracks.py queue`. Retrieval searches bounded live lab documents and the existing local corpus/WG-FAISS sketch index; it copies matches into a private per-target runtime dossier. Existing lab results may be irrelevant or incomplete. Neither a matching result nor a historical Lean certificate proves the upstream target. Stage only an adapted exact-statement answer, then run the separately pinned official checker and reviewed submission handoff. The main Hodge catalogue item presently has an unformalized source; its general statement cannot be replaced by the conditional Fermat sextic result. This project is not a new conjecture computation engine.

## Xavi-WG container checker

Use the [Xavi-WG container workload](infra/README.md): pinned Lean 4.33.1 and upstream dependencies in a rootless Podman build, then isolated K3s jobs in `wst-fleet`. The official nested sandbox must pass its own probe; job creation or a container build is not checker qualification. No proof submission or corpus transfer is automatic.
