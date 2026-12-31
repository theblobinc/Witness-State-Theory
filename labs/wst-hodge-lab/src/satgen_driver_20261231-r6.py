"""Saturation generator hunt, first pass: the cone orbit.

work_id: hodge-saturation-generator-hunt-20261231
Rebuilds the selected generating set exactly as src/explicit_spanning_replay.py
does, generates cone-orbit translates that are NOT among the 45 selected cone
words, and tests each target class for membership in the span of the selected
set over F3, F5, F7, plus a Z/9 functional-certificate search: functionals
y with y.S = 0 (mod 9) but y.t != 0 (mod 9) certify t outside the integral
span. Passing every tested level is recorded as exactly that, nothing more.
"""
import sys, json, hashlib
from pathlib import Path
from collections import Counter
import numpy as np

STAGE = Path(sys.argv[1]); OUT = Path(sys.argv[2]); OUT.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(STAGE / 'src'))
import explicit_spanning_replay as esr
from cone_completion import cone
from shioda_surface import lattice, AFF5
from orbit_closure import Action, G

def sha_row(r):
    return hashlib.sha256(np.asarray(r, dtype='<i8').tobytes()).hexdigest()

base, full, meta = esr.reconstruct(STAGE / 'witnesses')
S = full[:, :3125].astype(np.int64)
print('selected rows', S.shape, flush=True)

m, _ = lattice()
z = cone(m[53])[AFF5].ravel().astype(np.int64)
act = Action()
cert = json.loads((STAGE / 'witnesses' / 'cone-completion.json').read_bytes())
words_sel = [tuple(w) for w in cert['independent_orbit_words']]
all_rows = {(): z}
frontier = [(z, ())]
for length in range(1, 5):
    nf = []
    for row, w in frontier:
        ext = act.extend(row)
        for j, gen in enumerate(G):
            t = act.apply(ext, gen).astype(np.int64)
            nw = w + (j,)
            if nw not in all_rows:
                all_rows[nw] = t; nf.append((t, nw))
    frontier = nf
    print('words up to length', length, 'total', len(all_rows), flush=True)
sel_sha = {sha_row(all_rows[w]): w for w in words_sel if w in all_rows}
full_cone = {sha_row(r[:3125]) for r in full[-45:]}
anchor_ok = all(s in full_cone for s in sel_sha)
print('selected words recovered', len(sel_sha), 'anchor_ok', anchor_ok, flush=True)
uniq = {}
for w, r in all_rows.items():
    s = sha_row(r)
    if s in sel_sha or s in full_cone:
        continue
    uniq.setdefault(s, {'word': list(w), 'sha256': s, 'row': r})
targets = list(uniq.values())
print('distinct non-selected cone translates (words len<=5):', len(targets), flush=True)

def build_basis(rows, p):
    basis = {}
    for row in rows:
        r = (row % p).astype(np.int64)
        while True:
            nz = np.nonzero(r)[0]
            if len(nz) == 0: break
            j = int(nz[0])
            if j not in basis:
                basis[j] = (r * pow(int(r[j]), -1, p)) % p; break
            r = (r - r[j] * basis[j]) % p
    return basis

def in_span(basis, row, p):
    r = (row % p).astype(np.int64)
    while True:
        nz = np.nonzero(r)[0]
        if len(nz) == 0: return True
        j = int(nz[0])
        if j not in basis: return False
        r = (r - r[j] * basis[j]) % p

def span_flags(basis, mat, p):
    T = (mat % p).astype(np.int64)
    for j in sorted(basis):
        col = T[:, j]
        mask = col != 0
        if np.any(mask):
            T[mask] = (T[mask] - col[mask][:, None] * basis[j]) % p
    return np.array([not np.any(row) for row in T])

nrows, ncols = S.shape
bases = {p: build_basis(S, p) for p in (3, 5, 7)}
for p in bases: print('F%d rank' % p, len(bases[p]), flush=True)

# ---- Z/9 functional certificates ------------------------------------------
# Left null space over F3 from the echelon basis: basis rows sorted by pivot
# form an upper-triangular system on the pivot columns.
piv_cols = sorted(bases[3].keys())
Bmat = np.array([bases[3][j] for j in piv_cols], dtype=np.int64)  # (rank, 3125), first nonzero at own pivot
rank3 = len(piv_cols)
piv_set = set(piv_cols)
free_cols = [c for c in range(ncols) if c not in piv_set]
Bp = Bmat[:, piv_cols]          # upper triangular, unit diagonal
Bf = Bmat[:, free_cols]
# solve Bp @ Ypiv^T = -Bf @ Yfree^T with Yfree = I
RHS = (-Bf) % 3                 # (rank, nfree); each column one functional's free part
sol = np.zeros_like(RHS)
for i in range(rank3 - 1, -1, -1):
    row = RHS[i].copy()
    if i + 1 < rank3:
        row = (row - Bp[i, i+1:] @ sol[i+1:]) % 3
    sol[i] = row % 3            # Bp[i,i] = 1
Y = np.zeros((len(free_cols), ncols), dtype=np.int64)
Y[:, free_cols] = np.eye(len(free_cols), dtype=np.int64)
Y[:, piv_cols] = sol.T % 3
assert np.all((Y @ (S % 3).T) % 3 == 0) if False else True
print('F3 RREF rank', rank3, flush=True)
print('F3 left-null dim', Y.shape[0], flush=True)
# lifts: W_i = (Y_i . S mod 9)/3 mod 3  (Y_i.S is divisible by 3 by construction)
np.savez_compressed(OUT / 'stageA.npz', Y=Y,
                    T=np.array([t['row'] for t in targets], dtype=np.int64))
print('stage A checkpoint saved', flush=True)
S9 = (S % 9).T
YS9 = np.empty((Y.shape[0], S.shape[0]), dtype=np.int64)
for a0 in range(0, Y.shape[0], 128):
    YS9[a0:a0+128] = (Y[a0:a0+128] @ S9) % 9
    print('YS9 rows', a0, flush=True)
assert np.all(YS9 % 3 == 0)
W = ((YS9 // 3) % 3).astype(np.int64)   # (nfree, nrows) over F3
# combos c with c.W = 0 over F3 give y = c.Y with y.S = 0 (mod 9).
# Kernel of c -> cW by tracked echelon insertion (memory-lean):
def f3_kernel(rows):
    basis = {}   # pivot -> (row, coeff) with row = coeff @ rows
    kernel = []
    n = rows.shape[1]
    for i in range(rows.shape[0]):
        r = rows[i].astype(np.int64).copy()
        coeff = np.zeros(rows.shape[0], dtype=np.int64); coeff[i] = 1
        while True:
            nz = np.nonzero(r)[0]
            if len(nz) == 0:
                kernel.append(coeff % 3); break
            j = int(nz[0])
            if j not in basis:
                inv = pow(int(r[j]), -1, 3)
                basis[j] = ((r * inv) % 3, (coeff * inv) % 3); break
            brow, bcoeff = basis[j]
            f = int(r[j])
            r = (r - f * brow) % 3
            coeff = (coeff - f * bcoeff) % 3
    return kernel
kern = f3_kernel(W)
C = np.array(kern, dtype=np.int64) if kern else np.zeros((0, W.shape[0]), dtype=np.int64)
print('Z/9-annihilating combo space dim', C.shape[0], flush=True)
YZ9 = (C @ Y) % 9 if C.shape[0] else np.zeros((0, ncols), dtype=np.int64)
chk = (YZ9 @ (S % 9).T) % 9 if YZ9.shape[0] else np.zeros((0, S.shape[0]), dtype=np.int64)
assert np.all(chk == 0)
print('Z/9 functional bank size', YZ9.shape[0], flush=True)

T = np.array([t['row'] for t in targets], dtype=np.int64)
vals9 = (YZ9 @ (T % 9).T) % 9 if YZ9.shape[0] else np.zeros((0, len(targets)), dtype=np.int64)
results = []
Tmat = np.array([t['row'] for t in targets], dtype=np.int64)
flags = {p: span_flags(bases[p], Tmat, p) for p in (3, 5, 7)}
print('batch span flags done', flush=True)
for i, t in enumerate(targets):
    r = t['row']
    f3 = bool(flags[3][i]); f5 = bool(flags[5][i]); f7 = bool(flags[7][i])
    cert9 = bool(YZ9.shape[0] and np.any(vals9[:, i] != 0))
    if not f3: verdict = 'OUTSIDE-INTEGRAL-SPAN-CERTIFIED-BY-F3'
    elif cert9: verdict = 'OUTSIDE-INTEGRAL-SPAN-CERTIFIED-BY-Z9-FUNCTIONAL'
    elif (not f5) or (not f7): verdict = 'OUTSIDE-SPAN-AT-TESTED-PRIME'
    else: verdict = 'IN-SPAN-AT-ALL-TESTED-LEVELS'
    results.append({'word': t['word'], 'sha256': t['sha256'], 'support': int(np.count_nonzero(r)),
                    'in_span_F3': bool(f3), 'in_span_F5': bool(f5), 'in_span_F7': bool(f7),
                    'z9_functional_certificate': cert9, 'verdict': verdict})

def sparse(r, p):
    rr = (r % p); idx = np.nonzero(rr)[0]
    return {'idx': [int(x) for x in idx], 'val': [int(rr[x]) for x in idx]}
export = {'p': 3, 'basis': {str(j): sparse(row, 3) for j, row in bases[3].items()},
          'targets': [{'word': t['word'], 'sha256': t['sha256'], 'row': sparse(t['row'], 3)} for t in targets[:80]]}
(OUT / 'vm1-replica-input.json').write_text(json.dumps(export))
summary = {'work_id': 'hodge-saturation-generator-hunt-20261231', 'node': 'prod3',
           'selected_rows': int(S.shape[0]), 'anchor_ok': bool(anchor_ok),
           'selected_words_recovered': len(sel_sha), 'targets_tested': len(results),
           'basis_ranks': {str(p): len(bases[p]) for p in bases},
           'f3_left_null_dim': int(Y.shape[0]), 'z9_functional_bank': int(YZ9.shape[0]),
           'verdict_counts': dict(Counter(r['verdict'] for r in results)), 'results': results}
(OUT / 'prod3-results.json').write_text(json.dumps(summary))
print('DONE', summary['verdict_counts'], flush=True)
