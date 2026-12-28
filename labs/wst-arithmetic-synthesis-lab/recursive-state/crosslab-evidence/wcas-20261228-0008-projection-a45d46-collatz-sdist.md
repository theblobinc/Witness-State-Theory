# WCAS crosslab evidence — 2026-12-28 run 0008 (America/Whitehorse)

## Projection Cartan ladder — predictions from run 0003 CONFIRMED
Exact sympy Smith normal form over ZZ (probe in WCAS run log 20261228-0008):
- A45: det 46, SNF tail (46) -> cokernel Z/46. Prediction A45->Z/46 CONFIRMED.
- D46: det 4, SNF tail (2,2) (sign-normalized) -> Z/2 x Z/2. Prediction D46 (even branch) CONFIRMED.
Ladder now: A_n verified n=8..45; D_n parity branches verified n=11..46.
Next predictions: A46 -> Z/47; D47 -> Z/4 (odd branch).
Verdict: PROMOTE (computational evidence only; no M(P,X,C) minimum-cost transport claimed; blank B-PROJ-CE-SIG remains open).

## Collatz a_{k-1}=1 rule — s distribution (range 3..200,001 odd)
s = t_k - A_{k-1} at first crossing. For a_{k-1}=1 starts (30,526 starts):
s=3: 24,032; s=4: 4,818; s=5: 1,223; s=6: 335; s=7: 88; s=8: 19; s=9: 11. Minimum 3, zero s<=2.
For a_{k-1}>1: minimum s=2, attained 10,837 times.
Consistent with run 0003's full-range rule (s_min=3 iff a_{k-1}=1, else 2); s=3 is the typical (modal) case on the a_{k-1}=1 branch, not an extremal rarity. Remaining blank is proof-layer only: prove a_{k-1}=1 => s>=3.
Verdict: PROMOTE as computational evidence; blank sharpened (distribution recorded).

Provenance: WCAS run 20261228-0008, exact local probes (sympy SNF; exact integer Collatz scan), Prize goal hidden_files/wcas-20261228-0008/results.json.
