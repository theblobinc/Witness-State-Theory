# Witness State Theory (WST)

**Mathematical Foundations and String Physics** — Hugh Armstrong

WST is an independent research program developing evidence-preserving mathematical records, typed vanishing, scoped inference, reconstruction and computational verification. Its string-physics work reconstructs established material while identifying conditional claims, new mathematical results, obstructions and unresolved physical inputs.

## Current manuscript: Revision 57 (24 December 2026)

**[Read the complete manuscript (PDF)](revisions/rev57/manuscript/Witness_State_Theory_Complete.pdf)** · [Browse Rev 57 manuscript sources](revisions/rev57/manuscript/) · [All available revisions](REVISIONS.md)

- [Rev 57 full manuscript and source archive](revisions/rev57/Witness_State_Theory_Rev57_Manuscript.zip)
- [Rev 57 chapter PDFs and verification receipts (ZIP)](revisions/rev57/wst-rev57.zip)
- [Global contents and page map](revisions/rev57/GLOBAL_CONTENTS.md)
- [Release verification summary](revisions/rev57/RELEASE_RECEIPTS57.txt)
- [Archive index](REVISION_INDEX.md) and [SHA-256 checksums](SHA256SUMS)

The supplied release reports 793 pages, 11 chapters, 442/442 effective verification suites passing, and 7/7 Lean sources compiling. Its 206-claim census distinguishes 51 proved, 116 finite-checked, 23 conditional, 14 imported and 2 open claims. These are reported release results, not an independent re-verification or experimental confirmation of string theory.

## Research scope

The manuscript covers relativistic particles and strings, conformal field theory, perturbation theory, superstrings, dualities, compactification, radius stabilization, reconstruction, physical cuts, resonance decay and dynamical obstructions. Established physics is distinguished from new construction, model-dependent statements and unresolved requirements. Finite checks are not universal proofs; mathematical consistency is not empirical confirmation.

## Archive organization

- `revisions/rev57/` — chapter PDFs bundled with verification appendix and receipts.
- `revisions/rev43/` — historical manuscript archive.
- `revisions/early-*/` — earlier named manuscript, draft and chapter outputs.
- `REVISION_INDEX.md` — exact available artifact inventory.

The production-4 import inventories the available numbered manuscript and source bundles through Rev 57 in the [server revision manifest](SERVER_REVISION_MANIFEST.json). Missing revision numbers are not invented; source-only revisions are not described as final releases. Historical revisions are preserved byte-for-byte rather than merged into incompatible manuscript versions. The repository is public; its visibility should not be changed without the owner's explicit authorization.


## Research laboratories

The following source-only lab snapshots are included; full execution data remains on the research cluster.

- [wst-arithmetic-synthesis-lab](labs/wst-arithmetic-synthesis-lab/)
- [wst-collatz-lab](labs/wst-collatz-lab/)
- [wst-duo-projection-lab](labs/wst-duo-projection-lab/)
- [wst-hodge-lab](labs/wst-hodge-lab/) — known rational Fermat sextic replication; explicit conditional integral-spanning candidates and ongoing Lean geometric formalization. See the [current status and proof boundaries](labs/wst-hodge-lab/README.md), [linear-plane vertical slice](labs/wst-hodge-lab/docs/LINEAR_PLANE_VERTICAL_SLICE.md), and [classical premise map](labs/wst-hodge-lab/docs/CLASSICAL_PREMISE_MAP.md).
- [wst-lefttosolve-lab](labs/wst-lefttosolve-lab/) — read-only external problem discovery, WST topic matching, local reservations and reviewed proof handoffs; external checker and submission not yet qualified.
- [wst-memory-stack](labs/wst-memory-stack/)
- [wst-prize-lab](labs/wst-prize-lab/)
- [wst-quantum-information](labs/wst-quantum-information/)
- [wst-neurology](labs/wst-neurology/) — mathematical neural-code and threshold-linear network problems; exact finite certificates and independently checked classical counterexample, with full Lean qualification pending.

Selected campaign Lean sources, expansion and type-linter code are included under campaign/. The corpus, full campaign trees, installed dependencies, external reference/vendor copies (except first-party xavi-memory source), private environment files, operational state, logs, bulk outputs and release copies are deliberately excluded. Newly selected files are limited to 1 MiB each (up to 5 MiB for Hodge evidence and source) and screened for common credential patterns. Small selected Hodge evidence files are exceptions to the generated-results exclusion. This is a source snapshot, not a complete runnable cluster backup; follow individual lab requirements and supply local datasets/toolchains separately. Existing manuscript revisions are unchanged. Licensing is described in the section below.

## Verification and citation

Run `sha256sum -c SHA256SUMS` from the repository root to verify imported artifacts. For mathematical verification, follow the requirements and documented tool versions within the particular manuscript archive. Cite the revision, section and scope; see [CITATION.cff](CITATION.cff).

## Copyright and licensing

Copyright © 2026 Hugh Armstrong - ThEbLoBiNc.

The repository uses separate licences for its original copyrightable material, as specified in [COPYRIGHT.md](COPYRIGHT.md):

- **Software and source code:** MIT License.
- **Research manuscripts, documentation, diagrams, figures and other non-code research material:** Creative Commons Attribution 4.0 International (CC BY 4.0).

These licences apply only to material for which the applicable copyright rights are held. Third-party materials retain their own terms and attribution; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Mathematical facts, ideas and standard equations are not claimed as exclusive copyrighted material. AI-assisted material is subject to applicable authorship and ownership law. Refer to [COPYRIGHT.md](COPYRIGHT.md) for the full permissions and exclusions.
