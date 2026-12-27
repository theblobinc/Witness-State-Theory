"""Integer Smith normal form with unimodular certificates (exact).

snf(A) -> (D, U, V) with U @ A @ V == D, D diagonal with
d_1 | d_2 | ... | d_r, d_i >= 0, det U, det V in {+1, -1}.
Rank of A mod p = #{i : p does not divide d_i} (for d_i != 0);
exceptional primes of A = primes dividing some nonzero d_i at a
position where divisibility can drop the rank, i.e. primes dividing
the product of nonzero diagonal entries -- precisely, p is
exceptional iff rank(A mod p) < rank(A over Q) iff p | d_k where
k = rank(A) (equivalently p divides some d_i, since d_i | d_k).
"""
from math import gcd


def _eye(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]


def _matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def _det_int(M):
    n = len(M)
    if n == 1:
        return M[0][0]
    if n == 2:
        return M[0][0] * M[1][1] - M[0][1] * M[1][0]
    # Bareiss
    A = [row[:] for row in M]
    sign, prev = 1, 1
    for k in range(n - 1):
        if A[k][k] == 0:
            for i in range(k + 1, n):
                if A[i][k] != 0:
                    A[k], A[i] = A[i], A[k]
                    sign = -sign
                    break
            else:
                return 0
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) // prev
        prev = A[k][k]
        for i in range(k + 1, n):
            A[i][k] = 0
    return sign * A[n - 1][n - 1]


def snf(A):
    m = len(A)
    n = len(A[0]) if m else 0
    D = [row[:] for row in A]
    U = _eye(m)
    V = _eye(n)

    def swap_rows(i, j):
        D[i], D[j] = D[j], D[i]
        U[i], U[j] = U[j], U[i]

    def swap_cols(i, j):
        for r in range(m):
            D[r][i], D[r][j] = D[r][j], D[r][i]
        for r in range(n):
            V[r][i], V[r][j] = V[r][j], V[r][i]

    def row_add(i, j, q):  # row_i += q * row_j
        for c in range(n):
            D[i][c] += q * D[j][c]
        for c in range(m):
            U[i][c] += q * U[j][c]

    def col_add(i, j, q):  # col_i += q * col_j
        for r in range(m):
            D[r][i] += q * D[r][j]
        for r in range(n):
            V[r][i] += q * V[r][j]

    def row_neg(i):
        for c in range(n):
            D[i][c] = -D[i][c]
        for c in range(m):
            U[i][c] = -U[i][c]

    t = 0
    while t < min(m, n):
        # find a nonzero entry in the submatrix D[t:][t:]
        pos = None
        for i in range(t, m):
            for j in range(t, n):
                if D[i][j] != 0:
                    pos = (i, j)
                    break
            if pos:
                break
        if pos is None:
            break
        while True:
            i0, j0 = pos
            if i0 != t:
                swap_rows(i0, t)
            if j0 != t:
                swap_cols(j0, t)
            # clear column t below the pivot and row t right of it
            for i in range(t + 1, m):
                if D[i][t] != 0:
                    q = D[i][t] // D[t][t]
                    row_add(i, t, -q)
            for j in range(t + 1, n):
                if D[t][j] != 0:
                    q = D[t][j] // D[t][t]
                    col_add(j, t, -q)
            # any remainders left? then loop again with the smallest
            rem = None
            for i in range(t + 1, m):
                if D[i][t] != 0:
                    rem = (i, t)
                    break
            if rem is None:
                for j in range(t + 1, n):
                    if D[t][j] != 0:
                        rem = (t, j)
                        break
            if rem is not None:
                pos = rem
                continue
            # divisibility: pivot must divide every submatrix entry
            bad = None
            for i in range(t + 1, m):
                for j in range(t + 1, n):
                    if D[i][j] % D[t][t] != 0:
                        bad = (i, j)
                        break
                if bad:
                    break
            if bad is None:
                break
            # add the offending row to the pivot row and repeat
            row_add(t, bad[0], 1)
            pos = (t, t)
        if D[t][t] < 0:
            row_neg(t)
        t += 1
    return D, U, V


def snf_diagonal(A):
    D, _, _ = snf(A)
    return [D[i][i] for i in range(min(len(D), len(D[0]) if D else 0))]


def rank_mod_p_from_snf(diag, p):
    return sum(1 for d in diag if d != 0 and d % p != 0)


def exceptional_primes(A, primes):
    diag = snf_diagonal(A)
    rank_q = sum(1 for d in diag if d != 0)
    return [p for p in primes if rank_mod_p_from_snf(diag, p) < rank_q]
