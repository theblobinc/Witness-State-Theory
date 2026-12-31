# Dec31f — full upstream replay_checks.py suite re-run (Dec 31, 2026)

Work_id: `hodge-dec31f-replay-suite-20261231`. Subject: the Dec31f intake
(docs/OMA_DEC31F_INTAKE.md, work_id `hodge-upstream-dec31f-intake-20261231`) —
upstream https://github.com/PhantasticUniverse/formal-research at commit
`4e5e5205280c90e536d89e8dc4b7656d2b88ed5e` ("Give an explicit 27-line curve and
split cylinder for the second Fermat 114 character", one commit on top of the
Dec31e HEAD `793e96f6`). The intake ran the commit's five new check scripts
directly and verified their printed claims, but explicitly did NOT re-run
upstream's full `replay_checks.py` suite; that follow-up is discharged here.

## Method

The pristine codeload tarball of commit `4e5e5205` was fetched on prod3
(9,721,090 bytes, sha256
`9e20e533a0d99d47f2812fc6b905e4d5cd53638bec48e5f41d6e69deda89e6ad`) and
extracted unmodified into the recurrence-share staging folder
`dec31f-replay-20261231/` (prod3 view:
`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/dec31f-replay-20261231/`).
Two passes were run by our driver (`driver.py`, sha256 `990ec5cc…`) on prod3,
system Python 3.12.3 (SymPy 1.12, mpmath 1.4.1, numpy 2.4.6):

1. **The suite as-is**: `python3 -IB replay_checks.py` from
   `papers/hodge-conjecture/fermat-114/`, exactly as upstream ships it. The
   suite first verifies the tree against its own SHA256SUMS, then runs each
   listed check script and requires its stdout to equal the shipped
   expected-output file byte for byte, stopping at the first disagreement.
2. **A per-check pass** (our driver replicating the suite's comparison,
   continuing past any failure): every check run individually with its
   shipped arguments, rc and byte-comparison recorded per check
   (receipts: `results.json`, sha256 `71688ee3…`, in the staging folder;
   full suite stdout in `suite.stdout`, sha256 `e5e7ecf5…`).

Environment facts: no version refusal occurred — the Python replay suite
carries no toolchain gate (unlike upstream's Lean verify tooling, which
hard-refuses non-pinned Lean versions; that was a Dec31i fact and does not
apply here). Upstream material elsewhere pins SymPy 1.13.2; this run used
prod3's SymPy 1.12 and every check still reproduced byte-for-byte, so the
pin difference is recorded as an environment fact with no observed effect.
No upstream file was edited; nothing was computed on prod4.

## Suite inventory

At commit `4e5e5205`, `replay_checks.py` lists **51 checks** plus the
SHA256SUMS self-verification (141 entries). The five checks the Dec31f
commit added are the pencil package: `pencil/cylinder/check_cylinder.py`,
`pencil/first/check_pencils.py`, `pencil/lines/check_lines.py`,
`pencil/lines/check_monodromy.py`, `pencil/check_forms.py`. The remaining 46
cover the carrier review, the surface, ruled, and join packages intaken in
earlier commits. Arithmetic classification by source inspection of all 51
scripts: exact arithmetic throughout (SymPy / `fractions.Fraction` / pure
integer) — a marker scan for `mpmath`, `numpy`, `float(`, `cmath`,
`decimal` across all 51 scripts returned zero hits, so no check in this
suite is floating-point by construction.

## Results

- **SHA256SUMS: 141 entries, 0 mismatches** — the extracted tree is
  byte-identical to upstream's own checksums.
- **Full suite as-is: rc 0 in 305.2 s**, closing line "51 outputs reproduced
  byte for byte." (Dec31e's full replay was recorded at its intake as
  ~763 s; timings are machine/load facts, not material facts.)
- **Per-check pass: 51/51 rc 0, 51/51 stdout byte-identical to the shipped
  expected outputs; zero failures, zero not-run.** Slowest checks:
  `ruled/lead/simultaneous.py` 205.7 s and `surface/lead/plane_maps.py`
  74.9 s in the per-check pass (both reproduced exactly); all other checks
  under 6 s. The five pencil checks each reproduced in under 2 s.

Per-check verdicts (every check: **CONFIRMED EXACTLY** — rc 0 and stdout
byte-identical to the shipped expected output, in both passes):

| # | Check | Expected output | s (per-check) |
|---|---|---|---|
| 0 | carrier_review/reconstruct.py | logs/reconstruct.local | 0.0 |
| 1 | carrier_review/maps.py | logs/maps.local | 0.4 |
| 2 | carrier_review/orbit.py | logs/orbit.local | 0.0 |
| 3 | check_maps.py | logs/independent-maps.log | 0.6 |
| 4 | check_lifts.py | logs/short-lifts.log | 0.0 |
| 5 | check_profiles.py | logs/profile-audit.log | 1.0 |
| 6 | check_quintic.py | quintic-sectors.csv | 0.1 |
| 7 | audit/geometry/verify_carrier.py | logs/verify_carrier.log | 0.3 |
| 8 | audit/transfer/verify_transfer.py | logs/verify_transfer.log | 0.0 |
| 9 | audit/transfer/verify_binomials.py | logs/verify_binomials.log | 1.6 |
| 10 | audit/period/check_periods.py | logs/check_periods.log | 0.2 |
| 11 | audit/period/check_periods.py --csv | audit/period/radicals.csv | 0.2 |
| 12 | audit/period/check_field.py | logs/check_field.log | 0.1 |
| 13 | explicit_aux.py | logs/auxiliary.log | 0.1 |
| 14 | field_check.py | logs/field.log | 0.0 |
| 15 | check_twist.py | logs/twist.log | 0.1 |
| 16 | check_twist.py --csv | twists.csv | 0.1 |
| 17 | check_index.py | logs/index.log | 0.1 |
| 18 | moments.py | logs/moments.log | 0.4 |
| 19 | surface/period/verify.py --release . | logs/paired.log | 5.9 |
| 20 | surface/period/verify.py --csv | surface/period/periods.csv | 3.9 |
| 21 | surface/geometry/verify_trace.py | logs/trace.log | 0.0 |
| 22 | surface/geometry/evaluate_trace.py | logs/evaluate.log | 1.6 |
| 23 | surface/sparse/check_sparse.py | logs/sparse.log | 0.0 |
| 24 | surface/sparse/check_valuation.py | logs/valuation.log | 0.4 |
| 25 | surface/lead/verify_quadratic.py | logs/quadratic.log | 0.6 |
| 26 | surface/lead/check_bound.py 341 | logs/bound.log | 1.6 |
| 27 | surface/period/check_extra.py | logs/extra.log | 0.7 |
| 28 | surface/lead/divisors.py | logs/divisors.log | 1.6 |
| 29 | surface/lead/tbi_transfer.py | logs/tbi-transfer.log | 0.1 |
| 30 | surface/lead/plane_maps.py | logs/plane_maps.log | 74.9 |
| 31 | ruled/geometry/check_alpha.py | logs/check_alpha.log | 0.0 |
| 32 | ruled/geometry/check_cubic.py | logs/check_cubic.log | 0.7 |
| 33 | ruled/lead/check_support.py | logs/check_support.log | 0.4 |
| 34 | ruled/lead/simultaneous.py | logs/simultaneous.log | 205.7 |
| 35 | ruled/lead/verify_source.py | logs/verify_source.log | 0.0 |
| 36 | ruled/period/check_fourier.py | logs/check_fourier.log | 0.4 |
| 37 | ruled/sparse/check_triples.py | logs/check_triples.log | 0.0 |
| 38 | join/period/check_join.py | logs/check_join.log | 0.1 |
| 39 | join/period/check_join.py --csv | join/period/gram.csv | 0.1 |
| 40 | join/topology/check_angles.py | logs/check_angles.log | 0.0 |
| 41 | join/profile/profile_witness.py | logs/profile_witness.log | 0.6 |
| 42 | join/profile/profile_witness.py --csv | join/profile/witness.csv | 0.4 |
| 43 | join/check_transfers.py | logs/marked_transfers.log | 0.0 |
| 44 | join/check_section.py | logs/section.log | 0.7 |
| 45 | join/check_section.py --csv | join/tensor.csv | 0.7 |
| 46 | pencil/cylinder/check_cylinder.py | logs/check_cylinder.log | 0.4 |
| 47 | pencil/first/check_pencils.py | logs/check_pencils.log | 0.0 |
| 48 | pencil/lines/check_lines.py | logs/check_lines.log | 0.9 |
| 49 | pencil/lines/check_monodromy.py | logs/check_monodromy.log | 2.0 |
| 50 | pencil/check_forms.py | pencil/forms.csv | 1.9 |

No check is NUMERICAL-ONLY, FAILED, or NOT-RUN.

## What this does and does not establish

The Dec31f intake's finite verdict is strengthened: the five pencil checks
no longer rest only on our direct runs of the scripts at intake — the full
suite, including those five, now reproduces every shipped expected output
byte-for-byte from pristine sources on an independent machine, and the
tree's own SHA256SUMS verify. Upstream's finite-certificate suite at this
commit is internally reproducible end to end.

The scope limit is the one the claim ledger always applies: this is
upstream's instrument agreeing with upstream's recorded outputs, executed
by us — convergence, recorded as such, not an independent derivation of the
underlying mathematics. The suite checks finite arithmetic identities. The
Dec31f geometric claims the certificates support — the 27-line curve and
split-cylinder construction, its compactification and cohomological
identification, and the mixed-divisor prescription — remain **PEER CLAIM**,
paper-level, labelled "under review" by upstream itself. Leaf-92 obligation
(a) is unchanged: the first support map, the geometric realization of the
mixed divisor, and an independent period evaluation remain open. R3.H2
core, leaf 92, and the root remain OPEN; no computational evidence is
labelled proof.

Receipts: staging folder `dec31f-replay-20261231/` on the recurrence share —
`fr.tar.gz` (sha256 `9e20e533…`), `driver.py` (sha256 `990ec5cc…`),
`results.json` (sha256 `71688ee3…`), `suite.stdout` (sha256 `e5e7ecf5…`),
`suite.stderr` (empty), `driver.log`, `DONE.txt`. Executed on prod3
(host `tbi-production-3`), Dec 31, 2026.
