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
for length in range(1, 6):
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

bases = {p: build_basis(S, p) for p in (3, 5, 7)}
for p in bases: print('F%d rank' % p, len(bases[p]), flush=True)

# ---- Z/9 functional certificates ------------------------------------------
# RREF of S over F3 -> left null basis over F3.
A = (S % 3).astype(np.int64)
nrows, ncols = A.shape
piv_cols = []
r0 = 0
for col in range(ncols):
    if r0 >= nrows: break
    nz = np.nonzero(A[r0:, col])[0]
    if len(nz) == 0: continue
    i = r0 + int(nz[0])
    A[[r0, i]] = A[[i, r0]]
    A[r0] = (A[r0] * pow(int(A[r0, col]), -1, 3)) % 3
    # eliminate this column from all other rows (Gauss-Jordan, block form)
    factors = A[:, col].copy(); factors[r0] = 0
    if np.any(factors):
        A = (A - np.outer(factors, A[r0])) % 3
    piv_cols.append(col); r0 += 1
rank3 = len(piv_cols)
print('F3 RREF rank', rank3, flush=True)
piv_set = set(piv_cols)
free_cols = [c for c in range(ncols) if c not in piv_set]
# null basis vector for free col j: y[j]=1, y[piv_i] = -RREF[i, j]
Y = np.zeros((len(free_cols), ncols), dtype=np.int64)
for k, j in enumerate(free_cols):
    Y[k, j] = 1
    Y[k, piv_cols] = (-A[:rank3, j]) % 3
print('F3 left-null dim', Y.shape[0], flush=True)
# lifts: W_i = (Y_i . S mod 9)/3 mod 3  (Y_i.S is divisible by 3 by construction)
YS9 = (Y @ (S % 9)) % 9
assert np.all(YS9 % 3 == 0)
W = ((YS9 // 3) % 3).astype(np.int64)   # (nfree, nrows) over F3
# combos c with c.W = 0 over F3 give y = c.Y with y.S = 0 (mod 9)
# kernel of c -> cW: echelon of W^T columns... compute via RREF of W (rows = combos coords)
# We need basis of {c : c @ W == 0}: that's the left null space of W; get it from RREF of W.
B = W.copy(); m2, n2 = B.shape
piv2 = []; rr = 0
for col in range(n2):
    if rr >= m2: break
    nz = np.nonzero(B[rr:, col])[0]
    if len(nz) == 0: continue
    i = rr + int(nz[0]); B[[rr, i]] = B[[i, rr]]
    B[rr] = (B[rr] * pow(int(B[rr, col]), -1, 3)) % 3
    f = B[:, col].copy(); f[rr] = 0
    if np.any(f): B = (B - np.outer(f, B[rr])) % 3
    piv2.append(col); rr += 1
piv2_set = set(piv2)
free2 = [c for c in range(m2) if c not in piv2_set]
C = np.zeros((len(free2), m2), dtype=np.int64)
for k, j in enumerate(free2):
    C[k, j] = 1
    C[k, piv2] = (-B[:len(piv2), j]) % 3
print('Z/9-annihilating combo space dim (incl. trivial 3x lifts not counted)', C.shape[0], flush=True)
YZ9 = (C @ Y) % 9   # functionals mod 9 annihilating S mod 9
chk = (YZ9 @ (S % 9)) % 9
assert np.all(chk == 0)
print('Z/9 functional bank size', YZ9.shape[0], flush=True)

T = np.array([t['row'] for t in targets], dtype=np.int64)
vals9 = (YZ9 @ (T % 9).T) % 9 if YZ9.shape[0] else np.zeros((0, len(targets)), dtype=np.int64)
results = []
for i, t in enumerate(targets):
    r = t['row']
    f3 = in_span(bases[3], r, 3); f5 = in_span(bases[5], r, 5); f7 = in_span(bases[7], r, 7)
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
