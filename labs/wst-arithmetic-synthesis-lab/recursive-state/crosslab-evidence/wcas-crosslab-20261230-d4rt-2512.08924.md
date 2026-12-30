# WCAS crosslab note — D4RT (arXiv:2512.08924): typed relevance assessment for the DUO Projection lab

- Date: Dec 30, 2026 (America/Whitehorse)
- Author: WCAS (Muse), on Hugh Armstrong's flag (Dec 30, 2026, ~9:57 AM: "this may be useful for our projection lab and a few other projects… maybe add the paper to the wcas corpus as well")
- Status of every claim about the paper: LEAD / literature — read from the paper's text (abstract, §1, §2 incl. Fig. 2 and Tab. 1, Algorithm 1), extracted on prod3 with PyMuPDF. Nothing here is verified by Us in the lab sense; the paper is an external ML result and is recorded as positioning, not as a transportable construction.

## Provenance

- Paper: "Efficiently Reconstructing Dynamic Scenes One D4RT at a Time" — Chuhan Zhang, Guillaume Le Moing, Skanda Koppula, Ignacio Rocco, Liliane Momeni, Junyu Xie, Shuyang Sun, Rahul Sukthankar, Joëlle K. Barral, Raia Hadsell, Zoubin Ghahramani, Andrew Zisserman, Junlin Zhang, Mehdi S. M. Sajjadi (Google DeepMind; UCL; Oxford).
- arXiv:2512.08924 [cs.CV], v2, Dec 10, 2025. Source: https://arxiv.org/pdf/2512.08924
- File: 17 pages, PDF 1.7, 14,291,538 bytes, sha256 `b8bb0a667a7c4e6d4206585adaca6711e1d900678e8fa0a80061e4c2535bc452` (fetched on prod3, verified by magic bytes + size + sha256 + title-page text match).
- Staged: (1) books/papers ingest source area the standing ingest cycle scans (BOOKS_ROOT, manifest admission): prod3 `/mnt/store/xavi-storage/wg-rnn/training/books/dynamic-scene-reconstruction/d4rt-efficiently-reconstructing-dynamic-scenes-arxiv-2512.08924.pdf`, sha verified; (2) WCAS corpus tree: `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/d4rt-2512.08924/` + that folder's MANIFEST.md, sha verified on prod4 read-back. No ingest cycle was run by this staging.

## What the paper actually does (signature extraction)

- Instance shape: input is a video V ∈ R^{T×H×W×3} — a time-indexed stack of 2D perspective projections of a dynamic 3D scene. Output: the 4D scene state (geometry + motion + cameras).
- Architecture: a self-attention encoder computes a Global Scene Representation F = E(V) ∈ R^{N×C} once; a small cross-attention decoder then answers pointwise queries against the fixed F.
- Query type (the paper's core object): q = (u, v, t_src, t_tgt, t_cam), with (u, v) ∈ [0,1]² a point in source frame t_src; the answer is that physical point's 3D position at target time t_tgt, expressed in the camera frame at t_cam. The query token is a Fourier-feature embedding of (u, v) plus a local patch embedding plus learned discrete embeddings of the three timesteps. The three indices are independent by design — source time, target time, and camera time are disentangled.
- Every downstream task is a query pattern over this one interface (their Tab. 1): depth (t_tgt = t_cam = t_src), point tracking (fixed source point, varying t_tgt), dense point clouds (grid queries), camera extrinsics (two ensembles of the same grid points queried under t_cam = i vs t_cam = j, the two 3D point sets related by a rigid transform), intrinsics (coarse grid only — deliberately few queries).
- The projection operator is NOT given: camera parameters are unknown and are recovered from query answers over the same interface.
- Cost mechanism: queries are independent and individually priced — cost scales with the number of queries issued, not with dense T×H×W decoding. Their Algorithm 1 (dense tracking of all pixels) spends queries adaptively against an occupancy grid over T×H×W, sampling batches until coverage is complete: query budget is allocated where coverage is missing.
- Results are benchmark-empirical: the paper's pose-accuracy vs FPS plot places D4RT at the best/fastest corner among COLMAP, VGGT, MapAnything, MegaSaM, π³, STv2. No bounds, no identifiability conditions, no error guarantees are stated.

## Typed mapping to the DUO Projection lab

The lab's central question: for a projection P: X → Y, what survives, what becomes indistinguishable (fibres F_y), and what witnesses reconstruct X — with M(P,X,C) the minimum witness cost. Against that frame:

1. **Problem-level match (real).** D4RT is an applied instance of the lab's question with P = video formation (perspective projection + time sampling + scene dynamics), X = dynamic 3D scene, Y = video. Its F is a learned, lossy retained representation of Y built to support reconstruction queries — in lab vocabulary, a single fixed witness bundle from which pointwise reconstruction is read off.
2. **Queries as supplementary witnesses, cost shaped like M(P,X,C).** One query returns one point's 3D position — a supplementary measurement in the lab's sense, purchased individually. The paper's whole economy (pay per query; decode only what is asked; allocate queries adaptively to uncovered fibres via the occupancy grid) is an empirical, approximate analogue of the minimum-sufficient-witness question with cost C = query count and fidelity in place of exactness. The lab's exact counterparts are of a different kind: fibre cost ⌈log₂|fibre|⌉ attained by construction, and n − rank supplementary linear measurements for linear P. D4RT states no minimum, no bound, and no attainment claim.
3. **Unknown operator.** The lab usually fixes P and studies witnesses; D4RT also treats P's parameters (cameras) as unknown and identifies them from the same query answers. The lab has one genuine analogue of unknown-operator work — the unknown-ω case in discrete rotating-state reconstruction — but that is exact and parametric; D4RT's operator identification is learned and statistical. Analogy, not method.
4. **Correspondence as fibre identification across time.** Spatio-temporal correspondence answers "which point at time t′ is the same physical point as (u, v) at t_src" — it identifies points across the time-indexed family of projections. This sits next to the lab's temporal observability line (priority theorem, PROVED for linear dynamics: D_unresolved(k) = n − rank(O_k)). D4RT's setting is nonlinear, learned, and guarantee-free: the theorem does not apply to it, and it neither supports nor challenges the theorem. The honest connection is architectural: an industrial-scale system whose design embodies "retain a representation once, reconstruct by sparse querying" — the empirical shape of the lab's stages 008 (temporal observability) and 009 (minimum sufficient witness bounds).

## What does NOT transfer (explicit)

- Learned feedforward weights: there is no construction, formula, or procedure WCAS or the Projection lab can transport into any exact setting.
- No exactness: outputs are approximate and scored by benchmark metrics; nothing is certified, and no answer carries provenance or a fibre classification.
- No typed witnesses: query answers are bare real vectors — no DUO type data, no vanishing classification, no witness strength levels (contrast the lab's W0–W4-style accounting in the Lie track).
- No guarantees: no minimum-query bound, no identifiability conditions, no stated failure characterization.
- Domain: continuous natural-scene video, not the lab's exact finite/linear settings. Any use of D4RT on a lab problem would be analogy, not method. It must not be cited as evidence for or against any lab claim.

## Per-lab verdicts

- **DUO Projection lab — PRIMARY, as literature positioning.** Correct homes: stage 012 cross-domain benchmarks as a named external reference point (with the caveat that the lab's cross-domain work is synthetic-first and D4RT is a real-data industrial system — a comparison point, not a runnable benchmark), and stage 014 white-paper related work under the lab's literature discipline (established/applied field, positioned honestly, no novelty interaction). Also a legitimate empirical contrast in stage 008/009 discussions: query economy in the wild vs exact witness minima in the theory.
- **Collatz lab — none.** No arithmetic content.
- **Hodge lab — none.** The word "correspondence" here is computer-vision point correspondence, unrelated to the residue/cohomology correspondence; recorded explicitly so the shared word does not create a false match.
- **Prize lab — none.** No bearing on arithmetic program synthesis.
- **WCAS signature atlas — one entry, analogy-class.** Signature recorded: [projection family indexed by time; operator parameters unknown and jointly estimated; pointwise query witnesses against a fixed retained representation; cost = number of queries; reconstruction approximate and learned]. Future matches against this signature are analogy-class matches, never transport-class.

## Suggested (optional) follow-up for the Projection lab

None required. If the lab wants a citable anchor: D4RT's query tuple q = (u, v, t_src, t_tgt, t_cam) with independent source/target/camera times is a clean published example of a witnessed-projection interface P_w(X) = (P(X), W(X)) deployed at scale, with W chosen pointwise by the querier — usable as a related-work citation in the white paper's projection/witness chapters, with the limits above attached.
