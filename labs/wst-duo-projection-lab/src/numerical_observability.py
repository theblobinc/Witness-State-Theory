"""Numerical observability (adopted directive B.7 successor).
Declared precision rule: exact Gramian G = O^T O over Fractions; singular
values are sqrt(eigenvalues of G) computed in float via cyclic Jacobi
rotations (tolerance 1e-10 on off-diagonals, declared); effective dimension
at tolerance tol counts singular values > tol. Floats appear ONLY in the
spectrum step, under this declared tolerance; all rank / plateau claims
are exact-Fraction. Effective dimension is a tolerance-relative quantity,
never conflated with exact rank.
"""
import math
from fractions import Fraction


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def matpow(A, e):
    n = len(A)
    R = [[Fraction(int(i == j)) for j in range(n)] for i in range(n)]
    for _ in range(e):
        R = matmul(R, A)
    return R


def observability_stack(A, P, k):
    Af = [[Fraction(x) for x in r] for r in A]
    O = []
    for e in range(k):
        O.extend(matmul([[Fraction(x) for x in r] for r in P], matpow(Af, e)))
    return O


def gramian(O):
    n = len(O[0])
    return [[sum(O[r][i] * O[r][j] for r in range(len(O))) for j in range(n)] for i in range(n)]


def jacobi_eigenvalues(M, tol=1e-10):
    n = len(M)
    A = [[float(M[i][j]) for j in range(n)] for i in range(n)]
    for _ in range(200):
        off, p, q = 0.0, 0, 0
        for i in range(n):
            for j in range(i + 1, n):
                if abs(A[i][j]) > off:
                    off, p, q = abs(A[i][j]), i, j
        if off < tol or n < 2:
            break
        app, aqq, apq = A[p][p], A[q][q], A[p][q]
        theta = 0.5 * math.atan2(2 * apq, aqq - app) if aqq != app else math.pi / 4
        c, s = math.cos(theta), math.sin(theta)
        for k in range(n):
            akp, akq = A[k][p], A[k][q]
            A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
        for k in range(n):
            apk, aqk = A[p][k], A[q][k]
            A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
    return sorted((max(A[i][i], 0.0) for i in range(n)), reverse=True)


def singular_values(O):
    return [math.sqrt(x) for x in jacobi_eigenvalues(gramian(O))]


def effective_dimension(svs, tol):
    """Count of singular values strictly above the declared tolerance."""
    return sum(1 for s in svs if s > tol)


def exact_rank(M):
    rows = [[Fraction(x) for x in r] for r in M]
    if not rows:
        return 0
    nc = len(rows[0])
    r = 0
    for c in range(nc):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        pv = rows[r][c]
        rows[r] = [x / pv for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c]
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[r])]
        r += 1
        if r >= len(rows):
            break
    return r
