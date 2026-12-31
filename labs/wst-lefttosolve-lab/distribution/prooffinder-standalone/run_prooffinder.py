#!/usr/bin/env python3
"""Standalone prooffinder driver.

Runs the bundled prooffinder engine (prooffinder/run_prooffinder.py)
against the bundled data files by default, so a bare checkout works
with no arguments beyond an output directory:

    python3 run_prooffinder.py --out-dir out

Every engine argument (--ledger, --graph, --r3-shared, --out-dir,
--date-tag) may be overridden; any argument not supplied falls back
to the bundled data. The engine writes PROOFFINDER-QUEUE-<tag>.json
and PROOFFINDER-QUEUE-<tag>.md into the output directory.
"""

import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PKG = os.path.join(HERE, "prooffinder")
DATA = os.path.join(HERE, "data")

DEFAULTS = {
    "--ledger": os.path.join(DATA, "REMAINING-20261230.md"),
    "--graph": os.path.join(DATA, "REDUCTION-GRAPH-20261230.json"),
    "--r3-shared": os.path.join(DATA, "R3-SHARED-DEPENDENCIES-20261231.json"),
}


def main(argv=None):
    argv = list(sys.argv[1:] if argv is None else argv)
    sys.path.insert(0, PKG)
    import run_prooffinder as engine

    merged = []
    seen = set()
    i = 0
    while i < len(argv):
        merged.append(argv[i])
        if argv[i] in DEFAULTS or argv[i] in ("--out-dir", "--date-tag"):
            seen.add(argv[i])
            if i + 1 < len(argv):
                merged.append(argv[i + 1])
                i += 1
        i += 1
    for flag, path in DEFAULTS.items():
        if flag not in seen:
            merged.extend([flag, path])
    if "--out-dir" not in seen:
        merged.extend(["--out-dir", os.path.join(HERE, "out")])
    return engine.main(merged)


if __name__ == "__main__":
    sys.exit(main())
