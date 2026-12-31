# Q4 degree-228 reconciliation addendum (Dec 30, 2026)

**Item.** Backend work queue Q4 (conductor-twist generality probe). work_id: hodge-q4-228-reconcile-20261230. This addendum reconciles a material discrepancy between two of the lab's own lanes at degree 228. It does not rewrite the original probe doc (`docs/CONDUCTOR-TWIST-GENERALITY-PROBE-20261230.md`); a dated correction is appended to that doc separately, and the Q4 queue item is corrected in place.

## The conflict

Both results are ours; both are cross-node byte-identical on prod3 and vm1.

- **Landed Q4 verdict** (script `src/conductor_twist_probe_q4.py`, sha256 `8ac73a66d4635d0af6ae78ff636121e0e5871a84c9a5410f9149c068c1d15eaa`; output `results/conductor-twist-probe-20261230.json`, sha256 `c4de77643018f059571d41f63e5b57625031404832f0ee5d477f9dce53a348f6`): degree 228 — dim K = 77, quadruple rank 75, **0 exceptional sextuples, NO EXCEPTIONAL STRUCTURE**.
- **Seed-search lane's independent run** (script `q4_probe.py`, sha256 `fe6f7e3d81310855df518b14f32e01e7143c882357b69202352fbfa2f86e63a6`; outputs retained on the recurrence share at `fermat114-seed-search-20261230/out-q4-228-{prod3,vm1}.json`, sha256 `6b89c8ebececc4cc4651974e2f20b9267b20f335d71f269ef58736d550d9849b`): degree 228 — kernel dim 77, quadruple rank 75, **sextuple span rank 76, quotient dimension 1, exactly 108 exceptional sextuples in 3 orbits of 36**, λ histogram {+2: 54, −2: 54}, conductor-3 pattern, γ² = −3 verified in ℚ(ζ₂₂₈). The 108 are the ×2 power-map images of the degree-114 exceptional representatives.

## The exact point of divergence: which functional is allowed to testify

Neither script applies a primitivity filter. Both enumerate triples over all residues `1..M` (`combinations_with_replacement(range(1, M), 3)`) and form sextuples `word(a, b)` from triples in the same packed-key balance group, exactly as the tree model `src/fermat114_rank38_37.py` does. The seed lane's hypothesized cause — a primitivity/gcd filter — is **not** the cause: no such filter exists in either script. (The degree-228 exceptional sextuples do all have collective gcd exactly 2 — every entry even, entry-gcd set {2}, verified in the reconciliation run below — but that is a property of the set, not a filter applied to it.)

The divergence is the **selection test for the separating functional λ** in `ann(quad span)`:

- **Landed Q4 script** (`src/conductor_twist_probe_q4.py`, in `analyze`): take the annihilator basis of the quadruple span (its own `left_annihilator` / rref nullspace order) and select the **first** basis vector `v` with

  > `if any(dot(v, k) != 0 for k in K)` — i.e. λ must merely **not annihilate the kernel K**.

  At degree 228 the selected functional is the sparse vector with (1-based) coordinates 19↦2, 38↦2, 57↦1, 76↦1. The reconciliation run verifies: this λ annihilates the quadruple span, does not annihilate K (it is nonzero on kernel basis vectors), **and annihilates the entire sextuple span**. A functional that annihilates every sextuple profile forces equal λ-values on both triples of every same-group pair, so the census it induces is empty *by construction*. The script then records "separator exists but no exceptional sextuples."

- **Seed lane's script** (`q4_probe.py`, in `probe`): compute the sextuple span first; quotient dimension = sextuple span rank − quadruple rank. Then filter the annihilator basis to functionals that **detect the sextuple span**:

  > `if any(dot(v, p) != 0 for p in sex_list): funcs_all.append(primitive(v))`

  At degree 228 it finds 11 such functionals, takes the first as canonical, and verifies the induced value pattern is independent of the choice among them (`pattern_independent_of_functional_choice: true`). The census under any of them gives the same 108 exceptional sextuples.

Why degree 114 cannot diverge: there the sextuple span has rank 38 = dim K, so a functional annihilating the quadruple span either annihilates K and the sextuple span together, or neither. The two selection tests coincide, and both scripts reproduce the control (dim K 38, quadruple rank 37, 108 exceptional in 3 orbits of 36, conductor 3, γ² = −3). The tests diverge exactly when the sextuple span is a **proper** subspace of K with quotient dimension ≥ 1 over the quadruple span — at 228: ranks 75 (quad) < 76 (sext) < 77 (K). The spare kernel direction (dim K − sextuple rank = 1) is what admits a K-detecting but sextuple-blind sep