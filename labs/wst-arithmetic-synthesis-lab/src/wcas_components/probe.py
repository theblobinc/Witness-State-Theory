# SPDX-License-Identifier: MIT
"""CalibratedProbe -- the component family's current-sense amplifier:
measure a small differential signal riding on a large common mode, across
a calibrated reference (the shunt). Here the reference is a PLANTED known
target -- a positive control -- and the measurement is whether the small
differential (the target, retrieved at its expected place) is measurable
against the store's common mode (its full hit list).

Model instance (DIFFERENTIAL_METHOD.md section 5): the corpus readback's
positive control -- a known target chunk queried against
query_index.py --corpus wcas-crosslab, whose retrieval must be measurable
while thousands of unrelated chunks form the common mode. The report also
carries the top-k near-duplicate fraction, the retrieval CMRR analogue of
section 5, computed exactly as a Fraction.
"""
from dataclasses import dataclass
from fractions import Fraction


@dataclass(frozen=True)
class ProbeReport:
    probe: str
    measurable: bool
    rank: object  # int (0-based) or None when the target was not retrieved
    score: object  # the target hit's score as reported by the store, or None
    hits: int  # size of the common mode the differential rode on
    near_duplicate_fraction_topk: Fraction
    detail: dict

    def to_dict(self):
        return {
            "probe": self.probe,
            "measurable": self.measurable,
            "rank": self.rank,
            "score": self.score,
            "hits": self.hits,
            "near_duplicate_fraction_topk": str(self.near_duplicate_fraction_topk),
            "detail": self.detail,
        }


class CalibratedProbe:
    """query_fn(query) -> list of hit dicts, each with at least 'id' and
    'score', optionally 'text'. The probe plants nothing; the target must
    already be in the store (it is a control, planted by the store's owner
    through the normal ingest lane)."""

    def __init__(self, name, query_fn, target_id, sentinel=None, topk=5):
        self.name = name
        self.query_fn = query_fn
        self.target_id = target_id
        self.sentinel = sentinel
        self.topk = topk

    def measure(self, query):
        hits = list(self.query_fn(query))
        rank = None
        score = None
        for i, h in enumerate(hits):
            if h.get("id") == self.target_id:
                rank = i
                score = h.get("score")
                break
        sentinel_ok = True
        sentinel_detail = "no sentinel configured"
        if self.sentinel is not None:
            if rank is None:
                sentinel_ok = False
                sentinel_detail = "sentinel unchecked: target not retrieved"
            else:
                sentinel_ok = self.sentinel in (hits[rank].get("text") or "")
                sentinel_detail = "sentinel present" if sentinel_ok else "sentinel ABSENT in target text"
        measurable = rank is not None and sentinel_ok
        texts = [(h.get("text") or "") for h in hits[: self.topk]]
        seen = set()
        dup = 0
        for t in texts:
            if t in seen:
                dup += 1
            seen.add(t)
        frac = Fraction(dup, len(texts)) if texts else Fraction(0, 1)
        return ProbeReport(
            probe=self.name,
            measurable=measurable,
            rank=rank,
            score=score,
            hits=len(hits),
            near_duplicate_fraction_topk=frac,
            detail={"sentinel": sentinel_detail, "query": query},
        )
