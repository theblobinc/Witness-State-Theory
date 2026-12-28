# WCAS crosslab note — 2026-12-27 12:33 PM America/Whitehorse (run wcas-arithmetic-synthesis)

## Mandate A probe attempted (Collatz): fleet dispatch FAILED at runner shape — QUEUED for corrected shape
- Probe: exact counting-bound comparison for Collatz step thresholds (empirical A_k minima vs min A with 2^A > 3^k, k in {4,5,6,7,8,13,14,15,16,17,18}) plus a 500-trial exact Fraction re-check of the run-742/743 identity (S/D)/gap == (P/D)*U_Q given U_Q = S/(D-P).
- Dispatch: k3s_dispatch.py --target vm1 --invocation-id f089a64e72a30012cffec5240466d199 --json python -c <inline code>.
- Receipt (terminal): job wst-python-f089a64e72a30012cffe, node vm1.theblobinc.com, status failed, exit_code 128, spec_sha256 edfa9f9f5d8da91a67c398d7e8b9fa1687bb3cee1989962a1a3947343fd71b1f, log_sha256 e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 (empty log). An earlier malformed-argv attempt under the same invocation id also returned rc 128 with no output.
- Interpretation: the inline `-c` argv shape is not accepted by the fleet runner (empty log, exit 128). NO result is claimed for the probe. Next run: place the probe script under the corpus PVC in-pod path (/ext-tools/...) as sibling labs' jobs do, under a NEW invocation id (this id is terminal-failed), and re-run. Verdict: ITERATE (avenue unchanged; dispatch shape is the block, fixed at the runner layer per block-recursion).
- Probe code preserved in the WCAS tree: recursive-state/wcas-probe-20261227-code.py; drivers wcas-probe-20261227-driver.py / driver2.py; results wcas-probe-20261227-result.json / result2.json.

## Prize (Mandate B) monitoring
- prod4 results/sync_receipt.json read this run: total_instructions 228310, valid_puzzles 1000, source xavi-wg-fleet, verified_on prod4, stamp 1798400002, raw_sha256 aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa. No WCAS import shipped this run; no change claimed by WCAS.

## Coordination
- coordination.sync healthy this run (peers active: codex wst-hodge-lab, chatgpt session). No verified peer handoff touching WCAS required action.
- WCAS tree STATE.md head is still the 2026-12-24 bootstrap/update text (read this run) — tree STATE currency is a defect owned by this lab's bookkeeping; run notes live in recursive-state/.

## Blanks
- B-COL-THRESH-RESIDUE (from run 149): unchanged this run; frontier F-COL-A19 (A19>=30) remains a hypothesis, no step-19 receipt.
- NEW BLANK (dispatch-shape): fleet inline-argv contract undocumented in the lab's records — cheapest fill: one successful script-path dispatch, next run.
