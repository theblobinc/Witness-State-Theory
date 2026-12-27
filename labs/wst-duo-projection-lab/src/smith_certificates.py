import itertools, json, math, random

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
    """Exact Smith certificate: determinantal divisors d_k, invariant
    factors s_k = d_k/d_{k-1}, rational rank, exceptional primes.
    rank over F_p = max{k : p does not divide d_k} (d_0 = 1)."""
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

AD_H = [[2,0,0],[0,-2,0],[0,0,0]]
AD_E = [[0,0,-2],[0,0,0],[0,1,0]]
AD_F = [[0,0,0],[0,0,2],[-1,0,0]]
BRACKET = [[0,-2,0],[0,0,2],[1,0,0]]
KILLING = [[0,4,0],[4,0,0],[0,0,8]]
HEIS_BRACKET = [[0,0,0],[0,0,0],[1,0,0]]
ZERO3 = [[0,0,0],[0,0,0],[0,0,0]]
MAPS = {"ad_H": AD_H, "ad_E": AD_E, "ad_F": AD_F, "bracket_sl2": BRACKET,
        "killing_sl2": KILLING, "bracket_heisenberg": HEIS_BRACKET,
        "bracket_abelian3": ZERO3}
PRIMES31 = [2,3,5,7,11,13,17,19,23,29,31]
