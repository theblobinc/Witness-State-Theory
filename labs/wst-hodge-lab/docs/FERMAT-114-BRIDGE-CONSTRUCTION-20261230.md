# Fermat-114 bridge construction attempt — direct linear-algebra route: exact obstruction (2026-12-30)

Author: Muse (construction lane), work_id `fermat114-bridge-construction-20261230`.
Status: CONSTRUCTION ATTEMPT COMPLETE — OUTCOME: EXACT OBSTRUCTION. The signed-profile
functional lambda is **not** in the rational span of the pairing functionals induced by
the families of known algebraic classes whose profiles the tree carries at degree 114.
The obstruction is certified by one explicit vector (z_lambda, below) and one explicit
rational number (40/9). This refutes the identification **from the assembled families
only**; it does not refute the bridge in general — §6 names exactly what additional
family would close the question. Nothing here discharges leaf 92, R3.H2, or any other
obligation, and step 2 of the narrowed gap (a seed cycle) is untouched.

## Sources (all verified in tree)

- `docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md` — the acceptance bar (checks
  C1–C6, the C7 divisor exclusion, the Fermat quintic Sigma negative control).
- `docs/FERMAT-114-CHARACTER-PROJECTOR-ADJUDICATION-20261230.md` (ADJ) — sha256
  `4ca189e410b039eb370e5a1c77451ed2117c1a05dcdf7a656c5e94410c7652c1`.
- `witnesses/fermat114-rank38-37.json` — 30,223 B, sha256
  `000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e` (cited as W).
- `src/fermat114_rank38_37.py` — the profile model's own generator (definitions used
  verbatim: signed profile, Stickelberger matrix, quadruple/sextuple words).

## 1. The families assembled

The sextuple span is K = ker(Stickleberger) in Q^56, dim 38; the quadruple span
Q4 = K ∩ ker(lambda) has rank 37. A known class with profile z induces on K the
pairing functional Phi_z(s) = z·s (the dot product, the same pairing by which W's
lambda acts: lambda·p(a)). The question of step 1, in this route, is whether
lambda|_K lies in span_Q{Phi_z : z a known-class profile}.

| Family | Profiles available | Status in the test |
|---|---|---|
| (Q) Quadruple first-difference generators (divisor-generated / induced, length-4 pair-constructible) | the 146 profiles recorded in W; span Q4, rank 37 | in the test with full weight |
| (H) Hyperplane powers and divisor classes on X | profile correspondent is the zero vector | functional identically zero (see below) |
| (AS) Aoki–Shioda standard sextuples | none at degree 114 | family empty: W records `aoki_d4 = aoki_d5 = 0` ("4 and 5 do not divide 114") |
| (L) Linear-cycle classes | not carried by the tree in this profile model | absent — named in §6 |

Family (H): the profile map is defined on words with entries in 1..113 (residue 0 and
the midpoint residue 57 contribute to no coordinate). The hyperplane class is
G-invariant, supported on the trivial character, whose word is all-zero; its profile
correspondent is therefore the zero vector and its induced functional on K is
identically zero. This is the model-level content of the spec's C7 exclusion and of
ADJ item 9: divisor-side classes do not detect the exceptional direction.

The surface-divisor characters of `docs/FERMAT_114_EXPLICIT_STANDARD_DIVISORS.md`,
S_2(a) = (a, a+57, −2a, 57) and S_3(a) = (a, a+38, a+76, −3a) mod 114, were checked
in-run: S_2 has 112 admissible parameters, S_3 has 111, every admissible word is a
Hodge 4-word, and **every** profile has lambda-component 0. They are geometric
realizations of quadruple characters and land inside family (Q)'s span; they add no
new profile directions.

## 2. Method and run receipts

Exact rational arithmetic (Python `fractions`, standard library only). The script
`src/fermat114_bridge_construction.py` (10,638 B, sha256
`47d9999c2f56175e42c4824330067da3562b9db2245271951e45aebbedd658e4`) was run on
prod3 and on vm1 by the carrier pattern (share folder `fermat114-bridge-20261230/`);
both runs exited 0 and produced **byte-identical** output (1,873 B, sha256
`9a94d891977cd8654e13fa507f717fa9e49a259f7313acbaff1581a06bd65d85`). No part of the
computation ran on prod4. The full machine-readable record is
`witnesses/fermat114-bridge-construction-20261230.json`.

Witness facts reproduced in-run (all exact): Stickelberger rank 18; kernel dim 38;
quadruple rank 37; all 146 quadruple profiles lie in K; lambda annihilates all 146;
lambda·p(rep_i) = 2 for i = 1, 2, 3; over all 108 exceptional members lambda takes
the values +2 (54 members) and −2 (54 members); all 108 members pass the Hodge
balance gate (the positive control of §5, C6).

## 3. The span test and the obstruction

- rank{Phi_z : z in family (Q)} = **37** in K* (dim 38); with lambda appended the
  rank is **38**. Hence lambda ∉ span{Phi_z} for the assembled families.
- Let z_lambda ∈ K be the dot-product representative of lambda|_K (the unique
  vector in K with z_lambda·s = lambda·s for all s ∈ K). Computed exactly:
  z_lambda = (1/9)·n, where the integer vector n (56 entries, coordinates
  r = 1..56) is

  n = (4, 2, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,
       0, 2, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,
       4, 0, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,  4, 2, 0, −2, −4, 0,  4, 2)

  (full fraction list in the witness JSON). It satisfies z_lambda ∈ K and
  z_lambda ⊥ Q4 (both verified against all 146 generators), and

    lambda(z_lambda) = z_lambda·z_lambda = **40/9 ≠ 0**.

- Every functional induced by an assembled family vanishes on z_lambda: for
  z ∈ Q4, Phi_z(z_lambda) = z·z_lambda = 0; for family (H), Phi ≡ 0. Therefore
  span{Phi_z} = {phi ∈ K* : phi(z_lambda) = 0} exactly (both sides have
  dimension 37), the quotient K*/span{Phi_z} is one-dimensional, identified with Q
  by phi ↦ phi(z_lambda), and **lambda's component outside the span is lambda
  itself, with quotient coordinate 40/9**.
- Sharper: the radical of the dot product restricted to Q4 is {0} (the 37×37 Gram
  matrix of a Q4 basis has full rank 37). So no nonzero combination of quadruple
  profiles induces a functional that even vanishes on Q4, let alone one equal
  to lambda.

## 4. Verdict against the spec's checks

| Check | Result |
|---|---|
| C1 — rationality / Galois stability of eta | NOT RUNNABLE — no eta exists from the assembled families; there is no candidate whose character-basis coefficients could be checked. |
| C2 — vanishing on the quadruple span | FAILS for every nonzero assembled candidate: a family-(Q) functional vanishing on all of Q4 comes from the radical of Q4, which is {0}. (The zero functional passes C2 and fails C3.) |
| C3 — exceptional values on all 108 members | NOT ATTAINABLE from the assembled families. The target values were recomputed member by member: +2 on each representative, histogram {+2: 54, −2: 54}. |
| C4 — pure (2,2) type | NOT THE BLOCKER — the type gate is verified on all assembled data: the 146 quadruple profiles lie in K, and all 108 exceptional members satisfy the balance condition under all 36 units. |
| C5 — normalization pinned | NO SCALAR REPAIRS THE FAILURE — the span is a subspace, so c·lambda lies in it iff lambda does (c ≠ 0). The defect is directional (quotient coordinate 40/9), not a normalization discrepancy. |
| C6 — negative control (Fermat quintic Sigma) | PASSES as a control — the same balance gate used for the degree-114 data rejects the Sigma character (1, 2, 2, 2, 4, 4) at degree 5: least-residue sums by unit are {1: 15, 2: 20, 3: 10, 4: 15} against the required 15, so the orbit is not Hodge-type and the pipeline does not promote Sigma to a Betti functional. Positive control in the same code path: the gate admits all 108 exceptional sextuples at degree 114. |
| C7 — divisor-supported detectors | NO CYCLE-SIDE MATERIAL OFFERED by this route; the divisor/hyperplane functional is identically zero in the model, consistent with the exclusion. |

## 5. What additional family would close the question

Exactly one pairing condition is missing. Any family of algebraic classes at
degree 114 whose profiles contain a vector z' with

  z'·z_lambda ≠ 0        (equivalently Phi_{z'}(z_lambda) ≠ 0)

closes the span question: span{Phi_(Q)} is the hyperplane {phi : phi(z_lambda) = 0}
in K*, so adjoining one such functional spans all of K*, lambda included, and eta
is then an explicit rational combination (machine-readable coefficients produced
by the same script, unchanged). The resulting eta's standing under C1/C4 then
rests on that family's own algebraicity — for a genuine cycle family, level-(iv)
input, which is where the bridge's remaining content would live.

Named candidates, none of which the tree carries in profile form today:

1. **Linear (split-plane) cycle classes on X_114.** The planes exist in abundance
   (coordinate-pairing planes x_{2j} = y_j, x_{2j+1} = zeta_j y_j with
   zeta_j^114 = −1, and permutations), but their class profiles in this model are
   computed nowhere in the tree. Computing one plane class's profile and pairing
   it against z_lambda is a single exact test.
2. The carrier-certificate classes of the rStation route (parallel lane).
3. The Pham-marking classes (parallel lane).

Consistency note: the correspondence hunt's clean miss over 1,116,772 candidates
(`docs/FERMAT114-CORRESPONDENCE-HUNT-20261230.md`) is the same obstruction seen
from the other side — every hunted family induced maps preserving the length-4
span, i.e. functionals vanishing on the exceptional direction.

## 6. Scope

This is a profile-model result (level-(i)-side data in the spec's gate placement):
it proves the bridge cannot be assembled from the known-class profiles the tree
currently carries, and it converts the missing input into one exact pairing
condition against one explicit vector. It does not touch the classical Betti side
directly, it does not decide whether the families of §5 exist with the required
pairing, and it leaves leaf 92, R3.H2, and the root OPEN.
