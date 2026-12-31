# Bhattacharjee Fermat-114 — Appendix A lattice re-run, block-pattern checks, and γ extraction (Dec 30, 2026)

- work_id: `bhattacharjee-gamma-extraction-20261230`
- Lane: Muse (tbi), Dec 30, 2026 (America/Whitehorse). This run executes the verification programme recommended in §9 (i)–(ii) of `docs/BHATTACHARJEE-FERMAT-114-INTAKE-20261230.md`.
- Subject: D. Bhattacharjee, "On the Hodge conjecture for Fermat varieties", Zenodo DOI **10.5281/zenodo.23401546**, version **v1.8.0** (Oct 15, 2026) — **UNREFEREED preprint**. Nothing in this document promotes any claim of the paper to a discharge. What is verified here is the paper's *finite, exactly-checkable content* at level 114, recomputed from the printed definitions with this lab's own code.
- Method: exact integer and rational arithmetic only — no floating point in any check that feeds a verdict. Definitions were taken from the paper's LaTeX source (corpus: `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/zenodo-23401546/`, PDF sha256 `0307c86d66d015f116ef002aa2640c3014e18ad5e2332887a6d9767fe1e9ba8e`): `ssec:aokigroups` (standard multisets), `lem:twochars`, `def:blockpattern`, `cor:patterns`, `lem:nu`, `app:cert114`. Compute ran off prod4: prod3 (Python 3.12.3; SymPy 1.12 for the independent Smith-normal-form path), with the γ substitution checks independently re-verified on vm1.

## Item 1 — the Appendix A level-114 lattice computation: CONFIRMED

Appendix A ("Independent checks") asserts that the integer matrix whose rows are the classes of the 113 pairs, the 98 standard multisets of level 114, the element (57) and [β] has rank 95 and is saturated (Smith normal form), while the lattice of x = Σ_y c_y (y) ∈ R₁₁₄ satisfying Σ_y c_y · overline{ty} = 57 · Σ_y c_y for every unit t has rank 114−1−18 = 95 — this being the Aoki-free derivation of the one identity the proof actually needs, B₁₁₄ = S₁₁₄ + ℤ[β]. Rebuilt from the printed definitions (`ssec:aokigroups`):

- Generator matrix A: 213 rows in ℤ¹¹³ (coordinates = residues 1..113), in the intake §6 order: 113 pair classes (y)+(−y), y = 1..113; 98 standard multisets σ_{3,i} (i = 1..37; σ_{p,i} = Φ_p(i) + {−pi}, Φ_p(i) = {i+jd : 0 ≤ j < p}, d = 114/p), σ_{19,i} (i = 1..5), σ_{2,i} (i = 1..56; σ_{2,i} = {i, i+57, −2i, 57}); the element (57); and [β], β = α₁ ⊎ α₂.
- **rank A = 95** — computed two independent ways: the Hermite normal form of A has exactly 95 nonzero rows, and the Smith normal form has exactly 95 nonzero diagonal entries.
- **A is saturated** — the Smith normal form's 95 nonzero elementary divisors are all of absolute value 1 (SymPy's `smith_normal_form` returns them as ±1 without sign normalization; every |d_i| = 1), i.e. all elementary divisors equal 1.
- **The balanced lattice L has rank 95** — the 36×113 unit-equation matrix (one equation per unit t mod 114, φ(114) = 36) has exact rational rank 18, so L has rank 113 − 18 = 95 = 114−1−18, as printed.
- **Stronger than the printed route: the row lattice of A is L itself.** The canonical Hermite normal form of A's rows equals the Hermite normal form of an exact kernel basis of the unit equations, so the 213 generators span the full balanced lattice, not a finite-index sublattice. Every one of the 213 generators was also checked to satisfy all 36 balanced equations individually.
- The two side conditions Appendix A names check out: (57) has odd length (it is a single-element class), and 2·(57) ∈ D₁₁₄ — it is exactly the y = 57 pair row. The finite shadow of `lem:nu` also checks: ν₁₉ vanishes on all 211 pair and standard generators, ν₁₉((57)) = 0 (57 has order 2, not 19), and ν₁₉([β]) = 1.

Verdict: every finite step the Appendix A computation asserts is confirmed exactly. The identity B₁₁₄ = S₁₁₄ + ℤ[β] therefore stands on this computation exactly as the paper claims — independently of Aoki's theorem — subject to the standing caveat that the *algebraicity* of the generators is not finite data (see the scope note under Item 3).

## Item 2 — `lem:twochars` complementary types and the `cor:patterns` block patterns: CONFIRMED

With ⟨a⟩ := (sum of the least residues in {1,…,113} of the entries of a)/114 (the paper's convention, `ssec:twochars`):

- α₁ = (1, 25, 43, 57, 102) and α₂ = (39, 63, 68, 80, 92) lie in 𝔄³₁₁₄: entries nonzero, sums 228 = 2·114 and 342 = 3·114, gcd of entries with 114 equal to 1 in both cases.
- **Complementary type over all 36 units:** ⟨tα₁⟩, ⟨tα₂⟩ ∈ {2, 3} for every unit t, and ⟨tα₁⟩ + ⟨tα₂⟩ = 5 for every unit t. The paper's printed table for the 18 units t < 57 is reproduced exactly, entry for entry, for both characters. In particular ⟨α₁⟩ = 2 and ⟨13α₂⟩ = 2 — the latter checked both as the t = 13 value of α₂ and directly from 13α₂ = (51, 21, 86, 14, 56) (residues recomputed).
- `lem:twochars`(b): β is balanced (it satisfies all 36 unit equations); ν₁₉([β]) = 1, with 102 = 6·17 the unique entry of order 19 (gcd(102, 114) = 6; no other entry of β has gcd 6 with 114); β contains no pair — no two of its ten entries sum to 114, and the self-paired residue 57 occurs once.
- `lem:twochars`(c): each of α₁ and α₂ has 36 distinct translates under the units (trivial stabilizer), so dim M_{α₁} = dim M_{α₂} = 36.
- **Block patterns (`cor:patterns`, conditions (P1)–(P3) of `def:blockpattern`)**, checked exactly:
  - For 13α₂ = (51, 21, 86, 14, 56), columns (0,0,1,2,0):1, (0,0,2,0,1):1, (1,3,0,0,0):1, (2,0,0,1,2):1 — (P1) the δ-weighted column sums are (3, 3, 3, 3, 3), so D = 3; (P2) every column has a zero entry and a positive entry, and the dot products e_l·ᾱ are 114, 228, 114, 228, all ≡ 0 (mod 114); (P3) Σδ_l = 4 > 3 = D.
  - For α₁ = (1, 25, 43, 57, 102), columns (3,1,2,0,0):7, (0,1,5,0,1):2, (0,0,0,2,0):12, (1,5,0,0,1):3, (0,0,0,0,19):1 — (P1) the weighted column sums are (24, 24, 24, 24, 24), so D = 24; (P2) every column has a zero and a positive entry, and the dot products are 114, 342, 114, 228, 1938 = 114·(1, 3, 1, 2, 17), all ≡ 0 (mod 114); (P3) Σδ_l = 25 > 24 = D.
  - These (P1)–(P3) data are exactly the finite integer inputs on which the coniveau forcing rests (`lem:fine`: a block pattern forces the Fine interior to be empty; Batyrev Cor 5.6 and the Mori–Miyaoka uniruledness input are cited refereed theorems, and `lem:fine`/`thm:uniruled` are in-paper proofs — none of those is re-proved here; the independent read-through of `thm:uniruled` and `prop:joindivisor`, intake §9 item (iii), remains open).

Verdict: the complementary-type claim and both block patterns hold exactly as printed, in every finite particular.

## Item 3 — the reduction certificates γ ∈ ℤ²¹³ for the three ξ₅₇ orbits: EXTRACTED AND VERIFIED

Representatives are the lab's three Galois-orbit representatives from `witnesses/fermat114-rank38-37.json`. Each representative a was first checked to lie in the exceptional coset: [a] satisfies all 36 balanced equations (at t = 1 the least-residue sum is 342 = 57·6), and ν₁₉([a]) = 1. The integer system [a] = Σ_i γ_i g_i over the 213 generators of Item 1 was then solved exactly (Hermite normal form with transformation, prod3), and each γ was verified by exact substitution in R₁₁₄ on prod3 and independently re-verified on vm1.

| Orbit | Representative a | Order-19 entry | γ: nonzero coefficients | max |γ_i| | γ on (57) | γ on [β] |
|---|---|---|---|---|---|---|
| 1 | (1, 7, 78, 79, 86, 91) | 78 | 34 | 2 | −2 | +1 |
| 2 | (1, 13, 43, 72, 103, 110) | 72 | 10 | 1 | 0 | +1 |
| 3 | (1, 13, 43, 80, 102, 103) | 102 | 7 | 1 | 0 | +1 |

The [β] coefficient is +1 in all three cases. It is forced to be odd — ν₁₉ vanishes on S₁₁₄ and on (57), while ν₁₉([a]) = ν₁₉([β]) = 1 — and the extracted certificates attain the minimum, exactly 1. Full supports (generator : coefficient):

- **Orbit 1**, a = (1, 7, 78, 79, 86, 91): pair(y=6):+1, pair(y=8):−1, pair(y=9):−1, pair(y=14):−1, pair(y=25):−1, pair(y=39):−1, pair(y=41):−1, pair(y=42):+1, pair(y=43):−1, pair(y=44):+1, pair(y=46):−1, pair(y=50):−1, pair(y=51):−1, pair(y=53):−1, pair(y=54):+1, σ₃(i=3):+1, σ₃(i=4):−1, σ₃(i=6):−1, σ₃(i=8):+1, σ₃(i=12):+1, σ₃(i=13):+1, σ₃(i=15):+1, σ₃(i=16):−1, σ₂(i=3):−1, σ₂(i=4):+1, σ₂(i=7):+1, σ₂(i=9):+1, σ₂(i=12):−1, σ₂(i=13):−1, σ₂(i=14):+1, σ₂(i=15):−1, σ₂(i=16):+1, (57):−2, [β]:+1.
- **Orbit 2**, a = (1, 13, 43, 72, 103, 110): pair(y=4):+1, pair(y=11):+1, pair(y=25):−1, pair(y=39):−1, pair(y=42):+1, pair(y=51):−1, σ₃(i=4):−1, σ₃(i=13):+1, σ₂(i=11):−1, [β]:+1.
- **Orbit 3**, a = (1, 13, 43, 80, 102, 103): pair(y=11):+1, pair(y=25):−1, pair(y=39):−1, pair(y=51):−1, σ₃(i=13):+1, σ₂(i=11):−1, [β]:+1.

The full γ vectors, in the documented generator order, are in `docs/BHATTACHARJEE-GAMMA-WITNESSES-20261230.json` (sha256 `339f9dedcb0e56440936fc4c811a89f861849772e16e2e5fa80639c9e3104d73`).

**Scope — read this before citing any γ.** A γ that verifies is a *reduction certificate* ONLY: it reduces the named orbit representative, by exact integer arithmetic, to the algebraicity of the standard generators (pairs and Aoki's standard multisets) and of [β]. It does **not** by itself discharge anything. The pairs and standard multisets are algebraic by Aoki's published constructions; [β] is algebraic by the paper's proof chain (`lem:twochars`, `cor:patterns`, `thm:uniruled`, `prop:joindivisor`), of which this run verified the finite character-level and pattern data (Item 2) but not the in-paper geometric proofs. The Fermat-114 existence side accordingly remains where the Kang adjudication and the intake left it: claimed by an unrefereed preprint whose finite content at 114 now checks out in full, not established.

## Transparency note

The first-pass extraction script carried an off-by-one in two *bookkeeping labels*: an index recorded as pointing at the (57) row in fact pointed at the [β] row, so two statistics in the raw run output (a row size and a ν₁₉ value) described [β] under the (57) label. The γ vectors and all substitution checks were unaffected (they use the full vectors, not the label). The corrected statistics — (57) row: size 1, ν₁₉ = 0, γ-coefficients −2 / 0 / 0 for the three orbits — were recomputed from the saved γ vectors by a separate script (`bhatt_fixup.py`), which also re-ran all three substitution checks independently on vm1. The table and supports above are the corrected values.

## Receipts

- Compute: prod3 (tbi-production-3), Python 3.12.3, SymPy 1.12 — main verification (PID 345173) and SNF (PID 345758); vm1 — independent γ re-verification. Working files and full machine output: recurrence share `bhatt-gamma-20261230/` (results.json, snf.json, fixup.json, main.log, snf.log).
- Scripts (sha256): `bhatt_verify.py` `dee16331c179ecbcf24612e9115d475f9b66c657f45ea1294130658c043505d5`; `bhatt_snf.py` `b9fdc39436afa598203f8845d45cc30d1c92bf47ed4b5297a77d18109451a885`; `bhatt_fixup.py` `619bded5fd946d7d3634c0ece874b48379c5f2d4d74cc908969dd876fa469ebc`; `bhatt_addendum.py` `16e40ccaa08ad9c5f27a401ebc7db200321b8fe1066329d107aed11431bb05ae`; `bhatt_merge.py` `5333e40b9d6895af7d6fdb7e471aeb78478d011f3ed82d3194203bf2b3ff8412`.
- Witness file: `docs/BHATTACHARJEE-GAMMA-WITNESSES-20261230.json`, sha256 `339f9dedcb0e56440936fc4c811a89f861849772e16e2e5fa80639c9e3104d73`.
- Cross-references: intake `docs/BHATTACHARJEE-FERMAT-114-INTAKE-20261230.md` (sha256 `01757422288267f473dff46aba441ef54953e40c5a1581af13d3fe735f975997`); Kang adjudication `docs/FERMAT-114-KANG-EXISTENCE-ADJUDICATION-20261230.md` (a dated correction to its §4 version label is appended there by this run).


## Sharding addendum (Dec 30, 2026, ~11:15 PM)

Under Hugh's backend-scaling direction, the three γ extractions and the Appendix A lattice recomputation were re-run as four concurrent independent shards on the xavi-wg backend (prod4 coordination only; exact integer arithmetic throughout; the same work_id `bhattacharjee-gamma-extraction-20261230`):

| Shard | Work | Node | PID | Result |
|---|---|---|---|---|
| 1 | γ for orbit 1, a = (1, 7, 78, 79, 86, 91) | prod3 (tbi-production-3) | 431306 | substitution verified; 34 nonzero coefficients, max |γ_i| = 2, γ on (57) = −2, γ on [β] = +1 |
| 2 | γ for orbit 2, a = (1, 13, 43, 72, 103, 110) | vm1 (vm1.theblobinc.com) | 4091170 | substitution verified; 10 nonzero coefficients, max |γ_i| = 1, γ on (57) = 0, γ on [β] = +1 |
| 3 | γ for orbit 3, a = (1, 13, 43, 80, 102, 103) | prod3, second worker | 431305 | substitution verified; 7 nonzero coefficients, max |γ_i| = 1, γ on (57) = 0, γ on [β] = +1 |
| 4 | Appendix A lattice recomputation (pure-Python HNF route) | vm1 | 4091225 | rank E = 18, rank L = 95, rank A = 95, row lattice of A equals L by HNF match, all 213 generators balanced |

Each shard rebuilt the generator matrix from the printed definitions independently. The three sharded γ vectors are byte-identical to the first-pass vectors recorded in the witness file (compared on vm1), and the lattice shard reproduces Item 1's verdicts on a second node by an independent route — there saturation follows from the row-lattice = kernel-lattice equality, while the direct Smith-normal-form receipt remains the prod3 SymPy run of the first pass. Shard scripts (sha256): `bhatt_shard_gamma.py` `c6124b294637a5779a176b8dc7e2b3eb7cc56615b72917850725dca5fb0dfc07`; `bhatt_shard_lattice.py` `3cf79f7304955854bb31adbd471a1a0a1c4efabdc3ce2523381b30a9a1e11686`. Shard outputs `shard-orbit1.json`, `shard-orbit2.json`, `shard-orbit3.json`, `shard-lattice.json` and their logs are on the recurrence share under `bhatt-gamma-20261230/`.
