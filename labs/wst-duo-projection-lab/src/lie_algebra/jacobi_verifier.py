"""Jacobi verifier with witnessed residuals. General target (directive):
the projected Jacobi residual vanishes iff the source residual lies in
the projection kernel. For reduction mod p the kernel condition is
componentwise divisibility by p; `residual_in_kernel_modp` checks exactly
that, and tests verify the iff on the standard and modified sl2 triples
plus negative controls."""
import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import reduce_mod

def jacobi_witnessed(alg, x, y, z):
    terms = alg.jacobi_terms(x, y, z)
    res = terms[0]
    for t in terms[1:]:
        res = alg.add(res, t)
    cls = []
    if res == alg.zero():
        cls.append("JacobiCancellation")
    return {"terms": terms, "residual": res, "is_zero": res == alg.zero(),
            "classifications": cls}

def residual_in_kernel_modp(residual, p):
    return all(c % p == 0 for c in residual)

def projected_residual_vanishes(alg_z, p, x, y, z):
    ap = reduce_mod(alg_z, p)
    xp = tuple(v % p for v in x); yp = tuple(v % p for v in y); zp = tuple(v % p for v in z)
    return jacobi_witnessed(ap, xp, yp, zp)["is_zero"]
