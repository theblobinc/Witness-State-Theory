# Cartan ladder: closed-form replacement for rank-by-rank scans

Scope: ordinary symmetric simply-laced Cartan matrices, A_n numbered along the path, D_n (n >= 4) numbered along the chain 1,...,n-2 with leaves n-1,n attached to n-2. M denotes the **unsigned** minor deleting row 1 and column n; P denotes the principal minor deleting row/column 1. F2 ranks use the exact reduction of these integer matrices. Production ref_cartan.py uses the stated graph numbering. Confirm the principal/minor extraction conventions before adoption.

| Family | determinant | M | P | rank over F2 |
|---|---|---|---|---|
| A_n, n >= 2 | n+1 | (-1)^(n-1) | n | n if n even, n-1 if n odd |
| D_n, n >= 5 | 4 | 2(-1)^(n-1) | 4 | n-2 if n even, n-1 if n odd |

D_4 also has P=4 (remaining three-vertex path A_3).

## Proof
A_n determinant recurrence d_0=1, d_1=2, d_n=2d_(n-1)-d_(n-2) gives d_n=n+1. Deleting the first vertex leaves A_(n-1). Inverting on the last basis vector gives x_i=i/(n+1), which satisfies each row directly, so (C^-1)_(1,n)=1/(n+1). By Cramer's rule and symmetry the unsigned minor M is (-1)^(n-1) det(C) (C^-1)_(1,n), giving the stated result.

For D_n, eliminate the two leaves by Schur complement of the diagonal block 2I_2. The remaining path of length n-2 has diagonal (2,...,2,1), off-diagonals -1. Its determinant is (n-2)-(n-3)=1 by the same recurrence. Multiply by det(2I_2)=4. The first-vertex deletion leaves D_(n-1), or A_3 for n=4. Solving Cx=e_n gives x_i=i/2 for 1<=i<=n-2, x_(n-1)=(n-2)/4, x_n=n/4. Substitution in the chain, fork and leaf equations verifies this exact solution. Thus (C^-1)_(1,n)=1/2 and Cramer's rule gives M.

Over F2 the diagonal vanishes and every edge contributes 1. On A_n, the first equation x_2=0 and intermediate recurrence x_(i+1)=x_(i-1) force all even coordinates zero and all odd coordinates equal a; the terminal equation x_(n-1)=0 forces a=0 exactly for even n. For D_n the chain recurrence likewise sets even coordinates zero and odd coordinates a (for n=4 this is just x_2=0). The leaf equations impose x_(n-2)=0, forcing a=0 exactly for odd n. The fork equation is x_(n-3)+x_(n-1)+x_n=0, leaving one free leaf bit in either parity. Hence nullities are 2 for even n and 1 for odd n. No numerical extrapolation is needed.

## Next two predictions
A_547: det 548, M +1, P 547, GF(2) rank 546, nullity 1.
D_548: det 4, M -2, P 4, GF(2) rank 546, nullity 2.

These are elementary classical identities, not novel Cartan theory. Their contribution to WCAS is to replace an unbounded empirical ladder for exactly these fields with a symbolic invariant, retaining C/Python tests as implementation-regression controls. Do not infer any broader WST/Hodge/Collatz theorem. If implementation conventions differ, adjust the comparison before qualifying.

Independent local exact SymPy determinant/minor calculations and binary elimination reproduced all 168 field checks across both families, n=4..24.
