# Witness State Theory (WST)

**An evidence-preserving framework for mathematical reasoning, formal verification and recursive research**

Founded and developed by **Hugh Armstrong — ThEbLoBiNc**.

[Current manuscript (PDF)](revisions/rev57/manuscript/Witness_State_Theory_Complete.pdf) · [Revision history](REVISIONS.md) · [Research laboratories](#research-laboratories) · [Verification](#verification-and-reproducibility) · [Licensing](#copyright-and-licensing)

## About the project

Witness State Theory (WST) is an independent, open research programme developing mathematical and computational methods for representing not only the result of a calculation or inference, but also the evidence, assumptions, transformations and admissibility conditions supporting that result.

WST is intended as a general-purpose framework that can be applied alongside existing mathematical and scientific theories. Its purpose is to support systematic verification, reconstruction, identification of unresolved obligations, and iterative refinement of a theory without losing information about how its conclusions were obtained.

The principal manuscript, *Witness State Theory: Mathematical Foundations and String Physics*, uses string theory as a well-documented, mathematically rich reference domain for developing and evaluating these methods. WST is not principally an attempt to replace string theory or establish a new fundamental physical theory. Its wider research programme extends to number theory, algebraic geometry, quantum information, computation, mathematical neuroscience and evidence-governed knowledge systems.

## Research principles

| Principle | Research objective |
|---|---|
| Witness states | Preserve a mathematical object's relevant evidence, provenance and scope alongside its observable representation. |
| Witness-preserving transformations | Record which information is retained, transformed or lost during an operation. |
| Typed vanishing | Distinguish mathematically different reasons for a vanishing result, such as cancellation, a constraint, an absent contribution or a degeneracy. Keep unresolved evidence distinct from established vanishing. |
| Scoped inference | Track the assumptions, domains, dependencies and qualifications under which a claim holds. |
| Reconstruction | Investigate when original information can be recovered from reduced or projected representations and which additional witnesses are required. |
| Recursive refinement | Revisit claims, limitations, counterexamples and verification obligations as new evidence becomes available. |
| Computational verification | Use exact certificates, finite checks, independent implementations and formal proof tools where appropriate. |

A conceptual WST research cycle is:

```mermaid
flowchart TD
    A[Define problem and assumptions] --> B[Construct witness records]
    B --> C[Apply admissible transformations]
    C --> D[Prove or test claims]
    D --> E[Record evidence, scope and limitations]
    E --> F[Identify unresolved obligations]
    F --> B
```

This is a methodological overview, not a claim that recursive refinement always converges. Recoverability, soundness and convergence must be established in the relevant mathematical setting.

## Current manuscript — Revision 57

**Released 24 December 2026.** Latest manuscript documented in the public repository's revision index.

**[Read the complete manuscript (PDF)](revisions/rev57/manuscript/Witness_State_Theory_Complete.pdf)**

| Release metric | Reported result |
|---|---:|
| Combined manuscript | 793 pages |
| Chapters | 11 |
| Effective verification suites | 442/442 passing |
| Lean sources | 7/7 compiling |
| Registered claims | 206 |
| Page-map sections located | 130 |
| Page-map discrepancies | 0 |

### Evidence and claim classification

| Status | Claims | Interpretation |
|---|---:|---|
| Proved | 51 | Recorded as proved within the release's stated mathematical scope. |
| Finite-checked | 116 | Verified over the documented finite cases or computational domains. |
| Conditional | 23 | Depend on explicitly stated premises or model assumptions. |
| Imported | 14 | Rely on results from established external work. |
| Open | 2 | Remain unresolved in the release's claim census. |
| **Total** | **206** | |

These figures are from the [Rev 57 release receipts](revisions/rev57/RELEASE_RECEIPTS57.txt), not a new independent execution of the verification campaign. The effective-suite tally excludes superseded checks identified in those receipts. A compiling Lean source does not by itself establish that every manuscript claim is formalized or proved.

### Manuscript downloads and evidence

- [Complete combined manuscript](revisions/rev57/manuscript/Witness_State_Theory_Complete.pdf)
- [Browsable manuscript sources](revisions/rev57/manuscript/)
- [Full manuscript and source archive (ZIP)](revisions/rev57/Witness_State_Theory_Rev57_Manuscript.zip)
- [Chapter PDFs and verification receipts (ZIP)](revisions/rev57/wst-rev57.zip)
- [Global contents and page map](revisions/rev57/GLOBAL_CONTENTS.md)
- [Release verification summary](revisions/rev57/RELEASE_RECEIPTS57.txt)
- [SHA-256 checksums](SHA256SUMS)

### Manuscript contents

| Chapter | Subject |
|---:|---|
| 1 | Physical states and their witnesses |
| 2 | The relativistic particle |
| 3 | The free relativistic string |
| 4 | Conformal field theory on the worldsheet |
| 5 | String perturbation theory |
| 6 | The superstring |
| 7 | Introduction to string dualities |
| 8 | A dynamical radius witness and a postulated effective extension |
| 9 | Reconstruction convergence and formal foundations |
| 10 | Physical cuts, zero modes, worldsheet renormalization and evidence |
| 11 | Composed evidence, resonance decay and dynamical obstructions |

Chapter 11 also has a dedicated verification appendix. See the [global contents](revisions/rev57/GLOBAL_CONTENTS.md) for exact pagination, section titles and source concordances.

## Research laboratories

The laboratories extend the WST research methods into independent problem domains. Their results have distinct hypotheses, qualification requirements and evidence records; they must not be conflated with the manuscript's release totals.

| Laboratory | Research direction and scope |
|---|---|
| [Arithmetic synthesis (WCAS)](labs/wst-arithmetic-synthesis-lab/) | Witness-constrained program synthesis and instruction-count optimization. Candidate improvements require exact replay; heuristic search does not certify global optimality. |
| [Collatz](labs/wst-collatz-lab/) | Witnessed arithmetic transitions, typed divisibility, finite descent and recursive admissibility. Finite realizability and infinite consistency are distinguished from realization by a positive integer. The general conjecture remains open. |
| [DUO dimensional projections](labs/wst-duo-projection-lab/) | Witness-enriched projections, information loss, reconstruction, observable fibres and temporal observability. |
| [Hodge conjecture](labs/wst-hodge-lab/) | Algebraic cycles, integral lattices, exact certificates and geometric Lean formalization. Replicates a known rational Fermat sextic case and investigates conditional integral-spanning arguments. Does not resolve the general Hodge conjecture. |
| [Left to Solve](labs/wst-lefttosolve-lab/) | External mathematical problem discovery, topic matching, source-bound proof intake and reviewed checker/submission handoffs. Local matches and certificates do not constitute external acceptance. |
| [Memory stack](labs/wst-memory-stack/) | Shared research-memory infrastructure, evidence retrieval and reusable witness machinery. |
| [Prize](labs/wst-prize-lab/) | Computational search and program optimization using candidate verification and incumbent comparisons. |
| [Quantum information (WSQIT)](labs/wst-quantum-information/) | Polygonal quantum-state representations, exact finite-dimensional codecs, witness geometry, Clifford transport, stabilizer records and error correction. No claim of quantum advantage or new physical laws. |
| [Neurology](labs/wst-neurology/) | Mathematical neural codes, convex realizability, embedding dimensions and combinatorial threshold-linear networks. Not a clinical system; includes independent reconstruction of a previously reported counterexample and finite checks. |

### Selected research frontiers

- **Hodge:** follow the [current research status](labs/wst-hodge-lab/docs/RESEARCH_STATUS.md), [linear-plane vertical slice](labs/wst-hodge-lab/docs/LINEAR_PLANE_VERTICAL_SLICE.md) and [classical premise map](labs/wst-hodge-lab/docs/CLASSICAL_PREMISE_MAP.md). The public status page reports a union of 304 qualified Lean modules and 2,828 audited declarations across its pinned and supplemental inventories. These are lab-level qualification counts, not a proof of the full geometric theorem. Genuine geometric input identification and complete kernel certificate assembly remain outstanding.
- **Arithmetic and Collatz:** use exact replay to test candidate transitions, program improvements and descent conditions; keep unresolved infinite or global claims separate from verified finite results.
- **Reconstruction and quantum information:** investigate conditions for preserving and recovering information across projections and state transformations; distinguish exact algebraic operations from numerical checks and physical assertions.

For current counters, proof boundaries and toolchain requirements, consult each laboratory's own documentation and receipts. The public repository contains selected source snapshots and evidence, not the complete live research cluster.

## Repository structure

| Path | Contents |
|---|---|
| [revisions/](revisions/) | Historical manuscripts, PDFs, source bundles and selected verification artifacts. |
| [revisions/rev57/](revisions/rev57/) | Current documented manuscript release, source archive and release evidence. |
| [labs/](labs/) | Independent mathematical and computational research laboratories. |
| [campaign/](campaign/) | Selected Lean, expansion and type-linter sources associated with the research campaign. |
| [REVISIONS.md](REVISIONS.md) | Revision history and available source/manuscript collections. |
| [REVISION_INDEX.md](REVISION_INDEX.md) | Archived artifact inventory. |
| [SERVER_REVISION_MANIFEST.json](SERVER_REVISION_MANIFEST.json) | Server-import provenance, artifact details and exclusions. |
| [SHA256SUMS](SHA256SUMS) | Integrity checks for imported artifacts. |
| [CITATION.cff](CITATION.cff) | Citation metadata. |

The archive preserves available historical materials rather than inventing missing revisions or combining incompatible releases. Source-only bundles are not automatically final manuscript releases.

The laboratory and campaign exports deliberately omit bulk computation outputs, private configuration, operational state, logs, installed dependencies, full research corpora and most external vendor copies. Selected small verification artifacts are included. Some labs require separately supplied data, toolchains and dependencies; cloning the repository is not equivalent to restoring the research cluster.

## Verification and reproducibility

Clone the public repository:

```bash
git clone https://github.com/theblobinc/Witness-State-Theory.git
cd Witness-State-Theory
```

Verify the artifacts listed in the repository checksum manifest:

```bash
sha256sum -c SHA256SUMS
```

Checksum verification establishes agreement with the recorded file hashes, not mathematical correctness.

For mathematical reproduction:

1. Select the exact manuscript revision or laboratory and identify the claim.
2. Read its hypotheses, evidence classification and verification scope.
3. Install the toolchain and dependencies specified for that particular revision or laboratory; Lean and Mathlib versions may differ across projects.
4. Re-run the relevant tests, certificate interpreters or formal proofs in an isolated environment.
5. Record the source revision, toolchain, checker output, exit status and any unresolved obligations.

Useful entry points include the [Rev 57 release receipts](revisions/rev57/RELEASE_RECEIPTS57.txt), [WSQIT reproducibility instructions](labs/wst-quantum-information/README.md), [Hodge qualification documentation](labs/wst-hodge-lab/docs/LEAN_QUALIFICATION.md) and [neurology checkers](labs/wst-neurology/README.md).

## Research boundaries and contributions

WST is an active research programme. Its framework is intended to improve the visibility of evidence, assumptions and limitations, not to guarantee the truth of arbitrary axioms, decide every mathematical statement or establish empirical validity without observations.

- Finite checks are not universal proofs.
- Conditional results must retain their hypotheses.
- Imported results require appropriate attribution.
- Formal verification applies to the formalized statement and its dependencies.
- Mathematical consistency does not constitute experimental confirmation.
- Unresolved problems and failed verification attempts are meaningful research records.

Independent replication, corrections, counterexamples, formal proofs and reproducibility improvements are welcome. When reporting a result, identify the exact statement, revision or lab, supporting sources, assumptions, verification method and limits. Keep new conjectures separate from qualified claims.

## Citation

Please cite the precise revision, chapter, section, theorem or laboratory artifact used. See [CITATION.cff](CITATION.cff).

Suggested manuscript citation:

> Armstrong, Hugh. *Witness State Theory: Mathematical Foundations and String Physics*. Revision 57, 24 December 2026. https://github.com/theblobinc/Witness-State-Theory

For laboratory work, cite the relevant path and immutable Git commit where possible, together with any original sources on which the result depends.

## Copyright and licensing

Copyright © 2026 Hugh Armstrong - ThEbLoBiNc.

The repository distinguishes its original software from its original non-code research materials:

| Material | License |
|---|---|
| Software, source code, scripts and computational implementations | [Apache License, Version 2.0](LICENSE) (`Apache-2.0`) |
| Research manuscripts, written documentation, diagrams, figures, media and original non-code datasets | [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/) (`CC-BY-4.0`) |

See [COPYRIGHT.md](COPYRIGHT.md) for the full licensing policy and [NOTICE](NOTICE) for project attribution.

These terms apply to material for which the applicable rights are held, subject to any separately identified licensing. Earlier MIT-licensed distributions retain their granted permissions. Historical artifacts and individual laboratory snapshots may contain earlier or separate license declarations; consult those notices rather than assuming that all files have identical terms.

Third-party material retains its own license and attribution requirements; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). No exclusive copyright is claimed over mathematical facts, abstract ideas, discoveries or standard equations. AI-assisted material is subject to applicable authorship, originality and ownership law.

A repository-wide file-level licensing and third-party provenance audit has not been completed.
