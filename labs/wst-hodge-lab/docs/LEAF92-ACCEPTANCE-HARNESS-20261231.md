# Leaf-92 step-2 acceptance harness — checks A1–A4, built and self-tested (Dec 31, 2026)

- Work id: `fermat114-acceptance-harness-20261231`
- Lane: Muse (tbi), checker lane for leaf 92 (`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`), Dec 31, 2026 (America/Whitehorse)
- Scope: this record builds and self-tests the acceptance checker for the leaf-92 step-2 realization obligation. It constructs no cycle, discharges no part of step 2, and changes no standing state: leaf 92, R3.H2, and the root remain OPEN.

## 1. Source documents, and a filename correction

The lane brief named the obligation document as `docs/LEAF92-GAMMA-LAMBDA-STEP2-AMENDMENT-20261231.md` and the seed records as `docs/FERMAT-114-PHAM-WITNESS-20261231.md` and `docs/FERMAT-114-CARRIER-CERTIFICATE-20261230.md`. None of those three filenames exists in the tree (verified by direct listing and search). The documents that carry the named content are:

- The obligation with acceptance checks A1–A4: `docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md` (4,979 bytes, sha256 `3cdc7ec24bffb584f133d88bb2ecc76eb799cd47bf374248669ae74302c3566b`), work id `leaf92-rescope-20261231`. This is Amendment 2 to the Fermat-114 bridge obligation, and its text governs wherever the brief's summary differs.
- The Pham seed record: `docs/FERMAT-114-PHAM-SEED-TEST-20261231.md` (sha256 `bc13e34e982957bdb540c7e9f8e218a1f035419f980a68b981e1384fa9d4ca7b`).
- The carrier seed record: `docs/FERMAT-114-CARRIER-SEED-TEST-20261231.md` (sha256 `f99601b18147aa96a18585523690889e43b08c7fe0c064bdb80b9e6d5dcde552`).

One substantive difference between the brief's summary and the document: the brief described A2 as requiring that a package "carry complete explicit data sufficient to replay the construction," while Amendment 2's A2 is about the construction itself (an explicit construction of one of the named kinds, carrying its own verification receipts). The harness implements A2 as the package-level form of the document's requirement: a package must name its construction type, carry the explicit terms from which the harness replays the class computation, and carry the construction's own verification receipts as `{path, sha256}` entries, with every missing item named on failure. A4 also differs slightly from the brief's phrasing: the document states the check as a pairing condition (the exhibited profile's pairing with z_lambda equals −72γ, or the declared scalar multiple or Galois conjugate of it), and the harness implements it in that form, as specified in §3 below.

## 2. The acceptance checks, exactly as written in Amendment 2

Amendment 2, "Acceptance checks for any claimed discharge of step 2":

- (A1) Profile equality is computed in exact arithmetic and reproduced cross-node (prod3 and vm1) with byte-identical results.
- (A2) The cycle is given by an explicit construction — a join construction, a carrier-certificate reconstruction, a literature identification, or new geometry — and the construction carries its own verification receipts.
- (A3) Algebraicity is established by the construction itself: the exhibited object is an actual algebraic cycle on X^4_114, not marked Betti data and not a profile-model class.
- (A4) The z_lambda-component check is stated and verified: the pairing of the exhibited profile with z_lambda equals −72 gamma, or the named scalar multiple or Galois conjugate of it declared in the exhibiting record.

Step 2 itself, as restated by Amendment 2: exhibit an algebraic cycle Z on the Fermat fourfold X^4_114 whose signed profile equals profile(c_O) for one of the three exceptional orbits — or, in place of exact equality, a named nonzero rational multiple of profile(c_O), or a named Galois conjugate of it, provided the exhibited profile's z_lambda-component is the corresponding named scalar multiple or conjugate of −72 gamma, stated explicitly in the exhibiting record.

## 3. The harness

- Location: `src/leaf92_acceptance_harness.py` (18,305 bytes, sha256 `61d7e313098999dbf9cf805b01ffb416d590a2c0eca7566b6383109921fc5f47`), pure Python standard library, exact arithmetic only (`fractions.Fraction`; the field ℚ(ζ₁₁₄) as polynomials modulo Φ₁₁₄ with the coefficients recorded in `src/fermat114_pham_seed_test.py`).
- Invocation: `leaf92_acceptance_harness.py PACKAGE.json --bridge witnesses/fermat114-bridge-construction-20261230.json --out OUT.json`, and `leaf92_acceptance_harness.py --compare OUT_PROD3.json OUT_VM1.json` for the cross-node half of A1.
- What it does, per check:
  - Recomputation (feeds A1, A3, A4): the harness expands the package's `explicit_terms` into a signed profile in the tree's profile model (residue symbols e_r with e_{−a} = −e_a and e_57 = 0; standard elements s_ℓ(a) by their recorded residue formula, with admissibility checked and reported; the Pham-marked orbit term by profile(c_O) = Σ_u (ζ^(76u) − ζ^(38u)) p(u·a) over ℚ(ζ₁₁₄)). It loads z_lambda from the bridge-construction witness (sha256 `783d01b71735123a01e636571fa5b8fea32db39139a77f99bc5f7e73aa3ae139`; the z_lambda · z_lambda = 40/9 control is re-verified in every run) and computes the pairing of the recomputed profile with z_lambda exactly.
  - A1: the recomputed profile must equal the package's claimed profile exactly. The per-node output JSON is canonical (sorted keys, no timestamps, no hostnames), so the prod3 and vm1 outputs for one package must be byte-identical; `--compare` returns PASS only when the two output files are byte-identical and local profile equality held on both nodes.
  - A2: the harness enumerates the required package items (see §4) and fails with every missing or malformed item named.
  - A3: the harness fails a package whose `algebraicity.basis` is `citation`, naming the citation; fails one whose basis is `marked_betti_data`, naming that status; and passes a `by_construction` claim only when the package carries explicit algebraic data (`algebraic_data.defining_equations` or `algebraic_data.coordinate_data`), lists no citation as its algebraicity justification, and the harness's own recomputation of the class from the package's explicit terms succeeded.
  - A4: the pairing extracted from the recomputed profile must equal the package's stated pairing value exactly. For a package whose `claim_level` is `step2_discharge`, the harness additionally verifies the Amendment-2 relation to −72γ: equality, or the declared nonzero rational scalar multiple, or the declared Galois conjugate σ_u(−72γ) — an unverified or missing relation fails A4. For `profile_level` packages (the two existing seeds are of this kind), A4 is the exact verification of the stated value recorded for that seed.

## 4. The input package format a realization lane must deliver

A candidate package is one JSON file with schema `wst-leaf92-candidate/v1`:

- `schema`: the string `wst-leaf92-candidate/v1`.
- `candidate_id`: a stable identifier for the candidate.
- `claim_level`: `profile_level` or `step2_discharge`.
- `construction_type`: free text naming the construction kind (join construction, carrier-certificate reconstruction, literature identification, or new geometry, per Amendment 2's A2).
- `explicit_terms`: a non-empty list of term objects, each with a rational `coeff` (string, e.g. `"1"` or `"-81/5"`) and one of:
  - `{"type": "residues", "residues": [integers mod 114]}` — a formal sum of residue symbols;
  - `{"type": "standard_element", "l": 19, "a": 1}` — the carrier standard element s_ℓ(a) by its recorded formula;
  - `{"type": "pham_marked_orbit", "representative": [six integers]}` — the Pham-marked class c_O of an exceptional orbit.
  A realization lane whose cycle is given by equations must additionally supply the cycle's profile in this term form (its character/residue expansion), because the profile is what A1 and A4 check.
- `claimed_profile`: one of `{"encoding": "rational_vector", "vector": [56 rational strings]}`, `{"encoding": "gamma_times_rational", "rational_vector": [56 rational strings]}`, or `{"encoding": "field_vector", "vector": [[36 rational strings] × 56]}` (power-basis coefficients in ℚ(ζ₁₁₄)).
- `stated_pairing`: `{"value": {"encoding": "rational", "value": "8"}` or `{"encoding": "gamma_multiple", "coefficient": "-72"}` or `{"encoding": "field", "value": [36 rational strings]}`, plus `relation`: for a step-2 discharge claim, `{"kind": "equal_to_minus72gamma"}`, `{"kind": "scalar_multiple", "scalar": "<nonzero rational>"}`, or `{"kind": "galois_conjugate", "conjugate_unit": <unit mod 114>}`.
- `algebraicity`: `{"basis": "by_construction" | "citation" | "marked_betti_data", ...}`; a citation basis must name the source in `citation`; a by-construction basis must not set `justification_uses_citation`.
- `algebraic_data` (required for a by-construction claim): `{"defining_equations": [...]}` and/or `{"coordinate_data": [...]}` — the explicit algebraic data of the exhibited cycle.
- `receipts`: a non-empty list of `{"path": ..., "sha256": <64 hex>}` — the construction's own verification receipts (A2).

Output: one canonical JSON per node with the recomputed profile, the pairing with z_lambda, and per-check PASS/FAIL with reasons.

## 5. Self-test on the two existing seeds

The two seed packages were assembled from the tree's existing records only — the Pham package from `docs/FERMAT-114-PHAM-SEED-TEST-20261231.md` (orbit representative (1,7,78,79,86,91); claimed profile in the record's own form profile(c_O) = −γ·V_O; stated pairing −72γ; receipts = the seed-test script and results JSON with their recorded sha256 hashes) and the carrier package from `docs/FERMAT-114-CARRIER-SEED-TEST-20261231.md` (the standard element s₁₉(1), the record's first example; claimed profile = its recorded residue expansion; stated pairing +8, the value the record gives for s₁₉(1); receipts = the carrier seed-test script and results JSON). No datum was reconstructed from narrative: every value in the packages is either a formula or a number stated in those two records. The packages are landed at `witnesses/leaf92-acceptance-harness-20261231/pham-cO-orbit1.package.json` (sha256 `c26aaa1c8f8987ad9e1a660166eda3fa4fe7035c15cecc41ecb964ecd297923b`) and `witnesses/leaf92-acceptance-harness-20261231/carrier-s19-1.package.json` (sha256 `4865ef740138241c7afc9de673b7e3c5fb7806a79f49f7b4e8f301266c8281b0`).

Execution (elastic, carrier pattern; no fleet, no prod4 compute): the harness, both packages, and the bridge witness were staged sha-verified on the recurrence share at `leaf92-harness-20261231/`, and one detached runner per node was launched in parallel — prod3 (tbi-production-3, share view `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/leaf92-harness-20261231/`) and vm1 (share view `/srv/xavi-recurrence-vm1-prepare/leaf92-harness-20261231/`). Both runners completed (done markers present for both nodes). The outputs are landed at `results/leaf92-acceptance-harness-20261231/`: the Pham outputs from prod3 and vm1 are byte-identical (both sha256 `21be39ba1bc49cf1d6c7db043a89d5ac11345c8764bdb7772e49f6448456ade8`), and the carrier outputs from prod3 and vm1 are byte-identical (both sha256 `1a14e2a17080aa64fbe9d55628209c67d43d7dd417d5f3a234ea74b2c90c93ff`). The harness's `--compare` mode returned A1 PASS for both seeds.

Results, per seed and per check:

- Pham c_O package (profile level): A1 PASS (the profile recomputed from the orbit term equals the claimed −γ·V_O profile on both nodes, byte-identically). A2 PASS (the package carries the explicit orbit term, the claimed profile, the stated pairing, the algebraicity declaration, and the seed test's own receipts). A3 FAIL, as required: the exhibited object is marked Betti data, not an algebraic cycle — the harness's reason names the Pham marking status recorded in Amendment 2. A4 PASS: the recomputed pairing is exactly −72γ (in the power basis, the field element with constant coefficient 72 and ζ¹⁹ coefficient −144).
- Carrier s₁₉(1) package (profile level): A1 PASS (the profile recomputed from the standard-element term equals the claimed profile on both nodes, byte-identically). A2 PASS (explicit standard-element term, claimed profile, stated pairing, algebraicity declaration, and the carrier seed test's receipts). A3 FAIL, as required: the harness's reason names the citation on which the standard elements' algebraicity rests — MMRV Proposition 3.7 (arXiv:2609.27301), unrefereed and not recomputed by us. A4 PASS: the recomputed pairing equals the stated value +8 exactly.

Controls (run locally during development, not landed as candidates): a copy of the carrier package with one claimed-profile entry altered fails A1 while its other verdicts are unchanged, and a synthetic copy re-declared as by-construction with explicit algebraic data passes A3 — the checker discriminates in both directions and does not pass or fail everything.

## 6. Standing state

The harness is ready for the first realization package: any of the running realization lanes (join, carrier, witness-match) can deliver a package in the format of §4 and have it checked end-to-end, with A1's cross-node byte-identity produced by the same two-node procedure used in the self-test. Neither seed passes A3, and neither is a step-2 discharge: step 2 remains OPEN, as do leaf 92, R3.H2, and the root. Nothing in this record is a proof of any geometric statement; it is exact finite computation in the profile model plus a structural audit of candidate packages.
