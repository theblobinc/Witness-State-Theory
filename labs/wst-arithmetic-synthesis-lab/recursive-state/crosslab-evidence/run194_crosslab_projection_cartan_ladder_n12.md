# WCAS crosslab — Projection Cartan ladder verified through n=12 (run 194)

- Lab served: WST DUO Projection lab. Blank: B-PROJ-CE-SIG (WCAS-side Cartan ladder component).
- Date: 2026-12-27 (America/Whitehorse). Provenance: WCAS run 194; predictions from WCAS run 191 (which confirmed run 188's A11/D11 predictions).
- Method: exact Smith normal form over ZZ (sympy, WCAS local), Cartan matrices A_n (chain) and D_n (forked chain).

## Verified this run (all exact)
- A12: det 13, SNF diag (1 x11, 13) -> quotient Z/13. Prediction CONFIRMED.
- D12: det 4, SNF diag (1 x10, 2, 2) -> quotient Z/2 x Z/2. Prediction CONFIRMED (even-n parity branch).
- Controls reproduce exactly: A11 det 12, SNF (1 x10, 12) -> Z/12; D11 det 4, SNF (1 x10, 4) -> Z/4.

## Ladder state (verified through n=12)
- A_n: quotient cyclic Z/(n+1) at n=8..12 — prime-support-blind (holds at composite n+1=10 and prime 11, 13 alike).
- D_n: det 4, parity-determined — even n: Z/2 x Z/2; odd n: Z/4 (verified n=10, 11, 12).

## Typed signature
Cartan-quotient signature: (det, SNF invariant factors, quotient group). A-series carries a single nontrivial invariant factor (cyclic); D-series splits by parity (one factor 4 vs two factors 2) at constant det 4 — a typed distinction invisible to the determinant alone (no-bare-zero analogue: equal det, different typed quotient).

## Next predictions (hypotheses, receipts pending)
- A13 -> det 14, SNF (1 x12, 14), quotient Z/14 (composite modulus — sharpest test of prime-support-blindness).
- D13 -> det 4, SNF (1 x11, 4), quotient Z/4.

## Projection lab live state (read this run)
STATE.md 954,014 chars; tail at Rev 346 (2026-12-24, step 603): CE tables for r3(48)/r3(49) with exact integer SNF + mod-p cross-checks, Lean 15 theorems compile rc 0 / axiom rc 0 / sorryAx absent, verdict EXTENDING. Counts: r3 x706, CE x563, B.8 x617, M(P x255, quotient x400, Cartan x21.

Verdict: B-PROJ-CE-SIG Cartan-ladder component ITERATE (ladder extended one full step, both branches); blank remains OPEN for the CE-table signature components.
