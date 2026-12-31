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

Why degree 114 cannot diverge: there the sextuple span has rank 38 = dim K, so a functional annihilating the quadruple span either annihilates K and the sextuple span together, or neither. The two selection tests coincide, and both scripts reproduce the control (dim K 38, quadruple rank 37, 108 exceptional in 3 orbits of 36, conductor 3, γ² = −3). The tests diverge exactly when the sextuple span is a **proper** subspace of K with quotient dimension ≥ 1 over the quadruple span — at 228: ranks 75 (quad) < 76 (sext) < 77 (K). The spare kernel direction (dim K − sextuple rank = 1) is what admits a K-detecting but sextuple-blind separator, and the landed script's basis order happened to select one.

## Which criterion is the tree model's own

The tree model (`src/fermat114_rank38_37.py`) defines the exceptional set through its separator λ, with λ required to separate the sextuple quotient: it is constructed from the annihilator of the quadruple span subject to pairing nontrivially with K, **and then used exactly as the functional whose unequal values on same-group triples enumerate the exceptional sextuples** — the model's own census is the statement that this λ sees the sextuple span (at 114 its values on the exceptional sextuples are the recorded λ = ±2 data, and the sextuple span there equals K). The invariant content of the model's definition is the quotient **sextuple span / quadruple span**: a sextuple is exceptional iff its profile lies outside the quadruple span, equivalently iff some (hence, when the quotient is 1-dimensional, every) sextuple-detecting separator assigns it a nonzero value. The seed lane's criterion — quotient dimension first, functionals filtered to those not annihilating the sextuple span, pattern-independence across all such functionals verified — is that definition, made basis-independent. The landed Q4 script's weaker test (not annihilating K) is a strictly weaker condition that agrees with the model's definition at 114 and at every degree where sextuple span = K or quotient dimension = 0, but is not equivalent in general.

**Adopted reading (going forward):** exceptional structure at a degree is decided by the sextuple-span/quadruple-span quotient, with the separator required to not annihilate the sextuple span and the induced pattern verified independent of the separator choice (the seed lane's criterion). Reason: it is the tree model's own definition, it is basis-independent, and the weaker K-test is demonstrably capable of returning a false empty census (degree 228 is the counterexample). Any future probe using a single separator must verify the separator does not annihilate the sextuple span before an empty census is recorded.

## Verdicts per degree, under each criterion

| degree | dim K | quad rank | sext rank | quotient dim | weak K-test (landed Q4 script) | adopted quotient criterion (seed lane) |
|---|---|---|---|---|---|---|
| 114 (control) | 38 | 37 | 38 | 1 | 108 exceptional, 3 orbits of 36, HOLDS (conductor 3, γ²=−3) | identical — criteria coincide (sext span = K) |
| 57 | 10 | 9 | 9 | 0 | 0 exceptional | 0 exceptional — agreement survives both criteria |
| 76 | 19 | 18 | 18 | 0 | 0 exceptional | 0 exceptional — run under the seed criterion for this reconciliation (cross-node byte-identical, sha `ef4afdf6ba57a3ad1f88d2938e233dc5b01a425e15f9730fa73987b62fa397b3`), agreement survives both criteria |
| 171 | 31 | 28 | 28 | 0 | 0 exceptional | 0 exceptional — agreement survives both criteria |
| 228 | 77 | 75 | 76 | 1 | 0 exceptional (**artefact**: the selected separator annihilates the sextuple span) | **108 exceptional sextuples in 3 orbits of 36**, λ histogram {+2: 54, −2: 54}, conductor-3 character, γ² = −3 — the γλ phenomenon DOES arise at 228, on the ×2 images of the degree-114 exceptional set |

At 57, 76 and 171 the quotient dimension is 0, so no functional of either kind can detect an exceptional sextuple, and both lanes' "no exceptional structure" verdicts stand under both readings. At 228 the verdict under the adopted reading is reversed: the exceptional structure exists and carries the same conductor-3 twist as at 114. Note the scope honestly: the 228 exceptional sextuples are exactly the imprimitive (collective gcd 2) lifts of the 114 set — the ×2 power-map images — so degree 228 presents no *new primitive* exceptional structure; what it shows is that the γλ phenomenon propagates along the ×2 lift, which the landed probe's headline ("specific to degree 114") understated.

## Reconciliation run (this work_id)

Script `recon228_check.py` (sha256 `fb66088999e60fff9312b6e5a76b823787d9fc92b66f75a19ab46b27a32afe7a`), retained on the recurrence share in `fermat114-seed-search-20261230/` with outputs `out-recon228b-{prod3,vm1}.json`. Exact integer arithmetic; the Q4 script's selected 228 functional was loaded verbatim from the landed results JSON (`lam228-q4.json` on the share), not transcribed. Results (cross-node byte-identical, output sha256 `8d03f77a96a305744bb62c762569a4213f48fc9acba1b565d72fc0bb1ca2d754`):

- dim K = 77; the landed script's λ is nonzero on kernel basis vectors (passes the weak test) and annihilates the quadruple span — and **annihilates the sextuple span** (all first-difference sextuple profiles), while the seed lane's functional annihilates the quadruple span and does not annihilate the sextuple span.
- Full triple-group census at 228: under the landed script's λ, 0 exceptional sextuples; under the seed functional, exactly 108, histogram {+2: 54, −2: 54}, orbit sizes [36, 36, 36].
- Every one of the 108 has all entries even and entry-gcd exactly 2 (the ×2-lift property).

An earlier run of the same check (`out-recon228-{prod3,vm1}.json`, sha256 `4a803f34831b02a12cd1bc354675e0b8c571dd592a012c2d203ba1f081b5506d`) used a hand-transcribed copy of the landed λ with one coordinate off by one (index 76 for 75) and is **superseded**; its functional-independent results (108 count, histogram, orbits, gcd) agree with the corrected run.

## Corrections landed with this addendum

- This addendum: `docs/CONDUCTOR-TWIST-228-RECONCILIATION-20261230.md`.
- A dated correction appended to `docs/CONDUCTOR-TWIST-GENERALITY-PROBE-20261230.md` (original text untouched): its degree-228 line is corrected under the adopted reading, and its summary reading ("in this profile model the γλ phenomenon is so far specific to degree 114") is qualified — the phenomenon also arises at 228 on the imprimitive ×2 lifts; no new primitive exceptional structure was found at any probed neighbour degree.
- The Q4 item in `docs/BACKEND-WORK-QUEUE-20261230.md` corrected: the 228 verdict reads 108 exceptional sextuples under the adopted quotient criterion, with the landed script's empty census recorded as a separator-selection artefact.
- STATE.md pointer appended (marker `conductor-twist-228-reconciliation-20261230`).

All results are exact computational evidence at the stated degrees, not proof.
