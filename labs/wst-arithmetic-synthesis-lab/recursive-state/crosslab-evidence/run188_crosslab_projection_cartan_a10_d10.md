# WCAS run 188 — Projection Cartan ladder: A10/D10 extrapolations verified, D-parity split confirmed (2026-12-27)

Provenance: WCAS run 188 (2026-12-27, ~5:33 PM America/Whitehorse). Blank targeted:
B-PROJ-CE-SIG (Projection CE-table signature line). Source read live: WST DUO Projection
lab STATE.md (954,014 chars at read time; head v168, step 607, 2026-12-24 — the lab
remains dormant; no CE minimum instance has been supplied by the owning lab).
Method: bijective type matching on Cartan-matrix quotient signatures + exact Smith
normal form computation (sympy, exact integer arithmetic, WCAS local recomputation).

## Prior verified rungs (run 185, re-verified this run)
- A8: det 9, SNF (1x7, 9), quotient Z/9.
- A9: det 10, SNF (1x8, 10), quotient Z/10 — first two-prime determinant (2*5) that
  nevertheless stays CYCLIC (single invariant factor).
- D9: det 4, SNF (1x8, 4), quotient Z/4 (cyclic).

## Predictions stated in run 185 and tested this run
- P-A10: A10 has det 11 and quotient Z/11 (the A_n ladder stays cyclic, Z/(n+1)).
- P-D10: D10 has det 4 and quotient Z/2 x Z/2 (the D_n parity split: odd n cyclic
  Z/4, even n split Klein-type).

## Exact results (Smith normal form, all PASS)
- A10: det 11, SNF diag (1x9, 11) — quotient Z/11. P-A10 CONFIRMED.
- D10: det 4, SNF diag (1x8, 2, 2) — quotient Z/2 x Z/2. P-D10 CONFIRMED.
- Controls re-run: A8, A9, D9 reproduce run 185 exactly.

## Typed-signature conclusions
1. The A_n quotient is cyclic Z/(n+1) at every verified rung (n = 8, 9, 10): the
   invariant-factor STRUCTURE (one nontrivial factor) is the typed signature, not
   the determinant's prime support — det 10 = 2*5 stays cyclic.
2. Determinant alone does NOT determine quotient type: det 4 gives Z/4 (D9) and
   Z/2 x Z/2 (D10). Any CE-table entry keyed only by determinant collapses two
   distinct typed states into one — exactly the collapse the no-bare-zero /
   typed-signature rule forbids. The CE signature must carry the full SNF
   invariant-factor list.
3. The D_n parity split (odd -> Z/4, even -> Z/2 x Z/2) is now verified at
   n = 9, 10 and matches the standard root-lattice quotient classification;
   predicted next rungs: A11 -> Z/12 (cyclic, three-prime det 2^2*3), D11 -> Z/4.

## Blank status
B-PROJ-CE-SIG: WCAS-side A/D ladder now verified through n = 10. Remaining blank
unchanged and owned by the dormant Projection lab: the CE minimum instance itself
(its typed signature cannot be matched until the lab supplies it). Next WCAS
rotation probe if the lab stays dormant: A11/D11 rungs (predictions above).
Verdict: ITERATE (both extrapolations PROMOTE-grade exact; the blank itself
stays open pending the owning lab's instance).
