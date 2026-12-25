# Witness State Theory

Standalone eleven-chapter edition. Start with `Witness_State_Theory_Complete.pdf`. Editable Markdown, LaTeX, chapter PDFs, illustrations, verification scripts, logs, a continuum amplitude evidence record and Lean sources accompany the book. Historical information is confined to `release_records/` and `CHANGELOG.md`.

## Reproduction

Run the nine `verification/verify_chapterN.py` scripts (N=1–9), `verify_evidence_and_regressions.py`, `verify_analytic_fragment.py`, `verify_typed_wire_and_extensions.py`, `verify_capstone.py`, `verify_weyl_resonance.py` and `verify_composed_witness.py` from the package root with Python, SymPy, NumPy and mpmath installed. The capstone script writes `verification/amplitude_witness.json`; its `check_amplitude` function can replay the complete record. Every script has an exit record and log. Chapter 10 uses the capstone suite. Chapter 11 uses the composed witness suite, which writes `verification/composed_rate_witness.json`; `check_graph` replays the fixed physical claim graph. These finite checks do not substitute for the manuscript's mathematical proofs.

LaTeX sources build with XeLaTeX from the package root; run twice to resolve the contents. The front matter and combined PDF are generated from the chapter PDFs. Lean sources are compiled and verified under the current pin (Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679) on prod4; see `formal/STATUS.md` for the compilation receipts and the scientific scope notes. The chapter 2 equation and exercise maps are in `release_records/`.

Integrity: `sha256sum -c SHA256SUMS.txt` from the extracted directory.
