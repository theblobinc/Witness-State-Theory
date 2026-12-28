# SPDX-License-Identifier: MIT
"""Differential core: witnessed pairs and typed differences.

Implements the pair discipline of campaign/DIFFERENTIAL_METHOD.md section 1
and the signature-mismatch differencing of section 3 (Application A). A
difference in this library is a typed record -- a mismatch set whose entries
carry field, type, both sides, and the cheapest probe the mismatch names --
never a bare scalar. The common mode (what the pair shares) is returned
alongside the delta and is never re-worked by callers.
"""
import hashlib
from dataclasses import dataclass

ABSENT = "absent"  # type tag carried by a field missing on one side


def _freeze(v):
    """Hashable, order-stable form of a record value, for exact comparison."""
    if isinstance(v, dict):
        return tuple(sorted((k, _freeze(x)) for k, x in v.items()))
    if isinstance(v, (list, tuple)):
        return tuple(_freeze(x) for x in v)
    return v


@dataclass(frozen=True)
class TypedValue:
    """One field of a record, with its type tag. Two fields agree only when
    BOTH the type tag and the value agree -- the typed discipline that keeps
    same-named quantities with different referents (the two 'slack's of
    Dec 27, 2026) from ever pairing."""

    type: str
    value: object

    def key(self):
        return (self.type, _freeze(self.value))


def tv(type_, value):
    return TypedValue(type_, value)


@dataclass(frozen=True)
class Mismatch:
    field: str
    kind: str  # "type-mismatch" | "value-mismatch" | "left-only" | "right-only"
    left: TypedValue
    right: TypedValue
    probe: str  # the cheapest probe this mismatch names (Application A)


@dataclass(frozen=True)
class TypedDelta:
    """The difference signal Delta between two records: the agreed common
    mode plus the typed mismatch set. Empty iff the pair agrees."""

    common_mode: tuple  # tuple[(field, TypedValue)], field-sorted
    mismatches: tuple  # tuple[Mismatch]; probe-table fields first, then field-sorted
    provenance: tuple = ()

    @property
    def is_empty(self):
        return len(self.mismatches) == 0

    def probes(self):
        """The amplification hook: each mismatch names its cheapest probe,
        verbatim, in field order."""
        return [m.probe for m in self.mismatches]

    def common_fields(self):
        return [f for f, _ in self.common_mode]

    def summary(self):
        kinds = {}
        for m in self.mismatches:
            kinds[m.kind] = kinds.get(m.kind, 0) + 1
        return {
            "common": len(self.common_mode),
            "mismatches": len(self.mismatches),
            "kinds": kinds,
        }


def difference(left, right, probe_table=None, provenance=()):
    """Typed difference of two records {field: TypedValue}.

    Returns (common_mode, delta) as one TypedDelta. probe_table maps a field
    name to the cheapest probe a mismatch on that field names; the default
    probe is 'probe:<field>'. Fields named in probe_table are the caller-
    declared significant differences: their mismatches lead the mismatch
    order, so probes()[0] is the declared head probe.
    """
    probe_table = probe_table or {}
    common = []
    mism = []
    fields = sorted(set(left) | set(right), key=lambda f: (f not in probe_table, f))
    for f in fields:
        lv = left.get(f)
        rv = right.get(f)
        probe = probe_table.get(f, "probe:" + f)
        if lv is None:
            mism.append(Mismatch(f, "right-only", TypedValue(ABSENT, None), rv, probe))
        elif rv is None:
            mism.append(Mismatch(f, "left-only", lv, TypedValue(ABSENT, None), probe))
        elif lv.key() == rv.key():
            common.append((f, lv))
        elif lv.type != rv.type:
            mism.append(Mismatch(f, "type-mismatch", lv, rv, probe))
        else:
            mism.append(Mismatch(f, "value-mismatch", lv, rv, probe))
    return TypedDelta(tuple(common), tuple(mism), tuple(provenance))


def typed_match(delta, required_fields):
    """True iff every required field is in the common mode -- same field,
    same type, same value on both sides. This is the match predicate the
    signature atlas uses; a field that merely shares a NAME across the pair
    does not satisfy it."""
    common = dict(delta.common_mode)
    return all(f in common for f in required_fields)


@dataclass(frozen=True)
class WitnessedPair:
    """The fully-differential element: a value channel and a witness channel,
    always carried together (the FDA counterpart; DIFFERENTIAL_METHOD.md
    section 1). Operations return new pairs with the witness channel
    extended -- the pair is never collapsed to its value alone."""

    value: object
    witness: tuple = ()

    def with_witness(self, entry):
        return WitnessedPair(self.value, self.witness + (entry,))

    def map_value(self, fn, entry):
        return WitnessedPair(fn(self.value), self.witness + (entry,))


def pair_difference(p, q, probe_table=None):
    """Difference two witnessed pairs over their value records; the delta
    carries the union of both witness channels as its provenance."""
    prov = tuple(dict.fromkeys(tuple(p.witness) + tuple(q.witness)))
    return difference(p.value, q.value, probe_table=probe_table, provenance=prov)


def sha256_hex(data):
    return hashlib.sha256(data).hexdigest()
