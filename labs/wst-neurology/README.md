# WST Neurology Lab

Mathematical research on neural codes, combinatorial threshold-linear networks (CTLNs), convex realizability and embedding dimensions. This is a research workspace, not a clinical neuroscience system.

Each problem is isolated in `problems/<ID>-<slug>/`, with its own statement, proof drafts, exact checkers and witnesses when available. See [registry](REGISTRY.md), [state](STATE.md) and [qualification conventions](docs/QUALIFICATION.md). Prior reports are attributed; no novelty, external submission, or formal acceptance is implied.

Initial result: N01/N02, the six-neuron code C24 plus 35, independently reconstructed classical non-open-convexity argument and finite no-obstruction/no-wheel checks. Henry Chan Jung reported this example earlier (2 Dec 2026); this lab claims independent verification only.

## Reproduce

From this lab directory, with Python 3 and no third-party dependencies:

    python3 -B problems/N01-neural-code-four-maximal-codewords-convex/check.py
    python3 -B -m unittest discover -s tests -v

All other problem directories are research scaffolds, not results. Shared finite-code utilities are in `src/`. Generated heavy work belongs in isolated scratch directories; coordinate claims and record terminal receipts before claiming qualification.
