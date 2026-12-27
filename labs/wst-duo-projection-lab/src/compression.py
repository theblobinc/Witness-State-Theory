"""Stage 010: reversible / lossy compression as witnessed projection.

Reversible scheme: encode(x) = (P x, S x) with S the B.4 supplementary
measurements; decode solves the stacked system exactly. Rate accounting
is honest: for arbitrary states in Q^n the stored scalar count is
rank(P) + (n - rank(P)) = n -- no lossless linear compression below n
scalars exists for arbitrary states (the B.4 lower bound). Compression
gains appear only relative to a restricted domain: states on a k-dim
coordinate subspace store exactly k scalars and reconstruct exactly.
Lossy scheme: store P x only; reconstruction is the pseudoinverse-style
representative (free coordinates 0 in the RREF basis); the exact
residual is the squared distance to that representative, recorded, never
hidden. All arithmetic exact (Fraction).
"""
from fractions import Fraction as F

def coord_project(x, keep):
    return tuple(x[i] for i in keep)

def coord_supp(x, keep):
    return tuple(x[i] for i in range(len(x)) if i not in keep)

def encode_reversible(x, keep):
    return (coord_project(x, keep), coord_supp(x, keep))

def decode_reversible(pw, n, keep):
    p, s = pw
    out = [None] * n
    for idx, v in zip(keep, p):
        out[idx] = v
    rest = [i for i in range(n) if i not in keep]
    for idx, v in zip(rest, s):
        out[idx] = v
    return tuple(out)

def stored_scalars_reversible(n, rank):
    return rank + (n - rank)

def decode_lossy(p, n, keep):
    out = [F(0)] * n
    for idx, v in zip(keep, p):
        out[idx] = v
    return tuple(out)

def residual_sq(x, rec):
    return sum((a - b) ** 2 for a, b in zip(x, rec))

def subspace_encode(x, basis_idx):
    return tuple(x[i] for i in basis_idx)

def subspace_decode(code, n, basis_idx):
    out = [F(0)] * n
    for idx, v in zip(basis_idx, code):
        out[idx] = v
    return tuple(out)
