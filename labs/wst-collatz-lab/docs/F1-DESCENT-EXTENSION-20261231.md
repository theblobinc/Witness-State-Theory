# F1 descent extension — first-crossing verification to 1,162,350 (Dec 31, 2026)

work_id: `collatz-f1-descent-extension-20261231`. Computational verification,
not a proof. All compute ran on prod3 and vm1; prod4 carried coordination
and landing only.

## The F1 item and its exact conditional statement

Frontier F1 was named in `docs/SPEEDUP-AND-FRONTIERS-20261230.md` (§0 item 2,
§2) and in STATE.md: the assembled start bound B(k) — the largest start a
minimal-depth failure at depth k can have, under the lab's terminal-minimum
lemma (`docs/P2_TERMINAL_MINIMUM_BOUND.md`) — first exceeds 999,999 at
k = 2966, with B(2966) = 1,162,350, and B(2966) is the maximum of B(k) over
all depths k ≤ 3000. The lab's own formulation of the discharge is:

> "Any minimal-depth failure at depth k therefore has start ≤ B(k);
> verifying descent at first crossing for all odd starts ≤ B(k) excludes
> depth k outright." (SPEEDUP-AND-FRONTIERS-20261230.md §2)

> "Extending first-crossing descent verification to 1,162,350 odd starts
> closes every depth ≤ 3000 at once." (same doc, §0 item 2)

Every consequence in this record is conditional on the terminal-minimum
lemma itself; the lemma is not reproved or altered here.

Before this run, the verified frontier of this direct-descent track was the
run-894b class census: odd n ≤ 999,999, 0 violations, which closed every
depth ≤ 2965 and all but the k = 2966 peak up to 3000. The genuinely new
interval was (999,999, 1,162,350]. This run verified the whole range from
scratch rather than only the new interval, so the discharge below does not
depend on the earlier census for the part below 999,999 either.

## Method

Verification semantics are exactly the lab's `probe.py`
(`collatzspeed-20261230/probe.py`, share copy) `traj` / `do_verify`:
the accelerated odd map x → (3x + 1) / 2^v2(3x+1); the first crossing of a
start n is the first accelerated step k with 2^A > 3^k (A the accumulated
v2 sum); a start fails if x_k ≥ n at its first crossing.

The range of odd starts 3 ≤ n ≤ 1,162,349 was split into two shards of
290,587 starts each and run as one orchestrated execution launched in a
single batch on both backend nodes (driver sha256
1d6634675ae607f0dc935c7fb6c5513fdfb1de4b7ad51dc7a718427d92b60668):

- prod3 (tbi-production-3, detached pid 1498385): compiled C verifier
  (gcc 13.3.0, −O3, __int128; C source sha256
  29e4acd0e82ef46743294d359a2b6d703be061635f0dca582d7a032178e52e82) on
  shard 1, odd n in [3, 581175]; plus the exact Python verify
  (big-integer arithmetic, probe.py semantics) over shard 2 as the
  independent recomputation of vm1's shard.
- vm1 (vm1.theblobinc.com, detached pid 263205): the same compiled C
  verifier on shard 2, odd n in [581177, 1162349]; plus the exact Python
  verify over shard 1 as the independent recomputation of prod3's shard.

Before launch, the C verifier and the Python verify were tested against
the lab's recorded verify-3240 receipt and reproduced it exactly
(1,619 odd starts ≤ 3,240, failures [], max first-crossing k = 51), and
all five recorded trajectory controls (703, 1055, 1407, 2111, 4591)
matched their recorded (k, A, x_k) values on both nodes during the run.

## Results

- Shard 1, odd n in [3, 581175]: 290,587 starts checked, failures [],
  max first-crossing k = 109 at n = 381,727. Identical under the C
  verifier on prod3 and the exact Python verify on vm1.
- Shard 2, odd n in [581177, 1162349]: 290,587 starts checked,
  failures [], max first-crossing k = 141 at n = 1,126,015. Identical
  under the C verifier on vm1 and the exact Python verify on prod3.
- Extension interval (999,999, 1,162,350], odd n in [1000001, 1162349]:
  81,175 starts checked, 0 failures, max first-crossing k = 141 at
  n = 1,126,015, under both implementations on both nodes. (The study
  doc's figure of 81,176 for this interval counts the endpoint 999,999
  itself, which the earlier census had already verified; the open
  interval contains 81,175 odd starts.)
- Whole range: 581,174 odd starts (3 through 1,162,349; n = 1 is
  trivial), 0 failures, global max first-crossing k = 141 at
  n = 1,126,015. The C runs flagged no borderline crossing decisions
  (no start's crossing at k > 80 fell within the long-double margin),
  and the exact Python recomputation confirms the C results on both
  shards in full. C verifier exit code 0 on both nodes; both drivers
  completed with empty error logs.

## Verdict

F1 is discharged as a computational verification: first-crossing descent
now stands verified for every odd start ≤ 1,162,350, and since
max B(k) over k ≤ 3000 is B(2966) = 1,162,350, every depth ≤ 3000 is
closed — conditional, in full, on the lab's terminal-minimum lemma.
This is evidence at the stated scope, not a proof of the Collatz
conjecture; P1 and P2 remain open, and the WCAS s_min coverage track is a
separate line that this run did not touch.

Receipts: `collatzf1-20261231/receipt-prod3.json` and
`collatzf1-20261231/receipt-vm1.json` in this lab (copies of the shared
run folder `collatzf1-20261231/` on the recurrence share, which also
holds the driver), with per-shard counts, failure lists, maxima and
control results.
