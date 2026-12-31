"""prod3 job: Gram determinants from R.bin via numpy (exact, mod 109).

Computes: whole-matrix det of G = R Pi R^T; blockwise Schur elimination
of G over the 125 construction groups (per-block determinants); per-group
determinants of R's diagonal blocks; sha256 of G.
"""
import sys, json, hashlib
from pathlib import Path
import numpy as np

HERE = Path(__file__).parent
meta = dict(l.split("=") for l in (HERE / "meta.txt").read_text().splitlines())
N, P, V = int(meta["n"]), int(meta["prime"]), int(meta["v"])
perm = np.frombuffer((HERE / "perm.bin").read_bytes(), dtype="<u2").astype(np.int64)
sizes = [int(x) for x in (HERE / "groups.txt").read_text().split()]
cert = json.loads((HERE / "translate-basis-certificate.json").read_text())

R = np.frombuffer((HERE / "R.bin").read_bytes(), dtype=np.uint8).astype(np.int64).reshape(N, N)
G = ((R[:, perm] * V) % P) @ R.T % P
g_sha = hashlib.sha256(G.astype(np.uint8).tobytes()).hexdigest()
(HERE / "G.bin").write_bytes(G.astype(np.uint8).tobytes())


def det_mod(A):
    A = A.copy() % P
    n = A.shape[0]
    det = 1
    for k in range(n):
        piv = -1
        for i in range(k, n):
            if A[i, k] % P:
                piv = i
                break
        if piv < 0:
            return 0
        if piv != k:
            A[[k, piv]] = A[[piv, k]]
            det = -det
        pv = int(A[k, k]) % P
        det = det * pv % P
        inv = pow(pv, -1, P)
        if k + 1 < n:
            f = A[k + 1:, k] * inv % P
            A[k + 1:, k:] = (A[k + 1:, k:] - f[:, None] * A[k, k:]) % P
    return det % P


whole = det_mod(G)

# TARGET index reconstruction (lex order over sum-18 tuples)
from itertools import product
TARGET = [a for a in product(range(1, 6), repeat=6) if sum(a) == 18]
tidx = {a: i for i, a in enumerate(TARGET)}
group_dets = []
row = 0
for g, sz in zip(cert["groups"], sizes):
    cols = [tidx[tuple(a)] for a in g["new_columns"]]
    block = R[row:row + sz][:, cols]
    group_dets.append(det_mod(block))
    row += sz
prod_group = 1
for d in group_dets:
    prod_group = prod_group * d % P

# Blockwise Schur elimination of G over the construction groups.
A = G.copy()
schur_dets = []
schur_ok = True
off = 0
for sz in sizes:
    e = off + sz
    B = A[off:e, off:e] % P
    d = det_mod(B)
    schur_dets.append(d)
    if d == 0:
        schur_ok = False
        break
    # inverse of B mod P by Gauss-Jordan
    M = np.concatenate([B, np.eye(sz, dtype=np.int64)], axis=1)
    for k in range(sz):
        piv = next(i for i in range(k, sz) if M[i, k] % P)
        if piv != k:
            M[[k, piv]] = M[[piv, k]]
        inv = pow(int(M[k, k]) % P, -1, P)
        M[k] = M[k] * inv % P
        for i in range(sz):
            if i != k and M[i, k] % P:
                M[i] = (M[i] - M[i, k] * M[k]) % P
    Binv = M[:, sz:]
    if e < N:
        A[e:, e:] = (A[e:, e:] - A[e:, off:e] @ Binv @ A[off:e, e:]) % P
    off = e
prod_schur = 1
for d in schur_dets:
    prod_schur = prod_schur * d % P

out = {"node_route": "numpy", "G_sha256": g_sha, "whole_det": whole,
       "group_dets": group_dets, "group_det_product": prod_group,
       "cert_group_dets": [g["det_mod_p"] for g in cert["groups"]],
       "schur_ok": schur_ok, "schur_dets": schur_dets,
       "schur_det_product": prod_schur if schur_ok else None}
(HERE / "prod3_out.json").write_text(json.dumps(out, sort_keys=True))
print(json.dumps({k: out[k] for k in ("G_sha256", "whole_det", "group_det_product",
                                      "schur_ok", "schur_det_product")}, sort_keys=True))
