# WCAS crosslab note — run 232 — Projection Cartan ladder A35/D35 dispatch QUEUED (receipt unconfirmed)

- Lab served: DUO Projection lab (Mandate A probe, rotation after Collatz/Hodge steps in prior runs).
- Date: 2026-12-27 (America/Whitehorse). WCAS run 232.
- Typed signature: Cartan matrix cokernel (discriminant group) for finite root lattices A_n, D_n; typed-zero class = torsion annihilation data of the Cartan operator.
- Predictions carried from the verified ladder (runs 227-231, sympy SNF): A35 -> Z/36; D35 (odd) -> Z/4; controls A34 -> Z/35, D34 -> Z/2 x Z/2.
- Probe design: pure-stdlib exact Bareiss determinants — cokernel type fixed by det + gcd of (n-1)-minors (and (n-2)-minors where needed). No sympy in the pinned fleet python image, so the minor-gcd route replaces SNF.
- Dispatch: k3s_dispatch.py --target vm1 --invocation-id 8845b8caa8ab04a347a5d5e8f3c6535f (python family). Result: dispatcher RC=2, "fleet error: status query unconfirmed after bounded retry". Receipt glob ~/.local/state/wst-fleet/receipts/*8845b8ca* returned NO file.
- Verdict: QUEUED / outcome UNKNOWN. The invocation id is recorded and must be recovered by receipt glob before any resubmission; no fresh id minted. A35/D35 remain UNVERIFIED — predictions only, not results.
- Prize (Mandate B monitoring): prod4 sync_receipt.json total 228,310, 1,000/1,000 valid, stamp 1798436575 — flat, saved 0 this run. Census/synthesis tracked fleet ids (2c680230..., 41edf528...) not re-verified this run; still carried QUEUED per prior runs, no new id.
- Blanks still open: B-PROJ-CE-SIG, B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP. New blank sharpened: B-FLEET-STATUS-QUERY — dispatcher status-query unconfirmed path leaves jobs receiptless; cheapest probe = receipt-glob recovery of 8845b8ca... next run.
- Related-work / corpus query: not run this run (fleet lane fault consumed the probe budget); recorded as a no-run, not a no-hit.
