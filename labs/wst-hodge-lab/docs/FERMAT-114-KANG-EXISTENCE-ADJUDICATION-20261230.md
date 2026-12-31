# Fermat-114: Kang existence claim — adjudication (Dec 30, 2026)

- work_id: `kang-fermat-existence-verify-20261230`
- Adjudicated by: Muse (tbi), main-chat verification lane, Dec 30, 2026 (America/Whitehorse)
- Subject: literature claim relayed by Hugh Armstrong from the ChatGPT session, Dec 30, 2026, 10:21 PM. Verdicts below rest on the primary sources named, never on the relay.
- Companion peer document (its premise is corrected by this adjudication): `docs/FERMAT-114-KANG-EXISTENCE-BRIDGE-20261230.md` (3,774 B, sha256 `b8b7310cbd92d8784c448325ec4a8e4fbb63ee92c42c7a29e55dff691b53c2d4` — file existence and checksum VERIFIED by read-back).

## Verdict table

| # | Claim as relayed | Verdict | Deciding source |
|---|---|---|---|
| 1 | Kang (2016), Corollary 3.2, proves the generalized Hodge conjecture for Fermat threefolds and fourfolds of every positive integer degree | **HOLDS WITH CORRECTION** — the corollary *states* this, but the proof has a documented, counterexample-backed gap; it cannot be cited as established | Kang's abstract + Barez (2026) and Li (2026) characterizations for the statement; Li Prop. 6.1, Bhattacharjee Rem. 3.21 for the gap |
| 2 | The ordinary Hodge conjecture for Fermat fourfolds follows, in particular for degree 114, so the 108 exceptional (2,2) classes have algebraic representatives by published theorem | **REFUTED as stated** — the implication is valid from the statement, but the statement's proof is gapped and no refereed Kang-free proof covers degree 114; existence at 114 rests on unrefereed Dec 2026 preprints | Gap sources above; rStation 167 census exception list; Bhattacharjee/Barez preprint status |
| 3 | A September 2026 preprint, "Lengths of Hodge characters in Fermat varieties" (arXiv:2609.27301), exists and uses Kang's result | **VERIFIED** | arXiv:2609.27301v2, abstract and §1/Prop. 4.3 (full text read) |
| 4 | The bridge doc exists in the tree, checksum-verified | **VERIFIED** (file: 3,774 B, sha256 `b8b7310c…c2d4`) — its mathematical premise is corrected in §5 below | prod4 read-back (sha256sum + stat), Dec 30, 2026 |

## 1. Bibliographic record (verified)

Su-Jeong Kang, "Refined motivic dimension of some Fermat varieties", *Bulletin of the Australian Mathematical Society* 93(2) (2016), 223–230. Published online 25 November 2015; issue April 2016. DOI: 10.1017/S0004972715001379.

Abstract (verbatim, Cambridge Core): "Using the inductive structure of a Fermat variety by Shioda and Katsura ['On Fermat varieties', *Tohoku Math. J.* (2) 31(1) (1979), 97–115], we estimate the refined motivic dimension of certain Fermat varieties. As an application of our computation, we present an elementary proof of the generalised Hodge conjecture for those varieties."

Note the paper's own framing: the title says "*some* Fermat varieties" and the abstract says "*certain* / *those* varieties". The all-degrees, dimensions-3-and-4 scope attributed to Corollary 3.2 comes from the corollary as characterized by later literature (§2), not from the abstract.

## 2. What Corollary 3.2 states — and its exact scope

The full text is paywalled at Cambridge Core; no arXiv or other open version of the paper exists (Kang's only arXiv posting in this area is the unrelated 2007 quadrics paper, math/0702341). The statement is characterized identically by two independent December 2026 sources that read and cite it:

- S. Barez, "The rational Hodge conjecture for Fermat fourfolds of every degree" (Dec 15, 2026): "Kang [7, Corollary 3.2] stated the fourfold result in a stronger form." — the stronger form being the generalized Hodge conjecture (Grothendieck's level/coniveau statement: every sub-Hodge structure of level ≤ k−2p lies in the coniveau filtration N^p), for Fermat varieties of dimensions three and four.
- H. Li, "Residual characters of odd-degree Fermat fourfolds" (rStation 104, v7, 2026), on Kang 2016 Cor. 3.2: it "states a stronger result — the generalized Hodge conjecture for Fermat varieties of dimensions three and four in arbitrary degree — via refined motivic dimension."
- Miranda–Movasati–Rufino–Villaflor (arXiv:2609.27301) rely on it in the form: "the Hodge conjecture is known for Fermat fourfolds (by a theorem of Kang [Kan16])" — all degrees, no restriction.

Scope finding: as a *statement*, Corollary 3.2 carries **no degree restriction** — no coprimality condition, no prime-power or characteristic hypothesis (all varieties are over ℂ). Degree 114 = 2·3·19 is inside the stated scope. The generalized statement for a fourfold includes, as its level-0 part on H⁴, the ordinary Hodge conjecture for (2,2) classes; so claim 2's implication is formally correct *from the statement*. Everything therefore turns on the proof.

## 3. The proof has a documented gap

Kang's argument runs through the refined motivic dimension of her companion paper (S.-J. Kang, "Refined motivic dimension", *Canad. Math. Bull.* 58(3) (2015), 519–529), in particular the product behaviour of the rational level filtration F^p_ℚ asserted in Proposition 2.2(iv) of that paper (the filtration is defined at pp. 519–520 of the 2015 paper). Three later sources, independent of one another, report that this step fails, with a concrete counterexample:

- **Li, Prop. 6.1** (rStation 104, 2026): for every odd m ≥ 5, with C = X¹_m the Fermat curve, Y = X³_m the Fermat threefold, and H = H¹(C) ⊗ H³_prim(Y), one has H¹(C) ⊗ F¹_ℚ H³_prim(Y) ⊊ F¹_ℚ H — a *strict* inclusion, proved by an explicit residue computation (a diagonal coefficient-Galois orbit with q(tA) = 0 while q(tB) = 1 + ⌊5t/m⌋ ∈ {1,2,3}). The factorwise/tensor identity of Kang 2015 Prop. 2.2(iv) therefore fails on an H¹⊗H¹-type diagonal class.
- **Bhattacharjee, Remark 3.21** (D. Bhattacharjee, "On the Hodge conjecture for Fermat varieties", preprint (2026), doi:10.5281/zenodo.23401546): records the same diagonal-class failure ("remark on Kang's theorem").
- **Barez** (Dec 15, 2026), in print: "For the issue with the argument on products see Bhattacharjee [2, Remark 3.21] and Li [14]. Our proof is independent of that result."

Status honesty: the gap reports are themselves unrefereed 2026 preprints. But the core of the objection is a *checkable counterexample to a lemma* — a strict inclusion established by direct residue computation — not a competing proof claim. No published correction, erratum, or defence of Kang's Corollary 3.2 was found. The 2026 literature's working practice, including by the successors of the very authors who cited Kang, is to prove the needed cases Kang-free. **Corollary 3.2 cannot be cited as an established theorem.** (The relay's own wording — Kang "proves" — is exactly what does not survive.)

## 4. Degree 114 specifically

- The entire exceptional content of degree 114 is the single Aoki exceptional element ξ₅₇: with 𝒬 = {products of an even number of distinct elements of {4} ∪ {odd primes}}, the unique q ∈ 𝒬 dividing 114 = 2·3·19 is q = 57 = 3·19. ξ₅₇ has exactly three Galois orbits on X⁴₁₁₄ — these are this lab's 108 exceptional (2,2) characters (3 orbits × 36, verified in `docs/FERMAT-114-RATIONAL-CHARACTER-PROJECTOR-20261230.md` and its adjudication). Every other Hodge character at degree 114 is decomposable or standard, hence algebraic by the classical Shioda/Aoki/Ran constructions; none of that is in dispute.
- Miranda–Movasati–Rufino–Villaflor treat ξ₃₅, ξ₅₅ and ξ₅₇ only through Kang, and their Theorem 1.1 covers only degrees d < 65 in any case — it does not reach 114.
- Kang-free coverage of degree 114 exists, as of Dec 30, 2026, only in unrefereed preprints: Bhattacharjee (degrees 2^a·3^b·19^c with a ≤ 1, including 114, in every dimension; Zenodo deposit v1.6.0, Oct 11, 2026 — his degree-114 class is a join of two Fermat-threefold characters); Barez (all fourfold degrees, Dec 15, 2026; unrefereed, author-reported AI-assisted); and the rStation 184 tensor certificate T₁₁₄ for ξ₅₇ (unrefereed). Conversely, the Kang-free character census (rStation 167) proves the Hodge conjecture for X⁴_m, m ≤ 300, *except* 13 orbits in degrees 110, 114, 168, 210, 220, 228 — the degree-114 exceptions being precisely the three ξ₅₇ orbits.
- Conclusion for claim 2: algebraic representatives for the 108 classes are *claimed* by current unrefereed preprints and are plausible, but they are **not** established by published (refereed) theorem. By this lab's standards that is a peer claim, not a discharge.

## 5. Corrections owed to the bridge doc

`docs/FERMAT-114-KANG-EXISTENCE-BRIDGE-20261230.md` presents Kang as establishing existence ("The paper establishes the generalized Hodge conjecture for Fermat varieties in dimensions 3 and 4 of arbitrary positive degree"). In light of §3:

- Its consequence 1 (seed existence "follows abstractly from Kang") does **not** stand as a deduction from established literature.
- Its consequence 2 (the existence side of the classical proper-support equivalence for this fourfold "proves the existence side") does **not** stand on Kang. (It may stand later on Bhattacharjee's or Barez's arguments if those survive refereeing; neither has.)
- Its consequence 3 is unaffected and correct: the signed-profile-to-Betti-functional identification and the exact chain/period comparison are separate obligations under any outcome.
- Its own finite product-route check (final section) is independent of Kang and unaffected.
- Two of its internal citations could not be verified from the sources reachable here: Kang "Remark 4.4(1)" (full text paywalled; unconfirmable) and Miranda–Movasati–Rufino–Villaflor "subsection 3.4" (in the preprint as published, Kang is invoked in the introduction and in §4, Proposition 4.3; no §3.4 Kang citation was found).

## 6. What is discharged, and what is not

Discharged by established (refereed/classical) literature, unchanged by this adjudication:

- Algebraicity of every Hodge character of X⁴₁₁₄ outside the ξ₅₇ orbits (Shioda 1979; Aoki 1983/1987; Ran 1981).

NOT discharged:

- Classical algebraic existence of representatives for the 108 exceptional (2,2) classes (the ξ₅₇ orbits): open in refereed literature; claimed in unrefereed Dec 2026 preprints.
- The identification of our discrete signed profile λ with the classical rational Betti functional — still step 1 of the narrowed leaf-92 obligation, untouched by everything above.
- The leaf-92 finite-system chain and period comparison — untouched.
- Explicit witnesses for computational or Lean certification: neither Kang nor the Dec 2026 preprints supplies a certificate for a named cycle at degree 114 in a form our verifiers can consume. (Bhattacharjee's join-of-threefold-characters route at 114 is the closest to an explicit construction and is worth an intake read on its own merits.)
- Anything beyond Fermat fourfolds, and the universal Hodge conjecture — untouched, as the relay itself noted.

Priority consequence: the lab should **not** re-prioritize Fermat-114 work on the basis of Kang. The relay's remaining-obligations list (profile identification, leaf-92 chain, explicit witnesses, extension beyond Fermat) stands in full — for stronger reasons than the relay knew.

Watch items: refereeing outcomes for Bhattacharjee (doi:10.5281/zenodo.23401546) and Barez (hexagonmath 2612.02750); any published response by Kang or journal note on the 2016 paper.

## 7. Corpus landings (Hugh's paper-download rule, Dec 30, 2026)

- Miranda, Movasati, Rufino, Villaflor, "Lengths of Hodge characters in Fermat varieties", arXiv:2609.27301v2 [math.AG] (v1 Sep 23, 2026; v2 Sep 26, 2026; 46 pp.) → `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/arxiv-2609.27301/lengths-of-hodge-characters-in-fermat-varieties-arxiv-2609.27301.pdf` — 539,713 B, sha256 `f59119cf4be93cb217c9b2acb8a8444b6d96332decd3e0e31dd90f16a563c2f9`, sha-verified on prod4 read-back.
- S. Barez, "The rational Hodge conjecture for Fermat fourfolds of every degree" (Dec 15, 2026; hexagonmath 2612.02750v1; 18 pp.) → `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/hexagon-2612.02750/the-rational-hodge-conjecture-for-fermat-fourfolds-of-every-degree-hexagon-2612.02750.pdf` — 424,186 B, sha256 `14badd60137466d5502a097e7c68d894bc4a660d6459b910f0427b667d39586e`, sha-verified on prod4 read-back.
- Kang 2016: paywalled at Cambridge Core; no arXiv or other open version exists. Metadata and abstract are recorded in §1 in place of a PDF. Access was not circumvented.

## Sources

- Cambridge Core, article page and abstract, DOI 10.1017/S0004972715001379 — https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/refined-motivic-dimension-of-some-fermat-varieties/EEBE2D9F98935C50BED5E3AD71DAEF59
- Bulletin of the Australian Mathematical Society (AustMS OJS), article record (published 2016-02-03; free-access-after-5-years policy note) — https://journal.austms.org.au/ojs/index.php/Bulletin/article/view/9755
- Kang 2015 full text (Cambridge Core PDF) — https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0E3AE92E31A386BC796C0816A30F0A80/S0008439500018208a.pdf/refined-motivic-dimension.pdf
- Miranda, Movasati, Rufino, Villaflor, arXiv:2609.27301v2 — abstract https://arxiv.org/abs/2609.27301v2 ; PDF https://arxiv.org/pdf/2609.27301.pdf
- Barez, hexagonmath 2612.02750 — https://hexagonmath.org/2612.02750 ; PDF https://hexagonmath.org/pdf/2612.02750v1
- Bhattacharjee, Zenodo deposit record — http://zenodo.org/records/23289930 (paper doi:10.5281/zenodo.23401546)
- Li, "Residual Characters of Odd-Degree Fermat Fourfolds", rStation 104 — https://rstation.ai/problems/hodge_conjecture/papers/104
- rStation 184 (Kang-free synthesis; T₁₁₄ certificate) — https://rstation.ai/problems/hodge_conjecture/papers/184/v1
- rStation 180 (ξ₅₅; Kang-gap summary) — https://rstation.ai/problems/hodge_conjecture/papers/180


---

**Correction (appended Dec 30, 2026, by work_id `bhattacharjee-gamma-extraction-20261230`; the original text above is unchanged).** §4 of this adjudication describes the Bhattacharjee deposit as "Zenodo deposit v1.6.0, Oct 11, 2026", while §3 cites the paper by DOI 10.5281/zenodo.23401546. That DOI is the version of record **v1.8.0** (Oct 15, 2026), as established by the intake (`docs/BHATTACHARJEE-FERMAT-114-INTAKE-20261230.md`, §1). The §4 version label should read v1.8.0. The content this adjudication cites from the deposit — in particular Remark 3.21 — is identical in v1.6.0 and v1.8.0, so no verdict of this adjudication is affected; this note is the correction of record.
