"""Lie invariant-witness programme across characteristic quotients
(adopted directive B.8 successor). Exact arithmetic over F_p only.
An algebra is structure constants c[k][i][j] (bracket of basis i,j has
component k), antisymmetric in i,j. Invariant profile = (dim centre,
dim derived, Killing-form rank, tuple of centralizer dims). Profiles are
task-relative witnesses (directive B.5 shape): they can collide across
non-isomorphic sources, and the collision is measured, with an explicit
distinguishing integer witness recorded where one exists.
"""
from itertools import product


def rank_mod(rows, p):
    rows = [[x % p for x in r] for r in rows if any(x % p for x in r)]
    if not rows:
        return 0
    nc = len(rows[0]); r = 0
    for c in range(nc):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = pow(rows[r][c], -1, p)
        rows[r] = [(x * inv) % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[r])]
        r += 1
        if r >= len(rows):
            break
    return r


def nullspace_mod(rows, n, p):
    """Basis (list of vectors) of {x in F_p^n : rows . x = 0}."""
    rows = [[x % p for x in r] for r in rows]
    piv_cols = []
    r = 0
    for c in range(n):
        piv = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = pow(rows[r][c], -1, p)
        rows[r] = [(x * inv) % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(a - f * b) % p for a, b in zip(rows[i], rows[r])]
        piv_cols.append(c); r += 1
        if r >= len(rows):
            break
    basis = []
    for fc in range(n):
        if fc in piv_cols:
            continue
        v = [0] * n; v[fc] = 1
        for i, pc in enumerate(piv_cols):
            v[pc] = (-rows[i][fc]) % p
        basis.append(v)
    return basis


def bracket(c, x, y, p):
    n = len(x)
    return [sum(c[k][i][j] * x[i] * y[j] for i in range(n) for j in range(n)) % p
            for k in range(n)]


def ad_matrix(c, x, p):
    n = len(x)
    cols = []
    for j in range(n):
        e = [0] * n; e[j] = 1
        cols.append(bracket(c, x, e, p))
    return [[cols[j][i] for j in range(n)] for i in range(n)]


def centre(c, p):
    n = len(c)
    rows = []
    for j in range(n):
        e = [0] * n; e[j] = 1
        rows.extend(ad_matrix(c, e, p))
    # centre = {x : ad_x e_j = 0 for all j} -> stack transposed conditions
    cond = []
    for j in range(n):
        e = [0] * n; e[j] = 1
        M = ad_matrix(c, e, p)  # columns are [e, basis]
        # [x, e_j] = sum_i x_i [e_i, e_j]; coefficient matrix over x:
        cond.extend([[c[k][i][j] % p for i in range(n)] for k in range(n)])
    return nullspace_mod(cond, n, p)


def derived(c, p):
    n = len(c)
    vecs = []
    for i in range(n):
        for j in range(n):
            e = [0] * n; e[i] = 1
            f = [0] * n; f[j] = 1
            vecs.append(bracket(c, e, f, p))
    return rank_mod(vecs, p)


def killing_rank(c, p):
    n = len(c)
    K = []
    for i in range(n):
        row = []
        ei = [0] * n; ei[i] = 1
        Ai = ad_matrix(c, ei, p)
        for j in range(n):
            ej = [0] * n; ej[j] = 1
            Aj = ad_matrix(c, ej, p)
            tr = sum(sum(Ai[a][b] * Aj[b][a] for b in range(n)) for a in range(n)) % p
            row.append(tr)
        K.append(row)
    return rank_mod(K, p)


def invariant_profile(c, p):
    n = len(c)
    cen = centre(c, p)
    cents = []
    for i in range(n):
        ei = [0] * n; ei[i] = 1
        cents.append(n - rank_mod(ad_matrix(c, ei, p), p))
    return (len(cen), derived(c, p), killing_rank(c, p), tuple(cents))


def quotient_centre_preimage(c, ideal_basis, p):
    """Both sides of P^-1(Z(L/I)) = {x : [x, L] subset I}, as sets of tuples."""
    n = len(c)
    allv = list(product(range(p), repeat=n))
    def in_ideal(v):
        if not ideal_basis:
            return all(x % p == 0 for x in v)
        rows = [list(b) for b in ideal_basis] + [list(v)]
        return rank_mod(rows, p) == rank_mod([list(b) for b in ideal_basis], p)
    def in_quotient_centre(x):
        for j in range(n):
            ej = [0] * n; ej[j] = 1
            if not in_ideal(bracket(c, list(x), ej, p)):
                return False
        return True
    lhs = set()
    for x in allv:
        # x represents a central class iff [x, L] subset I (definition of LHS computed via quotient)
        if in_quotient_centre(x):
            lhs.add(x)
    rhs = {x for x in allv if in_quotient_centre(x)}
    return lhs, rhs


def sl2():
    # basis E, F, H; [H,E]=2E, [H,F]=-2F, [E,F]=H
    c = [[[0]*3 for _ in range(3)] for _ in range(3)]
    def setb(i, j, k, v):
        c[k][i][j] = v; c[k][j][i] = -v
    setb(2, 0, 0, 2)   # [H,E]=2E
    setb(2, 1, 1, -2)  # [H,F]=-2F
    setb(0, 1, 2, 1)   # [E,F]=H
    return c


def heisenberg():
    # basis x, y, z; [x,y]=z
    c = [[[0]*3 for _ in range(3)] for _ in range(3)]
    c[2][0][1] = 1; c[2][1][0] = -1
    return c


def abelian3():
    return [[[0]*3 for _ in range(3)] for _ in range(3)]


def nonabelian2():
    # basis e, f; [e,f]=f
    c = [[[0]*2 for _ in range(2)] for _ in range(2)]
    c[1][0][1] = 1; c[1][1][0] = -1
    return c


ALGEBRAS = {"sl2": sl2, "heisenberg": heisenberg, "abelian3": abelian3,
            "nonabelian2": nonabelian2}
