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
complete intersections. Replaying that specific construction
(scroll equations, Shioda map (4.3), Props. 4.3–4.4) is the next
FK work package; this frontend currently certifies the
*output side* (residue polynomial -> character coefficients ->
innovation) and the CI/MF identity inputs. Generating a sheaf or
matrix factorization for an arbitrary residual remains the open
search problem (frontier items 18–21); nothing here asserts
existence.

SPDX-License-Identifier: MIT OR Apache-2.0
