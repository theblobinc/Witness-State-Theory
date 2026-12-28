# SPDX-License-Identifier: MIT
"""NonDestructiveObserver -- the component family's instrumentation
amplifier: measurement with high input impedance. It collects receipts and
file state READ-ONLY BY CONSTRUCTION: the class exposes no mutating
operation -- no dispatch, no resubmit, no write, no delete -- so an
observation lane built on it cannot load the source it measures. Files are
opened with O_RDONLY; globbing and hashing are the whole of its reach.

This is the collection discipline of DIFFERENTIAL_METHOD.md section 6
(receipts first, states from receipts, never from narrative) expressed as
an API guarantee instead of a convention.
"""
import glob
import hashlib
import json
import os

READ_ONLY_API = ("glob_receipts", "read_receipt", "file_state", "receipt_states")


class NonDestructiveObserver:
    def __init__(self, receipts_dir):
        self._dir = receipts_dir

    def glob_receipts(self, prefix20):
        """Receipt filenames matching *<prefix20>* under the receipts dir.
        The 20-hex glob is the standing recovery instrument: a dispatch is
        recovered from its receipt, never resubmitted blind."""
        pat = os.path.join(self._dir, "*" + prefix20 + "*")
        return sorted(os.path.basename(p) for p in glob.glob(pat))

    def read_receipt(self, name):
        """Read one receipt file (by basename) read-only; returns its size,
        sha256, and parsed JSON when it parses."""
        path = os.path.join(self._dir, name)
        fd = os.open(path, os.O_RDONLY)
        try:
            chunks = []
            while True:
                b = os.read(fd, 65536)
                if not b:
                    break
                chunks.append(b)
        finally:
            os.close(fd)
        data = b"".join(chunks)
        try:
            parsed = json.loads(data)
        except Exception:
            parsed = None
        return {
            "name": name,
            "bytes": len(data),
            "sha256": hashlib.sha256(data).hexdigest(),
            "json": parsed,
        }

    def file_state(self, path):
        """Size + sha256 of any file, read-only. Used for STATE surfaces and
        landed artifacts whose state must be observed, not assumed."""
        fd = os.open(path, os.O_RDONLY)
        try:
            h = hashlib.sha256()
            n = 0
            while True:
                b = os.read(fd, 65536)
                if not b:
                    break
                h.update(b)
                n += len(b)
        finally:
            os.close(fd)
        return {"path": path, "bytes": n, "sha256": h.hexdigest()}

    def receipt_states(self, prefix20):
        """Parsed states of every receipt matching the glob -- the
        watchdog's first move, as one call."""
        return [self.read_receipt(n) for n in self.glob_receipts(prefix20)]
