# Radio handbooks for WCAS — first signature pass + principle→capability mapping

**Filed:** Dec 28, 2026 (America/Whitehorse), WCAS crosslab-evidence.
**Honesty label: FRONT-MATTER / TOC-LEVEL ONLY.** Identifications are from PDF
metadata, title pages, and front-matter extraction (first 6–8 pages per volume).
Principle identifications are from the volumes' titles, series structure, and
front matter — marked *identified-from-structure* until the wg-faiss ingest
lands and full text is retrievable. No full-text reading is claimed.
**Assessment only — no components were built from this note.** Buildable items
are for queueing as WCAS tech-tree nodes.

## The set (18 PDFs — staging status and paths are in the run record)

Hugh's ruling (Dec 28, 2026, 12:15 AM): *"each and every one of those books is
useful data to train off of."* The GitHub exclusion is a **repo exclusion
only — NOT a training exclusion.** Every volume is training data.

1. **Frederick Emmons Terman, *Radio Engineers' Handbook*, McGraw-Hill, 1943.**
   PDF metadata: Title "Radio Engineers' Handbook", Author "Frederick Emmons
   Terman", Keywords "1943 McGraw-Hill"; 1,036 pp. The theory reference of
   the set: circuit/network theory, resonance, amplification, feedback,
   oscillation, modulation, noise, transmission, receiver design
   (identified-from-structure. **Extractor gap:** the scan carries no
   pdftotext-usable text layer anywhere — a full-book pdftotext run
   yields 1,036 bytes, one form feed per page — so the current ingest
   extractor (pdftotext only, no OCR fallback) will produce zero chunks
   from this volume until an OCR pass is run on it. The RCA volumes, by
   contrast, extract richly — e.g. Service Notes 1931–1932 → 2.12 M
   chars, Service Data Vol. V 1949 → 24.0 M chars.)
2. **RCA Victor Service Data series** (Radio Corporation of America, RCA
   Victor Division, Camden, N.J.) — title page verified verbatim on the
   1943–1946 volume: "RCA VICTOR / SERVICE DATA / 1943–1946 / RADIO
   RECEIVERS / PHONOGRAPHS / TELEVISION". Volumes: 1923–1932 (A),
   1932–1938 (B), 1938–1942 (C), 1943–1946, Vol. IV 1947–1948, Vol. V 1949,
   Vol. VI 1950, Vol. VII 1951, and a 1952 volume (filename says Vol. VII —
   front matter OCR-noisy, volume numbering for 1952 unverified).
   Per-model service data: schematics, alignment procedures, voltage charts,
   parts data.
3. **RCA Victor Service Notes series**, 1923–1928, 1929–1930, 1931–1932,
   1933, 1934, 1935, 1936, 1937 — the earlier service-practice corpus
   (front-matter OCR is noisy on these; series identity from filenames +
   partial title-page text).

**Provenance (Hugh, Dec 28, 2026, 12:06 AM):** chosen deliberately — *"I was
well aware of their existing and specifically chose them"*; as a child he had
a copy of "the red covered one," which he believes is "from RCA." Front
matter shows the RCA set is the **RCA Victor Service Data / Service Notes**
series — **no Radiotron Designer's Handbook volume is in the set**; the
second handbook is Terman's. (RCA's Service Data binders were the red-bound
service volumes; the identification of Hugh's childhood copy with this series
is plausible, recorded as his note, not verified beyond the front matter.)
Hugh's framing: *"those books contain most of the logic wcas will need to
adapt"* — the handbooks' logic is substrate WCAS adapts internally, via its
semantics and software-defined information processing and fusion
capabilities (Hugh, Dec 28, 2026, 12:04 AM).

**Front-matter anomaly, recorded plainly:** the file named
`RCA-Service-Data-1923-1932-A.pdf` has front-matter text reading "RCA-Victor
Service Notes Volume I … covers Notes previously issued for the years 1938
to 1942 inclusive" — filename and front matter disagree (bound-volume scan
ordering or a mislabel). Flagged for the ingest-era full-text pass; neither
reading is asserted over the other.

## Principle → WCAS capability mapping

Classification key (same as the differential component family):
**ALREADY PRESENT** (mechanism exists, named) · **PRESENT-BUT-UNNAMED**
(exists in practice, discipline unnamed) · **BUILDABLE GAP** (implementable
internally via WCAS semantics + software-defined processing/fusion; first
test stated) · **ANALOGY-ONLY** (no operational content claimed).

| # | Radio principle (source) | WCAS reading | Class |
|---|---|---|---|
| 1 | Resonance, Q, selectivity (Terman; RCA alignment) | Typed signature matching: a signature "resonates" (matches within tolerance) or not; selectivity = discrimination between near signatures. WCAS matches exactly/typed today; a graded **match-sharpness** (Q-analogue: acceptance bandwidth per signature family) is not yet a named quantity. | PRESENT-BUT-UNNAMED |
| 2 | Impedance matching, max power transfer, reflection (Terman) | Typed handoffs between stages/labs: a mismatched interface reflects work back (returns, rework) instead of transferring it. The supplementary witness reads as a **matching network** between a claim and its checker. Handoff contracts exist; mismatch-loss accounting does not. | PRESENT-BUT-UNNAMED |
| 3 | Superheterodyne conversion to a fixed IF (Terman) | **Signature normalization**: convert every incoming typed record to one canonical intermediate form so downstream stages are built once. Mixing = combining a record with the canonical reference; **image rejection = refusing to let two distinct typed states collapse onto the same canonical form** (the WST typed-zero hazard, in radio dress). Canonical/normal forms + pipeline chunk normalization already do this. | ALREADY PRESENT |
| 4 | Modulation / detection (Terman) | Encoding witness payload onto a carrier record (modulation) and recovering the verdict from receipt traffic (detection). The envelope-detector reading — slow verdict extracted from fast noisy receipts — is suggestive but no WCAS mechanism is claimed for it. | ANALOGY-ONLY |
| 5 | Feedback and stability (Terman) | Iterative loops (recursive refinement, lab cron loops, collector merges) oscillate when loop gain is too high: verdict flapping, settled items reopening. WCAS has seen the phenomenon (receipt flap sequences) and is building the anti-oscillation device — hysteresis (SchmittTransition; tech-tree Amendment 1). A named **stability criterion** (how much contradictory evidence a settled verdict tolerates before reopening) is the discipline this becomes. | PRESENT-BUT-UNNAMED |
| 6 | Noise, SNR, receiver sensitivity (Terman) | Evidence quality: signal = verified receipts; noise = truncated payloads, ambiguous responses, stale state. Verification-by-effect + sha-keyed receipts are the practice; a named **evidence-SNR** per lane/source (verified claims ÷ total claims, and a noise-figure analogue per source) does not exist yet. | PRESENT-BUT-UNNAMED (measure: BUILDABLE GAP) |
| 7 | AGC — automatic gain control (Terman) | Adaptive gate thresholds: scale sensitivity to stream volume/strength so floods don't saturate and weak signals aren't lost. WCAS has fixed caps (ingest tier caps, retry pacing) but no component that adapts thresholds from stream statistics. **Never** applies to authorization gates, which stay absolute (DIFFERENTIAL_METHOD §7). Component: threshold servo over gate statistics. First test: log gate threshold vs receipt-stream volume on existing Collatz/WCAS flows; count clipping events (weak signals missed during floods). | BUILDABLE GAP |
| 8 | Transmission lines, standing waves (Terman) | Long handoff chains: each interface mismatch reflects part of a claim; a claim bouncing between labs unabsorbed = a standing wave. This is the differential pilot's **unclosed cross-lab propagation pairs** (5 found, 1 closed) in radio dress. The fix discipline — terminate every handoff in a matched load, an owning lab that absorbs the claim — is already the operating pattern. | PRESENT-BUT-UNNAMED |
| 9 | Alignment procedure (RCA Service Data) | Step-by-step calibration against specified test points with expected readings: inject known signal, measure, adjust to spec. WCAS's CalibratedProbe and receipt-checked run procedures are this pattern. The RCA volumes are its historical template. | ALREADY PRESENT |
| 10 | Voltage/resistance charts (RCA Service Data) | Expected-state tables: compare measured state against the chart to localize a fault to one stage. WCAS's STATE files + receipt inventories serve as the chart (e.g. the run-815 fleet receipt-count discrepancy localized by chart deviation); the diagnose-by-deviation discipline is practiced, unnamed. | PRESENT-BUT-UNNAMED |
| 11 | Signal injection / signal tracing (RCA practice) | Fault isolation by injecting a known typed probe at successive stages and watching where it degrades — bisection. The differential method itself is this: inject a discrepancy, watch where it amplifies. Probes and bounded diagnostic jobs already do it. | ALREADY PRESENT |
| 12 | **Fusion**: diversity reception, multi-path combining, direction finding (Terman; RCA practice) | Combining multiple typed evidence streams into one verdict. WCAS does this today in two places: the Prize collector merge (workers/ only, manifest last) and cross-node verification (Projection r3 ladder: identical logs on two nodes = same signal via independent paths, agreement = confidence). No named fusion component with stated combining rules exists (e.g. weight receipts by lane reliability — maximal-ratio analogue — vs first-verified-wins — selection analogue). Component: **FusionVerdict** with explicit combining rules. First test: re-derive the r3(93) cross-node verdict and one collector merge under stated rules; compare with the ad-hoc outcomes. | PRESENT-BUT-UNNAMED (component: BUILDABLE GAP) |
| 13 | TRF vs superheterodyne architecture (RCA Notes, early volumes) | Architectural contrast: tuned-radio-frequency = every stage individually tuned (per-lab bespoke handling); heterodyne = one canonical IF (row 3). WCAS's drift toward canonical forms is the heterodyne choice; the early RCA volumes document the pre-canonical era's costs. | PRESENT-BUT-UNNAMED |
| 14 | Regenerative feedback (RCA Notes, early volumes) | Positive feedback held at the edge of oscillation for sensitivity — recursive refinement run near divergence. Evocative; no operational WCAS content claimed. | ANALOGY-ONLY |

## Which volumes carry which principle families (identified-from-structure)

- **Terman (1943):** theory for rows 1–8 (resonance/Q, networks/matching,
  heterodyne, modulation, feedback/stability, noise) — the reference the
  applied volumes assume.
- **RCA Service Data 1943–1946, Vols. IV–VII (1947–1952):** rows 9–11 in
  applied form (alignment, voltage charts, signal tracing), plus TV
  servicing in the later volumes; also a large library of concrete per-model
  typed instances — specimen corpora, cf. the differential library's tests
  on real specimens.
- **RCA Service Notes 1923–1937 + Service Data A/B/C (1923–1942):** rows
  9–11 in early form, plus rows 13–14 (TRF-era practice, regeneration) —
  the historical record of the pre-heterodyne architecture.

## Retrieval verification (once ingest lands)

Distinctive-phrase probes via `corpus/corpus-index/query_index.py --corpus books`:
- Terman: "Radio Engineers' Handbook" / "Terman" front-matter chunks
  (tier-1, first 8 pages) — expected to return NOTHING until the OCR
  gap above is closed; a null Terman result confirms the gap, it is not
  an ingest failure.
- RCA 1943–1946: "RCA VICTOR SERVICE DATA" title-page text.
A positive hit on each confirms the staged copies entered the store; run
after the next guard-fronted cycle completes (do not run the cycle from
this lane; do not touch the store lock).
