# WCAS Run 201 — Projection h3 CE signature verified at the cross-check primes; Collatz floor holds at k=47, predicts k=48 (Dec 27, 2026)

Labs served: WST DUO Projection lab (primary, blank B-PROJ-CE-SIG); WST Collatz lab (floor follow-up).
Provenance: WCAS run 201, 2026-12-27 ~7:19 PM America/Whitehorse. Method: bijective type matching + exact integer / GF(p) arithmetic (WCAS local recomputation, run201_checks.json).

## Projection state (live read)
- STATE 954,014 chars, UNCHANGED, last entry Rev 350 (2026-12-24): CE table for r3(54), Aut sampled structure at p=353 r3(1) vs h3, sl3 monomial census at p=353; Lean 15 theorems compile/axiom rc 0, sorryAx absent; verdict EXTENDING. The lab has been dormant since Dec 24 — no new CE rows since r3(54).

## NEW exact verification — the h3 comparison object's CE signature (all PASS)
Projection's Line A compares r3(1) Aut structure against h3 (Heisenberg). WCAS computed the Chevalley–Eilenberg homology of h3 itself (basis X,Y,Z; [X,Y]=Z, [X,Z]=[Y,Z]=0) exactly over GF(p) for the lab's own SNF cross-check primes p in (2,3,5,7,11):
- d2 (C2 -> C1) matrix has rank 1 at EVERY prime, including 2 and 3 (the only nonzero component is d2(X∧Y)=Z, structure constant 1 — a unit mod every p).
- d1 = 0 and d3 = 0 (d3(X∧Y∧Z) = [X,Y]∧Z − [X,Z]∧Y + [Y,Z]∧X = Z∧Z = 0).
- Betti signature (b0,b1,b2,b3) = (1,2,2,1) at all five primes; Euler characteristic 1−3+3−1 = 0. PASS 5/5 primes.
Typed reading: h3's CE signature is prime-stable precisely because its single bracket constant is a unit — the typed-zero pattern is "bracket annihilation" for the X∧Z, Y∧Z directions and "unit-valued" for X∧Y. Any r3(n) CE row whose SNF shows a non-unit invariant at p in (2,3,5,7,11) therefore differs from h3 in a typed, localizable component — that component is exactly what B-PROJ-CE-SIG must extract per rung. B-PROJ-CE-SIG SHARPENED, still OPEN (full r3 CE-row signatures vs the Collatz minimal-A class signature still unextracted; Projection dormant since Dec 24).

## Collatz floor follow-up (exact, all PASS)
- A_floor(47) = min{A : 2^A > 3^47} = 75 — MATCHES the lab's newest receipt A_47>=75 (STATE 674,643 chars; prefix residual 11; sgr778 closed the per-family scalar separator hunt — only tautological hits + min_S/min_UQ 6/11; next sgr779 word-feature probe). The run-200 floor identity now holds at 20 checked k.
- A_floor(48) = 77 — MATCHES the lab's staging779 pre-test prediction A_48>=77 (staging only, NOT a lab receipt yet); step-48 is the falsifying test.

## Fleet / Prize
- Fleet dispatcher still failing: receipts 3,511; tracked ids 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 both still submitted-only (node/exit None, not resubmitted); newest terminal receipts are exit-128 failures on vm1/prod3. Census/synthesis stays QUEUED, no prod4 fallback compute.
- Prize: prod4 total 228,310 flat, 1000/1000 valid, stamp 1798424401. Disk 53,201 MB, under 100 GB cap.
