# WCAS crosslab note — search-enrichment proof cycle (xavi-search Research mode)

- Lab: WCAS (wst-arithmetic-synthesis-lab), Mandate A3 internet-source rule.
- Date: Dec 30, 2026 (America/Whitehorse).
- Status: LEAD — unverified internet source. Per Mandate A3, this counts as evidence
  only once the math is verified exactly (computation or Lean). Recorded as a lead,
  not a result.
- Avenue: HODGE-LIAISON-PEEL / Track A (signed-cancellation degree law; surviving
  obstruction = rank-2 non-K3 Hassett loci as |Delta| -> infinity, no degree cap).

## Provenance

- Source surface: xavi-search backend (Hugh's search engine), Research mode,
  GET http://127.0.0.1:9810/v1/search on prod4 (service root /datastore2/xavi-search,
  podman hostnet container, health 200 at proof time).
- Query: "Hassett cubic fourfold associated K3 surface discriminant"
- Retrieval date: Dec 30, 2026.
- Engines selected by the backend for this query: arxiv, bpb, crossref, europe-pmc,
  openalex, pubmed, semantic-scholar, wikipedia (engine_status_summary at proof time:
  healthy 3, timeout 1, empty 3, blocked 1). 43 results returned (66 for a longer
  query variant); 22 of the results carried an arxiv url.
- Hit used: arXiv:1808.01179 — Emma Brakkee, "Two polarized K3 surfaces associated
  to the same cubic fourfold" (arXiv v3; first submitted 2018-08-03).
  URLs: http://arxiv.org/abs/1808.01179v3 ; API record fetched via
  https://export.arxiv.org/api/query?id_list=1808.01179 on Dec 30, 2026.

## Headline claim (as stated by the source; NOT verified by us)

For infinitely many discriminants d, special cubic fourfolds of discriminant d are
related to polarized K3 surfaces of degree d via their Hodge structures (Hassett).
For half of those d, each associated K3 surface (S, L) canonically yields another
one, (S^tau, L^tau). The paper proves S^tau is isomorphic to the moduli space of
stable coherent sheaves on S with Mukai vector (3, L, d/6), and explains for which
d the Hilbert schemes Hilb^n(S) and Hilb^n(S^tau) are birational.

## Typed-signature sketch (WCAS method; our typing, not the paper's)

- Domain: special cubic fourfolds lying in a K3-associated Hassett divisor C_d
  (d satisfying Hassett's K3-association conditions), restricted further to the
  "half of the d" where the canonical second K3 exists.
- Codomain: ordered pairs ((S, L), (S^tau, L^tau)) of polarized K3 surfaces of the
  same degree d, exchanged by the canonical involution tau.
- Correspondence data: tau is an involution (applying it twice returns the original
  pair) preserving the discriminant/degree d; S^tau is realized as a moduli space
  of sheaves on S with fixed Mukai vector (3, L, d/6) — a bijective correspondence
  at the level of the two associated K3 surfaces, not a new cycle on the fourfold.
- Typed-zero / gap behaviour: the construction is DEFINED only on the K3-associated
  locus. On non-K3 Hassett loci it is a typed gap (no associated K3 exists, so the
  map has no value there) — which is precisely the surviving-obstruction region for
  R2.H3.R3.H1.R2.H2 (rank-2, non-K3, |Delta| -> infinity, no a priori degree cap).
  This lead therefore sharpens the obstruction by contrast: it characterizes the
  structure on the side where K3 transfer works; it supplies nothing on the
  non-K3 side, and must not be read as progress there.
- Match candidates: HODGE-LIAISON-PEEL (obstruction scoping), HODGE-MOTIVE-TRANSFER
  (sheaf-moduli realization of a Hodge-theoretic partner), the Dec30I upstream
  GorensteinBiliaisonAndHodgeLatticeLLLBridge line (discriminant-side bookkeeping).

## Cheapest deciding probe (queued, not run here)

Extract from the paper the exact arithmetic condition on d for "half of the d"
(the K3-association refinement) and check it against the lab's existing Hassett
discriminant bookkeeping for the small anchors (Delta = 27, 36, 51, 64): a finite
exact-arithmetic check that would either confirm the lead's condition matches the
lab's records or sharpen the blank. Until that probe (or a Lean qualification)
lands, this note stays a LEAD.

## Proof-cycle statement

This note is the deliverable of the Dec 30, 2026 search-enrichment proof cycle:
xavi-search (Research mode) -> arXiv hit -> abstract fetched -> typed lead staged
into the WCAS ingest source area. Ingest itself is the standing ingest cycle's
lane; this note was staged only, never ingested by hand.
