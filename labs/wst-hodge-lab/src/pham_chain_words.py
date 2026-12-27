"""Exact coefficient check for the elementary Pham alternating chain.

The symbolic face restriction forgets the phase on the missing barycentric
coordinate.  This tests the classical pointwise face identity, not the
integral singular homology presentation, residue or cycle-class map.
"""
from collections import Counter
from itertools import product


def alternating_chain(dimension=4, degree=6):
    """Coefficients of product_i (1-T_i) in Z[(Z/d)^ (dimension+1)]."""
    if dimension < 0 or degree < 2:
        raise ValueError("dimension >= 0 and degree >= 2 required")
    return {bits: (-1) ** sum(bits)
            for bits in product((0, 1), repeat=dimension+1)}


def face_boundary(chain, i):
    """Apply face restriction i: phase i acts trivially, with boundary sign."""
    out = Counter()
    for word, c in chain.items():
        out[word[:i] + word[i+1:]] += (-1)**i*c
    return {k: v for k, v in out.items() if v}


def norm_relation(chain, coordinate, degree=6):
    """Multiply by 1+T_i+...+T_i^(d-1), reducing exponents mod d."""
    out = Counter()
    for word, c in chain.items():
        for k in range(degree):
            v = list(word)
            v[coordinate] = (v[coordinate]+k) % degree
            out[tuple(v)] += c
    return {k: v for k, v in out.items() if v}


def verify(dimension=4, degree=6):
    chain = alternating_chain(dimension, degree)
    faces = [not face_boundary(chain, i) for i in range(dimension+1)]
    norms = [not norm_relation(chain, i, degree) for i in range(dimension+1)]
    if not all(faces+norms):
        raise AssertionError("face or norm identity failed")
    return {"dimension": dimension, "degree": degree, "chain_terms": len(chain),
            "face_zero": faces, "norm_zero": norms,
            "scope": "formal signed words; geometric comparison remains separate"}


if __name__ == "__main__":
    import json
    print(json.dumps(verify(), indent=2))
