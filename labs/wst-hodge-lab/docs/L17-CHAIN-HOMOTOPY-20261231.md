# L17 — chain homotopy of the scroll matrix factorization

Date: Dec 31, 2026. Work id: `hodge-l17-chain-homotopy-20261231`.
Lane: L17 (chain homotopy) of the peer 20-lane allocation, reconciled in
`docs/COORD-20LANE-INTAKE-20261231.md` §4/§6 (L17 was UNSTAFFED there).
Scope: the scroll / matrix-factorization line only — the explicit
homotopies behind the folded 9×9 matrix factorization of the scroll
S(2,2) inside the seed-555 quartic (follow-ups 40–42; review record
`docs/REVIEW-20261230-MF-COORDINATION.md`).

## 1. What was paper-level, and what this lane did

The folded factorization A·B = B·A = F·I₉ over ℚ was verified before
(FU42; independently replayed from the serialized witness by
`src/scroll_mf_verify.py`). But the factorization is *built* from
chain-homotopy data that existed only as solver outputs inside
`src/scroll_monad.py` at runtime:

- the first homotopy S1 (8×6, cubic entries),
- the second homotopy h2 (3×8, cubic entries),
- the second-order homotopy u (3×1, quartic entries) — computed inside
  `folded_matrix_factorization()` and never returned by any function;
  only the assembled A and B left the module.

The Dec 30 serialization lane serialized A, B and the supertrace
polynomial (`witnesses/scroll-mf-matrices.json`, schema
`scroll-mf-matrices/v1`, sha256
`e9e3d99230ab2944ad0398925c716ffb01b97661a2a11b470966aabc614bb0ad`),
not the homotopy blocks. This lane extracted the blocks back out of
that serialized witness (the Shamash block decomposition is documented
in the `folded_matrix_factorization` docstring), verified every
identity the blocks satisfy with independent arithmetic, and
serialized the full homotopy datum as a new witness file (§5) in a
form a Lean port can consume directly.

No peer in-flight file was modified; the serialized witness was used
read-only. The driver is this lane's own code (stdlib-only, own
polynomial arithmetic over ℚ and GF(p), imports nothing from the lab
tree), staged on the recurrence share at
`l17-chain-homotopy-20261231/driver.py` (sha256
`840a6953aa1c4ab45bac6825bf52566588ed38d9222017fda7bd9f53a1a5d63b`),
run detached on prod3 (pid 2921205) and vm1 (pid 1070315); receipts
`verdict-prod3.json` / `verdict-vm1.json` in the same staging folder
and landed in `results/` (§5).

## 2. The datum

Resolution (Eagon–Northcott, Betti 1, 6, 8, 3), terms
C0 = R¹, C1 = R⁶, C2 = R⁸, C3 = R³ over R = ℚ[x0..x5], twists
0, −2, −3, −4:

- φ (1×6): d1, the six scroll quadrics;
- ψ (6×8): d2, linear syzygies of φ;
- θ (8×3): d3, second syzygies;
- h0 (6×1): the quartic cofactors, F = Σᵢ φᵢ·h0ᵢ;
- S1 (8×6): homotopy at C1/C2;
- h2 (3×8): homotopy at C2/C3;
- u (3×1): second-order homotopy closing the folding.

Folded MF (Shamash): A = [[h0, ψ], [u, h2]] (rows C1+C3, cols C0+C2),
B = [[φ, 0], [S1, θ]] (rows C0+C2, cols C1+C3).

## 3. Identities — all verified exactly over ℚ, entrywise

Each identity was checked entrywise with the lane's own exact rational
arithmetic, on both nodes, with identical verdicts:

| id | identity | size | verdict |
|---|---|---|---|
| C1 | φ·ψ = 0 | 1×8 | PASS |
| C2 | ψ·θ = 0 | 6×3 | PASS |
| H1 | ψ·S1 + h0·φ = F·I₆ | 6×6 | PASS |
| H2a | θ·h2 + S1·ψ = F·I₈ | 8×8 | PASS |
| H2b | h2·θ = F·I₃ | 3×3 | PASS |
| U1 | θ·u + S1·h0 = 0 | 8×1 | PASS |
| U2 | u·φ + h2·S1 = 0 | 3×6 | PASS |
| MF | A·B = F·I₉ and B·A = F·I₉ | 9×9 | PASS |
| — | A, B rebuilt from the extracted blocks equal the serialized A, B | 9×9 | PASS |

F, recovered from the decomposition F = φ·h0 (the serialized witness
carries no separate F entry), is a homogeneous quartic with 99 terms;
the MF identities hold against exactly this F, which is the
consistency check tying the recovered F to the serialized A and B.

## 4. Measured graded data

Every block entry is homogeneous; measured entry degrees:

| block | φ | h0 | ψ | θ | S1 | h2 | u | F |
|---|---|---|---|---|---|---|---|---|
| entry degree | 2 | 2 | 1 | 1 | 3 | 3 | 4 | 4 |
| total terms | 12 | 126 | 27 | 16 | 1,220 | 556 | 292 | 99 |

The degrees are consistent with the resolution twists above and with
the homotopy degrees the folding requires (identity degrees 4, 4, 4
for H1/H2a/H2b; 5 for U1; 6 for U2). This measured table is the
block-level graded data for A and B (cf. the Dec 30 review's
assignment 3, which asked for the graded twist tables of the folded
pair).

## 5. Modular verification and landed artifacts

The full identity set (C1, C2, H1, H2a, H2b, U1, U2, both MF products)
was also verified over GF(p) for the lab's four scroll primes
p ∈ {10007, 10009, 10037, 10039}, by reducing the exact rational
entries mod p: **all four primes PASS all identities** (no denominator
in any block or in F is divisible by any of the four primes, so all
four reductions are applicable).

Landed in the tree, sha-verified on read-back:

- `results/l17-chain-homotopy-20261231.json` — the homotopy witness
  (schema `scroll-mf-chain-homotopy/v1`): F and all seven blocks as
  explicit polynomial matrices over ℚ in the same
  `[[exponent, "num/den"], ...]` entry format as the source witness,
  with shapes, roles, the identity list, the resolution twists, and
  the source-witness sha. sha256
  `75f350cde13a52386c75dbcce81759398257a946aced6e0025899f4683c76df3`.
- `results/l17-chain-homotopy-verdict-prod3-20261231.json`, sha256
  `a91fa954b70bba4901ff2f258513e5894e4d5c5cc62c56a008890acc20d8d140`.
- `results/l17-chain-homotopy-verdict-vm1-20261231.json`, sha256
  `c71f0be303429795c7f62390853a1acc3a7e44b56d51a2fb0cc3e43f725cfd71`
  (the two verdicts differ only in the node field).

For a Lean port, the witness file is the complete input: explicit
matrices, degrees, and twists for the resolution, the null-homotopy
(S1, h2), and the second-order homotopy u, with the nine identities
of §3 as the exact statements to formalize.

## 6. What remains paper-level — the precise missing data

The chain-homotopy layer *of the factorization itself* is now complete
and explicit. Two items adjacent to it remain at paper level, and
neither is a matrix over ℚ or GF(p) in the tree's scroll data:

1. **The comparison / sheaf identification.** Identifying
   E = coker B with the second syzygy sheaf Ω²_X(O_S)(4) (Dec 30
   review assignment 5) runs through the Eagon–Northcott basis
   identification of the resolution (assignment 4). The serialized
   ψ and θ are in solver-chosen syzygy bases (a nullspace basis from
   the construction code), **not** in Eagon–Northcott exterior-power
   bases. The precise missing datum is the explicit change-of-basis:
   invertible matrices over ℚ (in the graded degrees) conjugating the
   serialized resolution to the Eagon–Northcott model, in the same
   coordinates as `witnesses/scroll-mf-matrices.json`. Without it, the
   comparison chain maps — and with them the sheaf identification and
   the Chern predictions of the review's §5 — cannot be written in
   the serialized coordinates. Producing that change of basis is a
   finite linear-algebra task once the EN model's matrices are fixed
   in the same coordinates; the EN model itself is not in the tree.
2. **The supertrace normalization (Route B).** The Polishchuk–
   Vaintrob supertrace polynomial P is serialized and was replayed
   (Dec 30), but the comparison of P with the normalized Griffiths
   residue class — signs and normalization factors — is a
   normalization theorem, not a finite identity in the scroll data;
   it remains paper-level exactly as the Dec 30 review recorded.

## 7. Process notes

Two defects in this lane's own driver were found and fixed in-lane
(a degree-table shape error, and a list-nesting error in the GF(p)
denominator scan); the failed runs' logs are preserved in the staging
folder (`run-*.log`, `run2-*.log`, `run-dbg*.log`). Neither defect
touched the mathematics: the first complete identity evaluation
(diag3 probe, prod3) already returned A·B = F·I₉ true before the
final driver run, and the final runs on both nodes agree on every
check. Computational verification is recorded as such; nothing here
is labelled proof.
