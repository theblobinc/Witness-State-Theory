import itertools, math

def det_int(M):
    n = len(M)
    if n == 0: return 1
    if n == 1: return M[0][0]
    if n == 2: return M[0][0]*M[1][1] - M[0][1]*M[1][0]
    tot = 0
    for j in range(n):
        sub = [[M[i][c] for c in range(n) if c != j] for i in range(1, n)]
        tot += ((-1) ** j) * M[0][j] * det_int(sub)
    return tot

def minors_gcd(M, k):
    g = 0
    for rs in itertools.combinations(range(len(M)), k):
        for cs in itertools.combinations(range(len(M[0])), k):
            g = math.gcd(g, det_int([[M[i][j] for j in cs] for i in rs]))
    return g

def smith_certificate(M):
    ds = [1] + [minors_gcd(M, k) for k in range(1, min(len(M), len(M[0])) + 1)]
    rank = max((k for k in range(1, len(ds)) if ds[k] != 0), default=0)
    s = [ds[k] // ds[k-1] for k in range(1, rank + 1)]
    exc = set()
    for v in s:
        x, p = abs(v), 2
        while p * p <= x:
            if x % p == 0:
                exc.add(p)
                while x % p == 0: x //= p
            p += 1
        if x > 1: exc.add(x)
    return {"d": ds, "rank_Q": rank, "s": s, "exceptional": sorted(exc)}

def rank_mod(rows, p):
    rows = [[x % p for x in r] for r in rows]
    if not rows: return 0
    nc = len(rows[0]); rk = 0
    for c in range(nc):
        piv = next((i for i in range(rk, len(rows)) if rows[i][c] % p), None)
        if piv is None: continue
        rows[rk], rows[piv] = rows[piv], rows[rk]
        inv = pow(rows[rk][c], -1, p)
        rows[rk] = [(x * inv) % p for x in rows[rk]]
        for i in range(len(rows)):
            if i != rk and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(a - f*b) % p for a, b in zip(rows[i], rows[rk])]
        rk += 1
        if rk == len(rows): break
    return rk

def rank_mod_p_predicted(cert, p):
    return max((k for k in range(0, cert["rank_Q"] + 1) if cert["d"][k] % p != 0),
               default=0)

def smith_reduce_factors(M):
    A = [row[:] for row in M]
    m = len(A); n = len(A[0]); diag = []
    r0 = 0
    while r0 < m and r0 < n:
        while True:
            pos = None
            for i in range(r0, m):
                for j in range(r0, n):
                    if A[i][j] != 0 and (pos is None or abs(A[i][j]) < abs(A[pos[0]][pos[1]])):
                        pos = (i, j)
            if pos is None: break
            i, j = pos
            A[r0], A[i] = A[i], A[r0]
            for row in A: row[r0], row[j] = row[j], row[r0]
            done = True
            for i in range(m):
                if i != r0 and A[i][r0] != 0:
                    q = A[i][r0] // A[r0][r0]
                    A[i] = [a - q*b for a, b in zip(A[i], A[r0])]
                    if A[i][r0] != 0: done = False
            for j in range(n):
                if j != r0 and A[r0][j] != 0:
                    q = A[r0][j] // A[r0][r0]
                    for row in A: row[j] -= q * row[r0]
                    if A[r0][j] != 0: done = False
            if done:
                bad = None
                for i in range(r0+1, m):
                    for jj in range(r0+1, n):
                        if A[i][jj] % A[r0][r0] != 0: bad = i
                if bad is None: break
                A[r0] = [a + b for a, b in zip(A[r0], A[bad])]
        if all(A[i][j] == 0 for i in range(r0, m) for j in range(r0, n)): break
        diag.append(abs(A[r0][r0])); r0 += 1
    return diag

AD_H1 = [[2, 0, 0, 0, 0, 0, 0, 0],
 [0, -2, 0, 0, 0, 0, 0, 0],
 [0, 0, -1, 0, 0, 0, 0, 0],
 [0, 0, 0, 1, 0, 0, 0, 0],
 [0, 0, 0, 0, 1, 0, 0, 0],
 [0, 0, 0, 0, 0, -1, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0]]
AD_H2 = [[-1, 0, 0, 0, 0, 0, 0, 0],
 [0, 1, 0, 0, 0, 0, 0, 0],
 [0, 0, 2, 0, 0, 0, 0, 0],
 [0, 0, 0, -2, 0, 0, 0, 0],
 [0, 0, 0, 0, 1, 0, 0, 0],
 [0, 0, 0, 0, 0, -1, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0]]
AD_E12 = [[0, 0, 0, 0, 0, 0, -2, 1],
 [0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, -1, 0, 0],
 [0, 0, 1, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0],
 [0, 1, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0]]
KILLING = [[0, 6, 0, 0, 0, 0, 0, 0],
 [6, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 6, 0, 0, 0, 0],
 [0, 0, 6, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 6, 0, 0],
 [0, 0, 0, 0, 6, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 12, -6],
 [0, 0, 0, 0, 0, 0, -6, 12]]
BRACKET = [[0, 0, 0, 0, 0, -2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 2, 0, 0, 0, 0, 0, 0],
 [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0],
 [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0],
 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0]]
SQUARE = {"ad_H1_sl3": AD_H1, "ad_H2_sl3": AD_H2, "ad_E12_sl3": AD_E12,
          "killing_sl3": KILLING}
PRIMES31 = [2,3,5,7,11,13,17,19,23,29,31]
