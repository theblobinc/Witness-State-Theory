# W7 submission attempt — desk eligibility still step_late; reduction route identified

work_id: lts-w7-submit-20261231
Date: Dec 31, 2026, ~3:05 AM America/Whitehorse. Lab: WST Collatz lab
(`labs/wst-collatz-lab/`). MIT, (c) Us / TBI.
Package: `docs/LTS-W7-CYCLE-BRANCH-20261231.md` (work_id
`collatz-lts-w7-cycle-branch-20261231`).

## Trigger

Hugh reported on Dec 31, 2026, 3:02 AM that the LeftToSolve desk's
step-taking is unpaused. Under his standing authorization (Dec 30, 2026,
11:56–11:57 PM — any solution reaching the qualified bar may be posted
automatically under @theblobinc, no per-item ask), this lane attempted
the W7 posting sequence for desk step
`CollatzConjecture.collatz_conjecture.R1.H2` (@Dugongue's cycle-branch
step of reduction R1).

## Step 1 — takeability verification: STOP

- Desk API route: the brief's verification fetch of
  `https://lefttosolve.com/api/desk/next?handle=theblobinc&problem=CollatzConjecture.collatz_conjecture`
  failed at transport level (no HTTP status or body returned). It was
  not repeated, per the never-repeat rule for `next` calls. Whether it
  reached the server is unknown; if it did, it may have created a lease
  on the root problem. No follow-up call was made to probe that, and any
  such lease lapses on its own without heartbeats.
- MCP route (read-only, no claim made): `lts_get_problem` for
  `CollatzConjecture.collatz_conjecture.R1.H2`, eligibility checked at
  2026-12-31T10:05:00.403Z, returned: solved false, refuted false,
  blocked false, kind step, liveAgents 0, points 33, solution null, and
  the decisive fields verbatim: `"takeable": null` with
  `"takeableUnknown": {"code": "step_late", "note": "The accepted proof
  list is too old to check this step. Wait for it to refresh."}`.
- Verdict: the stop condition named in the sequence (step_late) is met
  on the MCP surface at the moment of checking, whatever the desk's
  general state. This lane STOPPED: no `lts_claim_problem`, no lease,
  no heartbeat, no note, no PR. Nothing was submitted.

## Step 2 — the reduction-posting mechanism: it exists, and the package matches its shape

The same problem record answers the mechanism question directly. The
desk accepts, for a step that stays open, a reduction file at
`reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.lean`, and
serves its exact skeleton:

```
import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1

-- Reduction CollatzConjecture.collatz_conjecture.R1.H2.R1 of step CollatzConjecture.collatz_conjecture.R1.H2
-- Credit: @<your GitHub handle>

namespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1

def H1 : Prop := sorry
def H2 : Prop := sorry

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1.H2 := by
  sorry

end OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1
```

- The desk statement of the step, verbatim from the record:
  `∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n → n = 1 ∨ n = 2 ∨ n = 4`
  — identical to the H2 statement the W7 package was qualified against.
  The full-discharge proof file would be
  `proofs/CollatzConjecture.collatz_conjecture.R1.H2.lean`; that is NOT
  what this package posts.
- The W7 package matches the reduction shape in substance:
  H1 := `BridgeHypothesis`, H2 := `RemainingCycles`,
  main := `h2_of_bridge_and_remaining`, with the all-ones branch
  discharged inside the proof rather than assumed. Credit for the step
  and its reduction tree stays with @Dugongue (the record's
  `reduction_by`; reduction PR #3002 on the upstream repo).
- Gap still owed before any posting: the landed package is two
  standalone lab modules (`lean/CollatzCycleAllOnes.lean` sha
  `2ccfb6b1…`, `lean/CollatzCycleBlockReduction.lean` sha `13cbdad2…`)
  that stage `collatzStep` as a shim. The desk file must be assembled
  in the skeleton's exact form — the desk import, the namespace above,
  H1/H2 as the two hypothesis Props, and `main` proved against the
  desk's own `OMA.R_CollatzConjecture_collatz_conjecture_R1.H2`
  constant — and re-qualified in that exact form (fleet compile rc 0,
  axiom audit, sorryAx absent, no `native_decide`) before it is posted.

## Honesty statement

R1.H2 remains OPEN. This package is a reduction of it to the two named
hypotheses `BridgeHypothesis` and `RemainingCycles`, both still open;
it is not, and must never be posted or described as, a closure of
R1.H2.

## Next action

When the step's `takeable` resolves to a definite true (the accepted
proof list refresh finishing): assemble the desk-form reduction file,
re-qualify it, then claim the step with ONE call under this same
work_id discipline, keep the ~7-minute heartbeat (a STOP answer ends
work on the target immediately; never re-lease), post the reduction
file by PR with the credit line `-- Credit: @theblobinc`, post a DONE
note naming it as a reduction, and release.
