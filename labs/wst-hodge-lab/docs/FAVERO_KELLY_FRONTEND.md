# Favero–Kelly Chern-character frontend

Source: Favero–Kelly, arXiv:2609.12759 (PDF sha256
`8fa40686a99146ab...`), Theorem 1.3 (=3.6), Theorem 1.7 (=3.12,
Villaflor), Griffiths Theorem 3.1, Conjecture 1.6.
Implementation: `src/favero_kelly_frontend.py`;
pipeline consumer: `src/geometric_innovation_gate.py`.

## Pipeline

```
algebraic object (sheaf / matrix factorization / complete
  intersection equations a_i, b_i with Q = sum a_i b_i)
-> exact identity verification (AB = BA = Q I, or Q = sum a_i b_i)
-> FK supertrace or Villaflor determinant  [cited FK theorem]
-> Jacobian-ring reduction (Fermat: delete exponents >= m-1)
-> Hodge-monomial coefficient projection (characters d_i + 1)
-> innovation gate vs certified span (exact Q rank / separators)
```

Acceptance tests implemented exactly:

- Griffiths degree for `H^{k,k}_prim` on a `2k`-fold:
  `(k+1)m - (2k+2)` (e.g. 93 at `m=33, k=2`).
- Hodge monomial count by DP (no enumeration; the `(33,2)` count
  exceeds 20000 and is reported without listing).
- Conjecture 1.6 form: a matrix factorization is a *complete*
  Fermat witness when every Hodge-monomial coefficient `c_d ≠ 0`;
  the frontend reports the missing count instead of asserting
  completeness from a sample.
- Positive control: the `w33` monomial projects to character
  `(1,4,16,22,25,31)` with coefficient 1; Jacobian-vanishing
  monomials (an exponent `>= m-1`) are deleted.

## Certificate schema (proposed witness fields)

| Field | Meaning |
|---|---|
| `variety` | degree `m`, dimension `2k`, defining `Q` |
| `object` | `matrix_factorization` {A,B} or `complete_intersection` {a_i,b_i} or `residue_polynomial` |
| `identities` | exact verification results for `AB=BA=QI` / `Q=sum a_i b_i` |
| `residue_polynomial` | FK output before reduction |
| `projection` | nonzero Hodge coefficients by character tuple |
| `innovation` | gate result vs the current certified span |
| `dependencies` | FK Thm 1.3/1.7, Griffiths residue isomorphism |

## Scope and limits

FK prove the degree-33 Fermat fourfold by pulling rational normal
scrolls back along a Shioda map to a loop cubic fourfold — not by
complete intersections. Follow-up 17 replayed that construction's
finite layer (`fk_degree33_replay`): the Shioda map exponent rows
pull the loop cubic `F_A` back to *exactly* `F_33` (common
Laurent factor 1, term permutation the identity), the residue
pullback monomial is `x0^18 x1^6 x2^12 x3^9 x4^27 x5^21` with
character `alpha=(19,7,13,10,28,22)`, the constant is
`1185921 = 33^4`, and `alpha` lies in the `w33` Galois orbit
(units 7,10,13,19,28 each send the `w33` multiset to the
`alpha` multiset). Remaining dependencies: BGM26 scroll generation (existence
of `S(0,4,5)` with nonzero coefficient), the BvGK12 §2.7 residue
pullback formula, and FK Proposition 4.4. This frontend
certifies the *output side* (residue polynomial -> character
coefficients -> innovation) and the CI/MF identity inputs.
Generating a sheaf or matrix factorization for an arbitrary
residual remains the open search problem (frontier items 18–21);
FK Remark 4.10 conjectures no Koszul factorization realizes the
new degree-33 monomial, so MF search must go beyond Koszul type.
Nothing here asserts existence.

SPDX-License-Identifier: MIT OR Apache-2.0
