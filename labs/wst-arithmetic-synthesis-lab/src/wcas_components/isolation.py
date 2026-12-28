# SPDX-License-Identifier: MIT
"""IsolationChannel -- the component family's isolation amplifier: a
signal crosses to another lab, but only across the barrier, and only as
the two sanctioned forms: (i) a staged corpus note inside WCAS's OWN
staging areas, and (ii) a coordination-handoff payload. The channel is
structurally incapable of writing to a sibling lab's tree: every target
path is validated against the staging allowlist before any write, and the
single write primitive accepts only validated paths.

Allowlist (the WCAS staging discipline, as code):
  - <wcas_root>/recursive-state/crosslab-evidence/<file>   (crosslab notes)
  - <wcas_root>/recursive-state/motif-*.md                 (motif notes)
Everything else -- sibling lab trees, the lab root, arbitrary paths --
raises IsolationError. This module never edits a sibling lab's STATE; the
handoff payload is how the owning lab picks the result up.
"""
import hashlib
import os


class IsolationError(Exception):
    pass


class IsolationChannel:
    def __init__(self, wcas_root):
        self._root = os.path.realpath(wcas_root)
        self._evidence = os.path.join(self._root, "recursive-state", "crosslab-evidence")
        self._state_dir = os.path.join(self._root, "recursive-state")

    def validate_target(self, path):
        """Return the realpath if it is inside the staging allowlist, else
        raise IsolationError. Validation is on the resolved path, so
        symlink and '..' escapes are caught by construction."""
        rp = os.path.realpath(path)
        if rp.startswith(self._evidence + os.sep):
            return rp
        if (
            os.path.dirname(rp) == self._state_dir
            and os.path.basename(rp).startswith("motif-")
            and rp.endswith(".md")
        ):
            return rp
        raise IsolationError("target outside the WCAS staging allowlist: " + rp)

    def render_note(self, record):
        """The staged corpus note for a verified result record, with its
        provenance header. Record keys: lab, date, topic, target_lab,
        statement, receipts (list of receipt ids / job ids)."""
        receipts = ", ".join(record.get("receipts", [])) or "none"
        return (
            "# " + record["topic"] + "\n\n"
            "Provenance: lab=" + record["lab"]
            + "; date=" + record["date"]
            + "; target=" + record["target_lab"]
            + "; receipts=" + receipts + "\n\n"
            "## Statement\n\n" + record["statement"] + "\n"
        )

    def handoff_payload(self, record):
        """The coordination-handoff payload for the same record. Carries the
        statement and its receipts -- a cross-lab edge is satisfied only by
        a receipt or a handoff carrying one, never by narrative."""
        return {
            "topic": record["topic"],
            "target_lab": record["target_lab"],
            "statement": record["statement"],
            "receipts": list(record.get("receipts", [])),
            "source_lab": record["lab"],
            "date": record["date"],
        }

    def stage(self, filename, record):
        """Stage the note for `record` into crosslab-evidence under
        `filename` (a bare filename; any directory component is rejected by
        validation). Returns (path, sha256, content)."""
        if os.path.basename(filename) != filename:
            raise IsolationError("staging filename must be a bare filename: " + filename)
        target = self.validate_target(os.path.join(self._evidence, filename))
        content = self.render_note(record)
        data = content.encode("utf-8")
        os.makedirs(os.path.dirname(target), exist_ok=True)
        with open(target, "wb") as f:
            f.write(data)
        return target, hashlib.sha256(data).hexdigest(), content
