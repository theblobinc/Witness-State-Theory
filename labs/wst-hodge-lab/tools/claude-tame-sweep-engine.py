#!/usr/bin/env python3
"""Tame-block reconciliation sweep engine (Muse's lane, Dec 30, 2026).

Independent exact recomputation, stdlib only, mirroring batch B2's method
(docs/VERIFY-20261230-TAME-B2.md) and extending it to the full remaining
manifest. Usage:
  engine.py <data_dir> <start> <count> <out_path>
Processes manifest-order blocks [start, start+count) of the 154-block list
(P2 0..121 then P3 0..31) and writes per-block records as JSON.
"""
import json, sys, hashlib

def gf_rank_det(mat, p):
    n = len(mat)
    m = len(mat[0]) if n else 0
    A = [[x % p for x in row] for row in mat]
    rank = 0
    det_val = 1
    det_sign = 1
    r = 0
    for c in range(m):
        piv = None
        for i in range(r, n):
            if A[i][c] % p != 0:
                piv = i
                break
        if piv is None:
            continue
        if piv != r:
            A[r], A[piv] = A[piv], A[r]
            det_sign = -det_sign
        pv = A[r][c] % p
        det_val = det_val * pv % p
        inv = pow(pv, -1, p)
        for i in range(r + 1, n):
            if A[i][c] % p:
                f = A[i][c] * inv % p
                for j in range(c, m):
                    A[i][j] = (A[i][j] - f * A[r][j]) % p
        r += 1
        rank += 1
        if r == n:
            break
    if n == m:
        det = (det_sign * det_val) % p if rank == n else 0
    else:
        det = None
    return rank, det

def no_pivot_ok(mat, p):
    n = len(mat)
    A = [[x % p for x in row] for row in mat]
    for k in range(n):
        pv = A[k][k] % p
        if pv == 0:
            return False
        inv = pow(pv, -1, p)
        for i in range(k + 1, n):
            if A[i][k] % p:
                f = A[i][k] * inv % p
                for j in range(k, n):
                    A[i][j] = (A[i][j] - f * A[k][j]) % p
    return True

# F4 = F2[w]/(w^2+w+1); element encoded as a + 2*b  meaning a + b*w
def f4_mul(x, y):
    a, b = x & 1, (x >> 1) & 1
    c, d = y & 1, (y >> 1) & 1
    # (a+bw)(c+dw) = ac + (ad+bc)w + bd*w^2 ; w^2 = w+1
    re = (a & c) ^ (b & d)
    im = (a & d) ^ (b & c) ^ (b & d)
    return re | (im << 1)

def f4_inv(x):
    # nonzero elements of F4 have order 3: x^-1 = x^2
    return f4_mul(x, x)

def f4_norm(x):
    a, b = x & 1, (x >> 1) & 1
    return a ^ (a & b) ^ b  # a^2+ab+b^2 over F2 = a+ab+b

def f4_str(x):
    a, b = x & 1, (x >> 1) & 1
    if a == 0 and b == 0:
        return "0"
    if a == 1 and b == 0:
        return "1"
    if a == 0 and b == 1:
        return "w"
    return "1+w"

def f4_rank_det(M):
    n = len(M)
    m = len(M[0]) if n else 0
    A = [row[:] for row in M]
    rank = 0
    det_val = 1
    r = 0
    for c in range(m):
        piv = None
        for i in range(r, n):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        if piv != r:
            A[r], A[piv] = A[piv], A[r]  # sign irrelevant in char 2
        pv = A[r][c]
        det_val = f4_mul(det_val, pv)
        inv = f4_inv(pv)
        for i in range(r + 1, n):
            if A[i][c] != 0:
                f = f4_mul(A[i][c], inv)
                for j in range(c, m):
                    A[i][j] = A[i][j] ^ f4_mul(f, A[r][j])
        r += 1
        rank += 1
        if r == n:
            break
    det = det_val if (n == m and rank == n) else 0
    return rank, det

def reconcile(prime, comp, crec, mrec):
    mat = crec["ground_matrix"]
    n = len(mat)
    checks = {}
    checks["shape_ok"] = (
        all(len(row) == n for row in mat)
        and n == crec["ground_dimension"]
        and n == mrec["dimension"]
    )
    checks["rows_cols_ok"] = (
        len(crec["rows"]) == crec["rank"] and len(crec["columns"]) == crec["rank"]
    )
    checks["hash_records_agree"] = (
        mrec["ground_sha256"] == crec["ground_matrix_sha256"]
    )
    grank, gdet = gf_rank_det(mat, prime)
    if prime == 2:
        checks["rank_matches"] = grank == crec["ground_dimension"]
    else:
        checks["rank_matches"] = grank == crec["rank"]
    checks["det_matches"] = gdet == crec["ground_determinant"]
    perm = mrec["row_permutation"]
    perm_ok = sorted(perm) == list(range(n))
    if perm_ok:
        reordered = [mat[perm[i]] for i in range(n)]
        perm_ok = no_pivot_ok(reordered, prime)
    checks["permutation_ok"] = perm_ok
    rec = {
        "prime": prime,
        "component": comp,
        "source": mrec["source"],
        "source_sha256": mrec["source_sha256"],
        "ground_matrix_sha256": crec["ground_matrix_sha256"],
        "character": crec["character"],
        "ground_dimension": crec["ground_dimension"],
        "computed_ground_rank": grank,
        "computed_ground_det": gdet,
        "recorded_ground_determinant": crec["ground_determinant"],
        "recorded_rank": crec["rank"],
        "checks": checks,
    }
    if prime == 2:
        # restriction-of-scalars structure over F4
        struct_ok = n % 2 == 0
        F = None
        if struct_ok:
            h = n // 2
            F = [[0] * h for _ in range(h)]
            for i in range(h):
                for j in range(h):
                    a = mat[2 * i][2 * j] % 2
                    b = mat[2 * i][2 * j + 1] % 2
                    if mat[2 * i + 1][2 * j] % 2 != b or mat[2 * i + 1][2 * j + 1] % 2 != (a ^ b):
                        struct_ok = False
                    F[i][j] = a | (b << 1)
        checks["f4_structure_ok"] = struct_ok
        if struct_ok:
            frank, fdet = f4_rank_det(F)
            checks["f4_rank_matches"] = frank == crec["rank"]
            checks["norm_consistent"] = (gdet == f4_norm(fdet)) if fdet != 0 else (gdet == 0)
            rec["f4_rank"] = frank
            rec["det_f4"] = f4_str(fdet)
        else:
            checks["f4_rank_matches"] = False
            checks["norm_consistent"] = False
    applicable = [v for v in checks.values()]
    rec["verdict"] = "RECONCILED" if all(applicable) else "NOT_RECONCILED"
    return rec

def main():
    data_dir, start, count, out_path = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    rank = json.load(open(data_dir + "/tame-block-rank.json"))
    man = json.load(open(data_dir + "/tame-block-lean-manifest.json"))
    blocks = []
    for p in (2, 3):
        for idx, crec in enumerate(rank["primes"][str(p)]["components"]):
            blocks.append((p, idx, crec))
    mods = man["modules"]
    assert len(blocks) == len(mods) == 154
    records = []
    for k in range(start, min(start + count, 154)):
        p, idx, crec = blocks[k]
        mrec = mods[k]
        assert mrec["prime"] == p and mrec["component"] == idx, (k, p, idx)
        records.append(reconcile(p, idx, crec, mrec))
    out = {
        "schema": "claude-tame-recon-sweep-chunk/v1",
        "start": start,
        "count": len(records),
        "records": records,
    }
    with open(out_path, "w") as f:
        json.dump(out, f, indent=1)
    ok = sum(1 for r in records if r["verdict"] == "RECONCILED")
    print("CHUNK DONE start=%d n=%d reconciled=%d" % (start, len(records), ok))

if __name__ == "__main__":
    main()
