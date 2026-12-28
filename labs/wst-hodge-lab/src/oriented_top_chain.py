"""Exact facet and orientation checker for a supplied finite pure simplicial complex.

A pass certifies a connected oriented closed *top-chain pseudomanifold* and
its primitive top-cycle generator. It does not certify manifold links,
a geometric realization, or the complex orientation of a supplied variety.
"""
from collections import defaultdict, deque
from dataclasses import dataclass
from typing import Iterable


@dataclass(frozen=True)
class TopChainCertificate:
    dimension: int
    simplices: tuple[tuple[int, ...], ...]
    coefficients: tuple[int, ...]
    facet_count: int


def certify_top_chain(top_simplices: Iterable[Iterable[int]], root_sign: int = 1) -> TopChainCertificate:
    """Use increasing-vertex orientations; fix the first simplex's sign.

    Raise ValueError if the input is empty, nonpure, has repeated simplices,
    fails the two-incidence condition, has disconnected dual graph, or has
    an inconsistent orientation. The dimension-zero case is a single point.
    """
    if root_sign not in (-1, 1):
        raise ValueError("root_sign must be +1 or -1")
    raw = [tuple(s) for s in top_simplices]
    if not raw or not raw[0]:
        raise ValueError("expected nonempty top simplices")
    width = len(raw[0])
    if any(len(s) != width or len(set(s)) != width for s in raw):
        raise ValueError("not a pure list of distinct-vertex simplices")
    simplices = tuple(sorted(tuple(sorted(s)) for s in raw))
    if len(set(simplices)) != len(simplices):
        raise ValueError("duplicate top simplex")
    if width == 1:
        if len(simplices) != 1:
            raise ValueError("disconnected zero-dimensional complex")
        return TopChainCertificate(0, simplices, (root_sign,), 0)

    facets = defaultdict(list)
    for i, s in enumerate(simplices):
        for k in range(width):
            facets[s[:k] + s[k + 1:]].append((i, (-1) ** k))
    graph = [[] for _ in simplices]
    for facet, entries in facets.items():
        if len(entries) != 2:
            raise ValueError(f"facet {facet} has {len(entries)} incidences, expected 2")
        (i, a), (j, b) = entries
        if i == j:
            raise ValueError("facet has repeated incident simplex")
        relative_sign = -a * b
        graph[i].append((j, relative_sign))
        graph[j].append((i, relative_sign))

    coeff = [0] * len(simplices)
    coeff[0] = root_sign
    pending = deque([0])
    while pending:
        i = pending.popleft()
        for j, sign in graph[i]:
            required = coeff[i] * sign
            if not coeff[j]:
                coeff[j] = required
                pending.append(j)
            elif coeff[j] != required:
                raise ValueError("orientation contradiction in the dual graph")
    if any(c == 0 for c in coeff):
        raise ValueError("disconnected dual graph")

    # Independent final re-accumulation of the signed boundary.
    boundary = defaultdict(int)
    for s, c in zip(simplices, coeff):
        for k in range(width):
            boundary[s[:k] + s[k + 1:]] += c * (-1) ** k
    if any(boundary.values()):
        raise AssertionError("computed orientation did not cancel its boundary")
    return TopChainCertificate(width - 1, simplices, tuple(coeff), len(facets))
