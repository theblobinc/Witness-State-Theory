record_id: math-sigset-zorn-20261228
record_kind: signature-set
volume_id: zorn-understanding-real-analysis-2e
book_title: Understanding Real Analysis, Second Edition
author: Paul Zorn (St. Olaf College, Northfield, Minnesota)
publisher: CRC Press / Taylor & Francis, 2018 (Textbooks in Mathematics)
isbn: 978-1-1380-3301-6
pages: 355
extraction: PyMuPDF text layer on vm1 (born-digital, no OCR); 629,651 chars; 521 theorem-like statements located
source_file_sha256: d1e4d1392ec6a53ca4825d1facf0932aaa3124fe5f6ab66a8f4cb53d66023559
framing: The author wrote with no knowledge of witness state theory or bijective (DUO) numeration. The WST/DUO differencing layer below is the value-add applied by this lab, not a claim about the source. Verdicts: ALREADY PRESENT / PRESENT-BUT-UNNAMED / ANALOGY-ONLY / BUILDABLE GAP.
provenance: supplied_by: Hugh (books intake, Dec 2026); extraction: PyMuPDF, node: vm1, date: 2026-12-28; github: excluded (corpus folder)

# Zorn, Understanding Real Analysis (2e) — concept signatures under WST/DUO differencing

Volume structure (verified from contents, pp. 8–9): (1) Preliminaries:
Numbers, Sets, Proofs, and Bounds — incl. §1.8 Bounds, §1.9 Completeness;
(2) Sequences and Series — incl. §2.4 Cauchy Sequences, §2.7 Lim sup and
lim inf; (3) Limits and Continuity — incl. §3.4 Uniform Continuity, §3.5
Topology of the Real Numbers, §3.6 Compactness; (4) Derivatives — incl.
§4.3 The Mean Value Theorem, §4.5 Taylor Series; (5) Integrals — the
Riemann integral, §5.1–5.4.

---

## math-sig-zorn-001 — Completeness axiom and the supremum
- location: §1.8–1.9; used immediately in Thm 2.3 (monotone bounded sequences
  converge, proof via supremum of the range).
- typed_zero_behaviour: n/a.
- wst_duo_differencing: the supremum is an extremal record: a bound together
  with the approximation property (no smaller bound works). It is a value
  certified by a two-sided condition — the shape of a witnessed extremum.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS extremal/envelope records (Collatz min-A envelope —
  the staircase = min-A envelope is a supremum-style attainment record).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (foundation of all analysis).

## math-sig-zorn-002 — ε–N convergence: the witnessed limit
- location: Ch. 2 (§2.1–2.2); algebra of limits Thm 3.3 for functions.
- typed_zero_behaviour: the error |a_n − L| is driven below every ε > 0;
  zero error is never asserted at any finite stage — the "zero" is a limit
  statement carrying its modulus, not a value.
- wst_duo_differencing: the ε–N definition is a witness-carrying definition:
  to claim convergence is to supply the modulus N(ε). Nineteenth-century
  analysis already refused bare existence here — the certificate is part of
  the statement. This is the classical ancestor of the lab's witness
  discipline.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: programme-wide witness discipline (WitnessedPair
  records carry their certificates the same way).
- cheapest_verification: textual restatement.
- present_day_status: still-load-bearing.

## math-sig-zorn-003 — Cauchy sequences: self-witnessing convergence
- location: §2.4.
- typed_zero_behaviour: pairwise differences |a_m − a_n| → 0 internally; no
  external limit object is named.
- wst_duo_differencing: a Cauchy sequence certifies its own convergence from
  internal differences alone — the evidence does not name the endpoint. The
  reals are then CONSTRUCTED as the completion: the limit is a typed record
  built from the sequence, not an assumed point. Direct analogue of the
  Collatz lab's finite-descent evidence, which certifies behaviour without
  naming a closed form.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: Collatz lab evidence records; WCAS TypedDelta
  (internal differences as first-class data).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (completion constructions are the
  standard route to R, p-adics, and function spaces).

## math-sig-zorn-004 — lim sup / lim inf: the extremal pair
- location: §2.7 ("A Guided Discovery").
- typed_zero_behaviour: the gap lim sup − lim inf ≥ 0 always; the gap is
  typed-zero (both extrema equal) iff the sequence converges. Divergence is
  not a failure flag — it is a positive gap value.
- wst_duo_differencing: this is structurally a WitnessedPair with a
  TypedDelta: two extremal witnesses bracket the behaviour, and the delta
  between them is the convergence certificate (zero) or the measured
  obstruction (positive). The strongest single structural match in the book.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS WitnessedPair / TypedDelta records; Collatz
  envelope pairs (min/max attainment records).
- cheapest_verification: restate §2.7's convergence criterion as a
  pair-with-gap record and check it against the WCAS core types
  (src/wcas_components) — a one-page note, no computation.
- present_day_status: still-load-bearing.

## math-sig-zorn-005 — Riemann integrability: upper/lower sum pair
- location: Ch. 5 (§5.1–5.3); Prop. 5.2 (constant functions), Prop. 5.3
  (nonnegative integrands).
- typed_zero_behaviour: for each partition P, L(f,P) ≤ ∫f ≤ U(f,P); f is
  integrable iff the gap U − L can be refined below any ε. The integral is
  the unique value the pair collapses to; a non-integrable function is one
  whose pair keeps a positive gap (e.g. Dirichlet-type examples) — again a
  measured obstruction, not an absence.
- wst_duo_differencing: same pair-with-gap pattern as math-sig-zorn-004, now
  computational: refinement is a procedure that shrinks the typed delta.
  Interval arithmetic in modern numerics is this exact discipline made into
  a number system — the closest classical relative of DUO typed arithmetic
  in the whole volume.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS interval/refinement motifs; Collatz bound pairs
  (envelope attainment A_min(k) = t_k verified as a collapsing pair).
- cheapest_verification: textual restatement against wcas_components types.
- present_day_status: still-load-bearing (Riemann sums remain the
  computational form of integration; Lebesgue theory supersedes it for
  research foundations but not for numerics).

## math-sig-zorn-006 — Compactness: finite witnesses from infinite covers
- location: §3.5–3.6 (new in the 2nd edition): open-cover definition,
  Heine–Borel on the line.
- typed_zero_behaviour: n/a.
- wst_duo_differencing: compactness extracts a FINITE subcover — a finite
  witness — from an arbitrary infinite cover. The theorem pattern "infinite
  data, finite certificate" is the pattern the fleet's finite checks rely on
  (finite verification of an infinite claim, with the finiteness itself the
  content).
- verdict: ANALOGY-ONLY
- candidate_matches: finite-check certificates programme-wide (e.g. Hodge
  finite-layer certificates).
- cheapest_verification: textual.
- present_day_status: still-load-bearing.

## math-sig-zorn-007 — Rolle / Mean Value Theorem: existence without a witness (contrast case)
- location: §4.3 (Rolle Thm 4.10; MVT via EVT-based proof).
- typed_zero_behaviour: the conclusion is f′(c) = 0 for some c — an
  un-witnessed zero: the proof (extreme value theorem + Fermat) asserts the
  point exists but constructs no approximation to it.
- wst_duo_differencing: recorded as the CONTRAST case. Classical analysis
  tolerates pure-existence conclusions; the WST/DUO discipline treats an
  un-witnessed existence claim as an incomplete record — the c must be
  carried, approximated with a typed error, or the claim downgraded. The
  differencing layer's value-add is visible precisely where the source is
  silent.
- verdict: ANALOGY-ONLY (flagged as a named absence — the differencing
  target, not a match)
- candidate_matches: none claimed; motivates witness-carrying restatements.
- cheapest_verification: textual.
- present_day_status: still-load-bearing as mathematics; its proof style is
  the thing the differencing layer upgrades.
