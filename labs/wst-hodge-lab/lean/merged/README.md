# Hodge lab — merged research reference

**Source snapshot:** `b56ae486d6f00cdf1233f91a7e31d58e75e5a7c5`. **432 exact copied source files**, 178 tracked documentation files indexed, 2678 extracted expressions.

This is a reference bundle, not a new Lean package or proof of the general Hodge conjecture. Original files stay in their canonical locations. The copy hierarchy below preserves names and namespaces; do not import every copy together or count mirrored copies as new verified modules.

## Contents

| File | Purpose |
|---|---|
| [Hodge_Equations.tex](Hodge_Equations.tex) | Main readable LaTeX equation compendium. |
| [Hodge_Equations.pdf](Hodge_Equations.pdf) | Compiled compendium. |
| [OMA.tex](OMA.tex) | General Hodge/OMA reductions and scope. |
| [Fermat.tex](Fermat.tex) | Fermat characters, cycles, lattice and geometric frontier. |
| [Kalmar.tex](Kalmar.tex) | Kalmár arithmetic, periods, Picard–Fuchs and geometry. |
| [Equation_Source_Catalogue.tex](Equation_Source_Catalogue.tex) | Source-referenced raw expression catalogue, printable ASCII transcription. |
| [Equation_Source_Catalogue.pdf](Equation_Source_Catalogue.pdf) | Compiled raw expression catalogue. |
| [BUILD_RECEIPT.json](BUILD_RECEIPT.json) | PDF and source verification results. |
| [equation-index.json](equation-index.json) | Exact UTF-8 expressions, source provenance and line spans. |
| [LEAN_SOURCE_INDEX.md](LEAN_SOURCE_INDEX.md) | Every mirrored Lean file with title/declaration hints and links. |
| [LEAN_DECLARATION_INDEX.md](LEAN_DECLARATION_INDEX.md) | Lexical declaration locator, not an axiom audit. |
| [SOURCE_MANIFEST.json](SOURCE_MANIFEST.json) | Original paths, copy paths, exact SHA-256 digests, document provenance. |
| [build_snapshot.py](build_snapshot.py) | Reproducible source mirror and catalogue generator. |

## Copied source groups

| Original directory | Files |
|---|---:|
| `lean` | 244 |
| `lean/drafts` | 184 |
| `lean/examples` | 2 |
| `lean/tame-input-pilot` | 2 |

All tracked lab Lean and existing LaTeX/support sources are included (excluding this merged folder). At this snapshot no pre-existing LaTeX source was found in the tracked lab. Archived historical collaborator input ZIPs are still kept in the original `witnesses/` directory; they are not presented as current Lean modules. Untracked files are excluded from this public reference. The expression catalogue covers explicit math syntax plus selected math-like code and standalone lines; equations only encoded in prose or Lean may not be extracted. The full exact Lean sources and original documentation remain authoritative.

## Build

From this folder:

```sh
pdflatex -interaction=nonstopmode -halt-on-error Hodge_Equations.tex
pdflatex -interaction=nonstopmode -halt-on-error Hodge_Equations.tex
pdflatex -interaction=nonstopmode -halt-on-error Equation_Source_Catalogue.tex
```

Rebuild the snapshot with `python3 build_snapshot.py` in the canonical checkout. Existing mirror files with different bytes are rejected rather than overwritten; use a reviewed refresh for changed copies. No proof qualification is inferred from a filename, compilation of this PDF, or a copied source.
