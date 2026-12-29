# New-Material Check for the Hodge Lab — Eisenstein / Apéry Import (Dec 28, 2026)

Hugh's question (Dec 28, 2026, ~4:34 PM America/Whitehorse): "check of any of
that material now helps us with hodge" — with his standing directive the same
minute: constantly scan new material at witness-signature level against every
lab's open frontiers. Material in scope: the Dec 28, 2026 WCAS papers import
(`labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261228/`, 9 files,
124,277,256 B, manifest shas in the Prize goal's
`hidden_files/wcas/papers-import-20261228.md`), the same 4 PDFs staged on prod3
in `books/number-theory-zeta-values/` (watcher, Dec 28, 4:14 PM), and the two
video transcripts behind the import (Eisenstein integers; Apéry ζ(3)) — the
transcripts themselves were not separately retrievable in this lane, so the
check works from the papers, which are the transcripts' subject matter.

Method: signature-level discipline as in the Dec 28 corpus review
(`corpus-review-for-hodge-20261228.md`, verdict on the old corpus: HELPS 0 /
ADJACENT 4). Content was checked by effect, not from titles: Eisenstein via
the landed djvu.txt on prod4 (light text reads, host_command); Zudilin and
van der Poorten via PyMuPDF extraction on prod3 (host "tbi-production-3");
Beukers via the same extraction — its text layer is confirmed garbled in this
run too (see §3). No heavy compute on prod4. Hodge frontier state verified
from the lab STATE.md head (910,693 chars at check time; head line: known
Fermat sextic rational Hodge theorem replay, rational projected-cycle rank
1,751, general frontier census screening-only) and the collaborator ledger
through Part 94 (chain step 5 = integral Pham binding, Muse's item; projected
rank certificates still 4/154; Chow-to-Betti and Thom/Chern comparisons
partial; unconditional geometric sextic outstanding).

## Headline result

**HELPS (feeds a named open obligation with a concrete usable input): 0 items.**
**ADJACENT: 4 units** — the Eisenstein cluster (1844 paper + Wikipedia
"Eisenstein integer" snapshot, counted as one work in two forms), Beukers
1979, van der Poorten 1979, Zudilin 2001/2004. **NO BEARING: 3 units**
(Gaussian moat snapshot, PrimePages record-prime snapshot, Scientific
American Apéry article).

This is a different *kind* of near-miss from the old corpus. The analogue
corpus failed on category (engineering, not mathematics). This material is
real number theory aimed at the labs, and two of its signatures genuinely
touch the Hodge lab's machinery — the Eisenstein integers are literally the
ring the sextic's character values live in (§2), and the Beukers integral is
a period integral with an integral lattice and controlled denominators (§3).
Neither supplies an input any open obligation is actually missing: the lab's
character arithmetic is already computed, and its period obligations concern
the sextic's own residues and vanishing cycles, not ζ(3). The honest yield
is two seeded probes (§6) that test whether either signature exposes a gap
in the lab's existing certificates — if a probe hits, the verdict upgrades;
until then, ADJACENT is the receipted verdict, not a courtesy.

## 1. Verdict table

| # | Item | Verdict | One-line basis |
|---|---|---|---|
| 1 | Eisenstein 1844, cubic reciprocity, Crelle 27 (whole-volume PDF + djvu.txt) | **ADJACENT** (strong) | Cubic reciprocity in ℤ[ω] is the arithmetic of the cubic factor of the sextic's order-6 characters, whose Jacobi sums are ℤ[ω]-valued — but the lab already computes its character data; the 1844 OCR text is a reference frame, not a missing input (§2). |
| 2 | Wikipedia "Eisenstein integer" snapshot | **ADJACENT** | The modern, machine-readable form of item 1's content (ℤ[ω] arithmetic, cubic character, reciprocity statement); same basis, usable citation form. |
| 3 | Beukers 1979, irrationality of ζ(2), ζ(3) | **ADJACENT** | Its proof recasts Apéry via a double period integral with integral coefficients and lcm-cubed denominators — period + integrality signature (§3). Landed copy's text is garbled; the signature is verified via item 4's verbatim account, not from this PDF's text layer. |
| 4 | van der Poorten 1979, Apéry's proof report | **ADJACENT** | Carries the Beukers integral verbatim (extracted this run) plus Apéry's recurrences; period-integral signature, no sextic-period input (§3). |
| 5 | Zudilin, linear forms in odd zeta values, arXiv math/0206176 | **ADJACENT** (weak) | Hypergeometric linear forms in 1, ζ(5), …, ζ(11) with a finite permutation-group structure on parameters; zeta values are periods of mixed Tate motives in general, but no obligation consumes Diophantine linear forms (§4). |
| 6 | Wikipedia "Gaussian moat" snapshot | NO BEARING | Prime-walk problem in ℤ[i]/ℤ[ω]; no character-sum, period, or lattice-saturation content for any Hodge obligation. |
| 7 | PrimePages record prime 2524190^2097152 + 1 | NO BEARING | A single primality record; signature-empty for Hodge (and for the other labs, §7). |
| 8 | Scientific American, Apéry constant article | NO BEARING | Popular account of item 3–5's subject; no mathematical content beyond what the papers carry. |

## 2. The Eisenstein cluster — the rigorous test of the sextic-character connection

The suggested connection was tested, not asserted. It is **real, and here is
exactly how far it goes**:

1. **Factorisation of order-6 characters.** ℤ/6 ≅ ℤ/2 × ℤ/3 (CRT), so every
   character of order dividing 6 on a finite field / residue system factors
   uniquely as χ₆ = χ₂ · χ₃, a quadratic character times a cubic character.
   The Fermat sextic's character group is built from order-6 characters (the
   monomial characters of x₀⁶ + … + x₅⁶ = 0), so the cubic factor is not an
   analogy — it is a component of the lab's own character data.
2. **Jacobi sums live in ℤ[ω].** For a character tuple of order dividing 6,
   the associated Jacobi sum is an algebraic integer in ℚ(ζ₆) = ℚ(√−3), whose
   ring of integers is ℤ[ω], ω = e^{2πi/3} = (−1+√−3)/2 — the Eisenstein
   integers. ℤ[ω] is a UFD, and the prime factorisation of Jacobi sums in
   ℤ[ω] is the classical mechanism (Weil; Shioda's Fermat-variety method,
   which the lab's certificates follow) by which character data is evaluated.
3. **Cubic reciprocity is the local law of the cubic factor.** Evaluating a
   cubic residue symbol (α/π)₃ in ℤ[ω] — which is what the factorisation in
   step 2 requires at primes π ≡ 1 (mod 3) — is governed by cubic
   reciprocity, first proved in the landed paper: Eisenstein, "Beweis des
   Reciprocitätssatzes für die cubischen Reste in der Theorie der aus
   dritten Wurzeln der Einheit zusammengesetzten complexen Zahlen", Crelle
   27 (1844), p. 289. Verified in the landed djvu.txt this run: the article
   is item 21 of the volume, opening at journal p. 289 (djvu char offset
   ≈ 490,254; "Reciprocit" ×27, "cubischen" ×45 in the full text), framed
   explicitly as extending Gauss's quadratic-reciprocity proofs to the
   cubic case in the ring built from cube roots of unity.

**Why this is ADJACENT and not HELPS.** The lab's open character-side items
(character-action qualification, Partial in the ledger; HDG-RANK-154 at
4/154) are qualification and rank problems over character data the lab
already computes exactly — no receipt in the lab's records shows a step
blocked for want of a reciprocity law or a ℤ[ω] reference, and the 1844
German OCR text is not a machine-consumable input in any case. What the
cluster does supply: (a) the named historical source and the modern
statement (Wikipedia snapshot) for the cubic factor's arithmetic, should a
character-action certificate ever need to cite the law its ℤ[ω] computations
rest on; (b) a concrete audit question — does the lab's character/Jacobi
machinery anywhere use cubic reciprocity *implicitly* (e.g. a character
value at a split prime computed by an unrecorded route)? That question is
seeded as HDG-X-EISENSTEIN (§6). If the audit finds an unrecorded implicit
use, this cluster upgrades to HELPS retroactively, because it would then be
the missing citation for a step already taken.

Mismatch set, for the record: Eisenstein 1844 proves reciprocity for cubic
residue symbols in ℤ[ω]; it contains nothing about hypersurfaces, Hodge
types, or cycle classes, and the sextic's Hodge condition on a character
(the fractional-part / Hodge-type test in Shioda's method) is not a
reciprocity statement. The connection runs through the *values* of the
character sums, not through the Hodge condition itself.

## 3. Beukers / van der Poorten — the period-integral signature

Van der Poorten's report was extracted on prod3 this run (9 pp, 30,383
chars) and carries Beukers' proof in verbatim form (p. 197 area; "Beukers"
×3, "integral" ×4, "recurrence" ×17 in the extracted text):

> I = −½ ∫₀¹∫₀¹ Pₙ(x)Pₙ(y) · (−log xy)/(1−xy) dx dy = bₙζ(3) − aₙ,
> with Pₙ the Legendre polynomials, bₙ ∈ ℤ, and 2·[1,…,n]³·aₙ integral,
> while |I| decays like (√2−1)^{4n} — hence ζ(3) ∉ ℚ.

Signature, in the lab's terms: **a period integral** (a rational differential
form with a logarithmic factor, integrated over an algebraic domain) whose
value is a linear form in a period (ζ(3)) with **integral structure**
(bₙ ∈ ℤ exactly; aₙ integral after clearing the explicit denominator
2·dₙ³, dₙ = lcm(1,…,n)) and a **decay estimate** that makes the form a
Diophantine witness. Beukers' own 1979 note is the same construction for
ζ(2) and ζ(3) (with the modular/period reinterpretation developed in his
later work); the landed Beukers PDF's text layer is garbled by a legacy
font encoding — re-confirmed by extraction this run (9,212 chars of cipher
substitutions) — so this check relies on van der Poorten's verbatim account
for the integral's exact shape, and the Beukers verdict inherits that
dependency. A cleaner typeset Beukers copy remains an open lead from the
import manifest.

**Why ADJACENT and not HELPS.** The Hodge lab's period-side obligations —
integral Pham + residue (chain step 5), the residue-to-cohomology
comparison — are about the sextic's own periods: Griffiths residues of
rational forms on x₀⁶+…+x₅⁶=0 and Pham's vanishing-cycle pairings. The
Beukers integral is a period of a *mixed Tate* object (an extension whose
periods are multiple zeta values), a different period domain with no
vanishing cycles, no (2,2)-classes, and no character action. No open
obligation takes a ζ(3) linear form as input. What does transfer, at
signature level: the **denominator discipline** — Beukers' dₙ³ is an
explicit, proved denominator bound for a period's integral lattice, the
same species of statement as the lab's integral-saturation indices
(annihilator 2⁵·3⁴, improved 2¹⁰·3⁹) on the Hodge lattice. If the lab's
Pham/residue certificates ever need a worked external example of "period
integral + named denominator bound ⇒ integrality conclusion", this is the
cleanest one in the corpus. Seeded as HDG-X-APERY-PERIOD (§6) as an audit
probe, not as an input.

Non-matches recorded so they are not chased: Apéry's three-term recurrence
for ζ(3) (present in van der Poorten) is a Picard–Fuchs-*type* equation for
a one-variable period, but the lab has no open one-variable Picard–Fuchs
obligation — its period equations are the sextic's, already in hand. The
word "modular" in the Beukers tradition (modular parametrisation of the
Apéry recurrence's generating series) touches no lab obligation either.

## 4. Zudilin — linear forms in odd zeta values

Extracted on prod3 this run (42 pp; abstract verified verbatim): a general
*hypergeometric* construction of linear forms in odd zeta values, recovering
the Rhin–Viola irrationality measures for ζ(2), ζ(3), explaining Rivoal's
theorem, and proving at least one of ζ(5), ζ(7), ζ(9), ζ(11) irrational
("linear form" ×49, "hypergeometric" ×27 in the extracted text). Two
signatures noted: (i) the forms are built from well-poised hypergeometric
series whose parameters carry a finite permutation-group action (the
Rhin–Viola group structure Zudilin's construction systematises) — a finite
group acting on parameter data with invariant linear forms, a distant
skeleton-echo of the lab's character-group averaging, with entirely
different content; (ii) odd zeta values are periods (of mixed Tate motives
over ℤ), so the paper belongs to period theory in the broad sense. Neither
signature reaches a named obligation: no Hodge node consumes Diophantine
linear forms, irrationality measures, or mixed-Tate period estimates.
**ADJACENT (weak)** — citation-frame value for the period side only; no
probe seeded from it, because no cheapest probe exists that could change an
obligation's state.

## 5. NO BEARING items

- **Gaussian moat (Wikipedia snapshot).** The moat problem asks for bounded
  steps between primes in ℤ[i] (and its ℤ[ω] variant). It uses the
  Eisenstein integers as a *setting*, which is exactly the surface-keyword
  trap the signature discipline exists to reject: no character sums, no
  reciprocity, no periods, no lattice saturation. NO BEARING.
- **PrimePages record prime.** A single certified-large-prime record
  (2524190^2097152 + 1). No structure any lab obligation consumes.
  NO BEARING.
- **Scientific American Apéry article.** A competent popular account of
  ζ(3)'s irrationality; every mathematical statement in it is carried, in
  usable form, by items 3–5. NO BEARING.

## 6. Seeded Hodge tech-tree nodes (both Unresolved)

- **HDG-X-EISENSTEIN** — *Cubic-factor audit of the sextic character
  machinery.* Statement: the lab's order-6 character/Jacobi-sum values lie
  in ℤ[ω]; determine whether any character-action or Jacobi-sum certificate
  in the tree uses cubic reciprocity implicitly (character values at primes
  π ≡ 1 mod 3 in ℤ[ω] obtained without a recorded reciprocity step).
  Prerequisites: none (audit of existing tree material). Cheapest probe:
  text grep over the Hodge tree's `src/`, `lean/`, and `docs/` for
  "Jacobi", "Eisenstein", "cubic", "reciprocity", "Z[ω]"/"cyclotomic"
  (light reads only), then read the hits' derivation routes. Outcome
  either way is a result: a found implicit use upgrades the Eisenstein
  cluster to HELPS (missing citation supplied); a clean negative records
  that the character lane is reciprocity-free by construction.
- **HDG-X-APERY-PERIOD** — *Denominator-discipline comparison for period
  certificates.* Statement: compare the Beukers form's integrality package
  (period integral; bₙ ∈ ℤ; denominator exactly 2·dₙ³) against the lab's
  Pham/residue certificate format: does the lab's format record an explicit
  denominator/saturation bound for every period pairing it certifies, the
  way Beukers' does? Prerequisites: chain step 5's finite side (already on
  Muse's surfaces per ledger Part 93). Cheapest probe: read one landed
  Pham/residue certificate and its format doc, and list which integrality
  bounds are fields vs. prose. A gap found here feeds chain step 5
  directly; no gap = the signature is already present-but-named, and the
  node closes as a negative audit.

## 7. Cross-lab flags (Hugh's constant-scanning directive; signature-level only)

- **WCAS:** the import was WCAS's own (odd-zeta linear forms and Apéry
  recurrences are Diophantine-approximation data for its arithmetic
  synthesis work); nothing in this check changes WCAS's own assessment.
  One genuine signature contact: Zudilin's linear forms are integer linear
  forms with controlled denominators — the same typed object as WCAS's
  SNF/Cartan bookkeeping, already native there. No new node.
- **Witness-research lab:** its seeded Kalmár goal
  (kalmar-boundary-audit-001) works on totient generating functions
  G_p(X) vs A_p(X) over prime bases — none of the imported items touches
  totient generating functions or the z=−1 boundary identity. The Eisenstein
  cluster is, however, exactly the kind of pinned external reference its
  goal-binder pattern is built to consume, should a future goal target
  cubic characters. No node seeded; noted for the lab's intake awareness.
- **Collatz:** no contact. Apéry-type three-term recurrences with
  polynomial coefficients are not Collatz witness sequences, and nothing in
  the import bears on crossing/descent data. NO BEARING.
- **Projection:** no contact. No fibre-counting, quotient, or
  minimum-witness-cost content. NO BEARING.
- **Prize:** no contact. The record prime is not an Elf-calculator object.
  NO BEARING.

## 8. Landing status and receipts

- Local deliverable: this file,
  `~/workspace/goals/wst-hodge-lab-rational-hodge-certificates-and-fermat-frontiers/hidden_files/hodge-new-material-check-20261228.md`
  (sha256 recorded in the run report to the main chat).
- Tree landing: attempted the same run into the Hodge lab tree at
  `labs/wst-hodge-lab/docs/hodge-new-material-check-20261228.md` via the
  host_command lane (Hodge bookkeeping lane), chunked + sha-verified;
  outcome recorded in the run report — if the lane was busy, the landing
  stays QUEUED here and is not forced, per Hugh's busyness rule.
- Evidence receipts: prod4 light reads (STATE head, import inventory,
  djvu.txt counts/offsets) under invocation tag `hodge-newmat-p4*`; prod3
  extractions (Beukers garble confirmation, Zudilin abstract, van der
  Poorten Beukers-integral passage) under `hodge-newmat-p3*` /
  `hodge-newmat-zud-*` / `hodge-newmat-vdp-*`, all Dec 28, 2026.
- No GitHub push (Hugh's Dec 28 stop). No sibling-tree edits beyond the
  Hodge note landing itself.
