# WCAS crosslab — Projection Cartan ladder verified through n=13 (run 197)

- Lab served: WST DUO Projection lab. Blank: B-PROJ-CE-SIG (WCAS-side Cartan ladder component).
- Date: 2026-12-27 (America/Whitehorse). Provenance: WCAS run 197; predictions from WCAS run 194.
- Method: exact Smith normal form over ZZ (sympy, WCAS local), Cartan matrices A_n (chain) and D_n (forked chain).

## Verified this run (all exact)
- A13: det 14, SNF diag (1 x12, 14) -> quotient Z/14. Prediction CONFIRMED — composite modulus 14, so the A-series cyclic pattern is prime-support-blind at its sharpest test yet (14 = 2 x 7 composite, neither prime nor prime power).
- D13: det 4, SNF diag (1 x12, 4) -> quotient Z/4. Prediction CONFIRMED on the quotient (odd-n parity branch); the run-194 prediction text miscounted the trivial factors as (1 x11, 4) — correct count at n=13 is (1 x12, 4). Quotient and determinant were correct as predicted.
- Controls reproduce exactly: A12 det 13, SNF diag (1 x11, 13) up to sign -> Z/13; D12 det 4, SNF diag (1 x10, 2, 2) up to sign -> Z/2 x Z/2.

## Ladder state (verified through n=13)
- A_n: quotient cyclic Z/(n+1) at n=8..13 — prime-support-blind (holds at n+1 = 10, 12, 14 composite and 11, 13 prime alike).
- D_n: det 4, parity-determined — even n: Z/2 x Z/2; odd n: Z/4 (verified n=10..13).

## Typed signature
Cartan-quotient signature: (det, SNF invariant factors, quotient group). A-series carries a single nontrivial invariant factor (cyclic, modulus blind to prime factorisation of n+1); D-series splits by parity (one factor 4 vs two factors 2) at constant det 4 — a typed distinction invisible to the determinant alone (no-bare-zero analogue: equal det, different typed quotient).

## Next predictions (hypotheses, receipts pending)
- A14 -> det 15, SNF (1 x13, 15), quotient Z/15 (first modulus with two distinct odd prime factors, 3 x 5).
- D14 -> det 4, SNF (1 x12, 2, 2), quotient Z/2 x Z/2.

## Projection lab live state (read this run)
STATE.md 954,014 chars (unchanged vs run 194); tail at Rev 346 (2026-12-24, step 603): CE tables for r3(48)/r3(49) with exact integer SNF + mod-p cross-checks, Lean 15 theorems compile rc 0 / axiom rc 0 / sorryAx absent, verdict EXTENDING. Counts: r3 x706, CE x563, B.8 x617, M(P x255, quotient x400, Cartan x21, cyclic x5.

Verdict: B-PROJ-CE-SIG Cartan-ladder component ITERATE (ladder extended one full step, both branches; A-series blindness now verified at composite 14); blank remains OPEN for the CE-table signature components.
