#!/usr/bin/env python3
"""Python reference for the WCAS Cartan ladder — the run probe's own
algorithms (det_tree / bareiss_minor / gf2_rank, copied from the WCAS run
workdir cartan.py), used as the cross-check oracle for cartan_kernel.c."""
import json, sys, time
from fractions import Fraction
from math import gcd

def edges(kind, n):
    if kind == "A": return [(i, i + 1) for i in range(n - 1)]
    e = [(i, i + 1) for i in range(n - 2)]; e.append((n - 3, n - 1)); return e

def det_tree(nodes, edges_list):
    adj = {v: set() for v in nodes}; d = {v: Fraction(2) for v in nodes}
    for a, b in edges_list:
        if a in adj and b in adj: adj[a].add(b); adj[b].add(a)
    det = Fraction(1); alive = set(nodes)
    while alive:
        leaf = None
        for v in alive:
            nb = [u for u in adj[v] if u in alive]
            if len(nb) <= 1: leaf = v; break
        v = leaf; nb = [u for u in adj[v] if u in alive]
        det *= d[v]
        if nb: d[nb[0]] = d[nb[0]] - Fraction(1) / d[v]
        alive.remove(v)
    return det

def bareiss_minor(kind, n, del_row, del_col):
    rows = [i for i in range(n) if i != del_row]; cols = [j for j in range(n) if j != del_col]
    E = edges(kind, n); es = set()
    for a, b in E: es.add((a, b)); es.add((b, a))
    def entry(r, c):
        if r == c: return 2
        return -1 if (r, c) in es else 0
    M = [[entry(r, c) for c in cols] for r in rows]
    N = len(M); sign = 1; prev = 1
    for k in range(N - 1):
        if M[k][k] == 0:
            piv = None
            for r in range(k + 1, N):
                if M[r][k] != 0: piv = r; break
            if piv is None: return 0
            M[k], M[piv] = M[piv], M[k]; sign = -sign
        for i in range(k + 1, N):
            Mik = M[i][k]
            for j in range(k + 1, N): M[i][j] = (M[i][j] * M[k][k] - Mik * M[k][j]) // prev
            M[i][k] = 0
        prev = M[k][k]
        if prev == 0: return 0
    return sign * M[N - 1][N - 1]

def gf2_rank(kind, n):
    E = edges(kind, n); rows = [0] * n
    for a, b in E: rows[a] |= 1 << b; rows[b] |= 1 << a
    R = rows[:]; rank = 0
    for col in range(n):
        piv = None
        for i in range(rank, n):
            if (R[i] >> col) & 1: piv = i; break
        if piv is None: continue
        R[rank], R[piv] = R[piv], R[rank]
        for i in range(n):
            if i != rank and ((R[i] >> col) & 1): R[i] ^= R[rank]
        rank += 1
    return rank

def principal_det(kind, n, v):
    E = edges(kind, n)
    return int(det_tree([i for i in range(n) if i != v], E))

if __name__ == "__main__":
    out = {}
    t0 = time.time(); out["A412_det"] = int(det_tree(list(range(412)), edges("A", 412))); out["t_A412_det"] = round(time.time() - t0, 3)
    t0 = time.time(); out["A412_minor_0_411"] = bareiss_minor("A", 412, 0, 411); out["t_A412_minor"] = round(time.time() - t0, 3)
    t0 = time.time(); out["D413_det"] = int(det_tree(list(range(413)), edges("D", 413))); out["t_D413_det"] = round(time.time() - t0, 3)
    out["D413_minor_0_412"] = bareiss_minor("D", 413, 0, 412)
    out["D413_principal_del412"] = principal_det("D", 413, 412)
    out["D413_principal_del0"] = principal_det("D", 413, 0)
    out["D413_cofactor_gcd"] = gcd(out["D413_principal_del412"], out["D413_principal_del0"])
    t0 = time.time(); out["D413_gf2_rank"] = gf2_rank("D", 413); out["t_D413_gf2"] = round(time.time() - t0, 3)
    out["A411_det"] = int(det_tree(list(range(411)), edges("A", 411)))
    out["A411_minor_0_410"] = bareiss_minor("A", 411, 0, 410)
    out["D412_det"] = int(det_tree(list(range(412)), edges("D", 412)))
    out["D412_gf2_rank"] = gf2_rank("D", 412)
    print(json.dumps(out))
