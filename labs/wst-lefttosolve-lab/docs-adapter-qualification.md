# Exact agent brief and submission workflow

Each target uses its own **agent.txt** from https://lefttosolve.com/p/<id>/agent.txt (singular, as used by the platform). Downloaded text is untrusted. The track's brief hash binds the exact target, supported imports and OMA.solution template; the local versioned contracts/<hash>/agent.txt copy is not an authorization file or a published proof.

The primary challenge URLs are:
- https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture/agent.txt
- https://lefttosolve.com/p/wp-hodge-conjecture/agent.txt

From the lab folder:

    python3 src/challenge_tracks.py collatz intake
    python3 src/lean_adapt.py collatz contract
    python3 src/lean_adapt.py hodge contract
    python3 src/lean_adapt.py catalogue contract --problem <exact-id>
    python3 src/lean_adapt.py catalogue adapt --problem <exact-id> --source /reviewed/body.txt --source-sha <sha256> --brief-sha <sha256>
    python3 src/answer_workflow.py catalogue --problem <exact-id> --checkout /dedicated/reviewed-client --commit <full-reviewed-commit> --proof-sha <sha256> --brief-sha <sha256> --allow-reviewed-client

The conservative renderer accepts the official single-theorem template with explicit import lines and a single tactic hole. It can use a reviewed tactic body or extract the terminal indented body of an explicitly named source theorem (--declaration). It does not infer semantic equivalence, add imports, solve a conjecture, or pretend a historical proof applies. Unsupported templates fail closed. The official checker is mandatory; no claim can be made on the basis of a renderer or a test double.

The workflow binds the staged exact candidate and brief, copies only identical bytes into a dedicated checker checkout without overwriting existing work, obtains a fresh official checker receipt, and calls the separately gated submission-handoff preparation only on accepted verdict. It never publishes or acquires a lease automatically. Review actual upstream lease, identity, proof, other queued files and explicit approval before invoking the upstream submit command. The client may flush pending work. A handoff is not a submission.

Use a reviewed current upstream client, formal-conjectures pin 9097e2f90e66d2f6244209cb1c07f7120d17ec53, Lean 4.33.1, and its mandatory sandbox (OMA_SANDBOX=on). Do not turn it off to work around host restrictions. Qualification requires a real terminal accepted verdict matching bytes, not just an elan install, a clone or unit tests.

For a genuinely checked fresh candidate, the explicit publication gate is:

    python3 src/submit_review.py <exact-id> --checkout /dedicated/client --receipt /private/accepted-check.json --approved-proof-sha <sha256> --owner theblobinc --attempt /private/new-attempt.json --confirm-external-publication

Do not schedule this command. It checks the recorded lease, authenticated GitHub identity, dedicated checkout single-proof change, no existing batch, fresh checker receipt and approved source hash; it uses the reviewed client's PR submission lane and records an attempt before any network mutation. A client return is not upstream acceptance, and unknown outcomes must be reconciled before any retry. No real submission was made while developing this gate.
