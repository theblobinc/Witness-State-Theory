# INTAKE — Kelava / PhantasticUniverse handwritten nested-radical formula (Dec 31, 2026)

**Work_id:** `hodge-kalmar-nested-radicals-intake-20261231`
**Status:** PEER CLAIM, unrefereed, unverified by Us. Classification: **LEAD** (a hand-drawn formula with undefined symbols; not checkable as it stands).

## 1. Provenance

- Authors (as relayed): Patrick Kelava ("S€GF4ULT [BCAN]") and PhantasticUniverse.
- Relayed by Hugh Armstrong in the main Muse chat, Dec 31, 2026. The first send (3:09 PM America/Whitehorse) arrived essentially blank — direct file inspection found 35 dark pixels, a single pen-stroke fragment, no formula content. The re-send (3:18 PM) carries the content intaken here.
- Image staged sha-verified in the WCAS corpus: `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261231/kelava-phantastic-nested-radicals/nested-radical-formula.png`, sha256 `83d5ca9cd9541bfcba9784817f4e69771a3790ed3c35e373aecfc18bb691f1d0`, with a MANIFEST in the same folder recording provenance (authors, relay, both sends, the hash).
- Patrick's description of the material (verbatim, as relayed by Hugh, Dec 31, 2026, 3:09 PM): "the info about the modular prime nested radicals me and phantastic worked on potentially with uncommon prime factors as kalmar combinatorics — that one yielded a good transcendence improvement"

## 2. Transcription

Read from the image directly for this record (enlarged crops, per-region). The drawing, in reading order:

```
                P_{Xα}              P_{Xα}                    P_{X7}
                     √ P_X  +  [      √ P_{Xβ}  −              √ P_{X0} ]
 lim   ∂                              ─────────────────────────────────
  → ω                                             N
      ─────────────────────────────────────────────────────────────────
            ∂P_{Xα}   ∂P_{Xβ}   ∂P_{X7}   ∂P_{X0}
```

That is: a limit (arrow to ω, the tending variable not written) of a ∂-operator applied to a bracketed quotient — the difference of two radicals, `^{P_{Xα}}√P_{Xβ} − ^{P_{X7}}√P_{X0}`, divided by `N` — with a further radical term `^{P_{Xα}}√P_X` and a `+` written above the bracket, and the whole expression set over a denominator line naming the four partials `∂P_{Xα} ∂P_{Xβ} ∂P_{X7} ∂P_{X0}`.

### Per-symbol confidence

| Symbol / element | Reading used | Confidence | Alternatives / notes |
|---|---|---|---|
| "lim" (left, cursive) | lim | High | — |
| arrow + glyph under "lim" | → ω | Medium-high | the glyph is a cursive "w"; ω is the natural reading. No variable is written before the arrow. |
| glyph between "lim" and the bracket | ∂ | Medium-high | could be a script "d" or δ; it is separate from the bracket stroke. |
| top term, root index | P_{Xα} | Medium | three-glyph cluster P–X–α. **Correction to the main-chat reading**, which gave P_α: the enlarged crop shows the X present, matching the first radical's index. |
| top term, radicand | P_X | High | — |
| "+" after the top term | + | High (the sign) | its attachment is ambiguous: it may add the top term to the bracketed quotient, or belong to a larger expression not fully drawn. |
| first radical, root index | P_{Xα} | Medium-high | subscript is a two-glyph cluster X–α. |
| first radical, radicand | P_{Xβ} | Medium | final subscript glyph reads β or Latin B. |
| sign between the radicals | − | High | — |
| second radical, root index | P_{X7} | Low-medium | the glyph after X is drawn like a "7"; Greek γ is not excluded. Read "7" as primary, γ flagged. |
| second radical, radicand | P_{X0} | Low-medium | final subscript glyph is a plain closed loop: 0, letter o, or ∅. |
| denominator inside the bracket | N | High | single capital N. |
| bottom line | ∂P_{Xα} ∂P_{Xβ} ∂P_{X7} ∂P_{X0} | Medium-high (the fourfold pattern) | the last glyph here is drawn slashed (∅-like), unlike the plain loop in the second radicand — either the same symbol drawn two ways or two different symbols; the third glyph repeats the 7/γ ambiguity. |
| subscript structure throughout | two-glyph subscript "Xα" etc. | Medium | could be P_{X,α} with the comma undrawn, or P_X carrying a second index; drawn as a subscript pair. |

## 3. What is NOT determined by the image

The image defines none of its symbols and states no claim. Specifically undetermined:

1. **The P_X family.** What P_X is (a prime, a polynomial, a period, a prime-indexed quantity?) and what X ranges over. What the two-glyph subscripts (Xα, Xβ, X7, X0) mean — whether X is a fixed parameter and α, β, 7/γ, 0 index a family, or the pair is a single compound index.
2. **Primality.** Patrick's description says "modular prime nested radicals … with uncommon prime factors", but the image does not state that the root indices P_{Xα}, P_{X7} are prime, that the radicands are prime, or what "modular" constrains.
3. **N.** No definition: an integer, a norm, a count, a normalising factor — all open.
4. **ω and the limit.** What ω is, and which variable tends to it (no variable is written before the arrow).
5. **The operator.** Whether the leading ∂ together with the four ∂'s under the bar form one mixed partial derivative of the bracket (and of what order / with respect to which variables), a Jacobian-like ratio, or a formal notation of the authors' own — not determined by the drawing.
6. **The claimed transcendence improvement — no statement exists in the image.** Which number or quantity is claimed transcendental (or whose irrationality/transcendence measure is improved), improved from what bound to what bound, and by what argument: none of this is in the source. This record attributes no theorem statement to the authors beyond Patrick's one-sentence description in §1.
7. **"Kalmar combinatorics."** Patrick's term (his spelling, verbatim in §1). It is not defined in the image. It does, however, have an in-tree referent: a family of Kalmar-named peer Lean drafts has sat in this lab's tree since Dec 28, 2026 (see §6). Whether Patrick's phrase refers to that draft family, and whether the drafts define this formula's symbols, is not established — the two are recorded separately in §6 and are not conflated here.

## 4. Signature extraction (WCAS method) — legible structure only

- **Objects:** a four-member indexed family {P_{Xα}, P_{Xβ}, P_{X7}, P_{X0}} plus the unindexed-subscript P_X; root extraction where both the root index and the radicand are members of the family (nested-radical shape: `^{P_{Xα}}√P_{Xβ}`, `^{P_{X7}}√P_{X0}`, `^{P_{Xα}}√P_X`).
- **Operations:** one difference of two such radicals; division by a single scalar N; one additive radical term; a fourfold partial-derivative (Jacobian-like) denominator over exactly the four family members that appear; an outer limit to ω.
- **Domain / codomain:** undetermined (symbols undefined).
- **Typed-zero behaviour:** none legible — the image contains no vanishing, cancellation, or degeneracy statement.
- **Bijective correspondence data:** none legible.

## 5. Matching against the labs' live blanks

- **Hodge lab blanks** (leaf-92 obligation stack, proper-support gaps, Fermat-114 supply items): their signatures concern algebraic cycles, periods, and character/profile data on Fermat-type varieties. The legible signature here — nested radicals over an undefined indexed family with a transcendence claim — matches none of them. **No-hit.**
- **Collatz lab blanks:** signatures concern Syracuse dynamics, densities, and affine word data. **No-hit.**
- **WCAS atlas / cross-lab:** no live named blank carries a nested-radical or transcendence-measure signature that this formula's legible structure matches. **No-hit recorded**; the family resemblance is to classical nested-radical / radical-extension and irrationality-measure material in the general literature, which is not a lab blank and is not recorded as a match.
- **Candidate match (corpus level, relation unestablished):** the only Kalmar-named material anywhere in the programme is the peer draft family already in this tree (§6). It is the natural candidate home for this formula's definitions. No record shows the drafts defining the image's P_X family or stating a transcendence claim, and this intake does not assert that they do.

## 6. Prior Kalmar material in-tree — a separate fact

For accuracy, two facts are kept separate in this record:

- **(a) The Kalmar-named draft family (in-tree since Dec 28, 2026; PEER drafts).** Located in this tree during this intake: `lean/drafts/HodgeKalmarTwistedRecurrence.lean` (7,033 B; namespace `WST.Hodge.KalmarTwist`; a signed-totient recurrence, header "arithmetic only"), `lean/drafts/HodgeKalmarBoundaryConvolution.lean` (7,373 B), `lean/drafts/HodgeKalmarPrimeGridCandidate.lean` (2,378 B), `lean/drafts/HodgeKalmarPrimeGridTarget.lean` (895 B) — plus merged copies under `lean/merged/sources/lean/drafts/`, a `lean/merged/Kalmar.text` (19,579 B), imported rationalhodge Kalmar material (`lean/imported/rationalhodge/FermatKalmarRemainderAllDim.lean`, `KalmarTotientPathCert.lean`), and a `src/kalmar_*` peer source family. State: drafts — zero `sorry` tokens in the four named drafts (grep, this intake), but **uncompiled and never qualified** at the programme bar, and not fed to WCAS as verified material as far as any record shows. Daily notes `memory/2026-12-28.md` record their arrival as peer drafts.
- **(b) Today's formula image (new, Dec 31, 2026).** The nested-radical formula itself and the transcendence-improvement claim have **no prior presence** in our records: "nested radical" has zero hits anywhere in memory/goals before this intake. The image is the first arrival of the nested-radical / transcendence material.

No relation between (a) and (b) is asserted: nobody has yet checked whether the draft family defines the image's symbols.

## 7. What would make this checkable

0. **First, in-tree:** read the Kalmar draft family of §6(a) — above all `lean/merged/Kalmar.text` and the PrimeGrid drafts — for definitions of the P_X family, N, ω, and any transcendence statement. This check is possible today, costs no relay, and either supplies the missing definitions or confirms they are not in-tree.
1. Typed definitions: P_X and the index family (what X, α, β, γ/7, 0 range over; whether indices/radicands are prime, and in what sense "modular").
2. Definitions of N and of ω, and the variable of the limit.
3. The operator's definition (what the ∂-quotient denotes).
4. The claim statement: the quantity, the previous bound, the improved bound, and the argument's outline.

Until those arrive (a typed note or a repo commit from the authors, relayed by Hugh), this item stays a LEAD: staged, transcribed, and unacted-on. Nothing in this record verifies, endorses, or refutes the claimed transcendence improvement.
