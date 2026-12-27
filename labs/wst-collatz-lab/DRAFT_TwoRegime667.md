# DRAFT — Two-regime P2 lemma with k=1 handling (run 667, NOT compiled, NOT promoted)

Status: statement draft only, from receipts data/run666_boundary.json,
data/run667_margin107.json, data/run667_traj5384.json.

## Empirical basis (computational, stated bounds)
- Merge cluster (run 661/664): 107 classes; 1 terminal class (n0=1, ratio 1.0, margin 0);
  the other 106 genuine classes all have k>1 and R_g/U_Q >= 1.7472395084
  (argmin n0=63, k=34, A=54); only 1 genuine class has ratio < 2; 6 have ratio < 10.
- NO genuine k=1 class occurs in the merge cluster. The k=1 boundary instance
  (n0=9, word [2], U_Q=1, R_g=1, margin 0, run 666) is tight and terminal-flavoured:
  its least realizer is 1. It is NOT a merge-cluster member.

## Statement sketch (universal-k, lean-modular target)
Definitions as in the lab: for a genuine first-crossing word W at k* with
P=3^k*, D=2^A, S=S(W): U_Q(W) = S/(D-P) (U_Q-typed rational, D>P).

Lemma two_regime667 (DRAFT): for every genuine first-crossing word W:
  (i) k* = 1 case handled separately: the only k*=1 first-crossing word is [2]
      up to the a=2 class, with least realizer 1 (terminal); descent at crossing
      holds by the terminal realizer, NOT by R_g > U_Q (the bound is tight there).
  (ii) k* > 1, large-gap regime: if D-P >= P/9 (cap form, cf. Lean 074 draft line),
      then U_Q < 2D/(D-P) * ... [to be instantiated from Lean 087 S < 2D(D-P)]
      and R_g >= 3 > U_Q whenever U_Q < 3.
  (iii) k* > 1, small-gap/convergent regime: D-P razor-thin forces the least
      residue r = (D-S) P^{-1} mod 2D to modulus scale; claim R_g >= c * 2D / (D-P)
      shape [constant c to be extracted from the 106-class margin data; the
      observed floor ratio 1.7472395084 at (63,34,54) is the binding instance].

## Open inside the draft
- The exact small-gap constant and its proof (carry/valuation obstruction).
- Whether regime split threshold P/9 (from the 074 cap) is the right separator
  on the 106 genuine classes: to be checked against run667_margin107 rows.
