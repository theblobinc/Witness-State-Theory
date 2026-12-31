"""Stdlib-only independent orbit census for vm1 (no numpy available there).

Recomputes, with direct dictionary arithmetic only, the phase-orbit sizes and
full orbit sizes (= |G| / |Stab|) for every descriptor family, plus the
cone-over-D family from the polynomial JSON produced on prod3 by the tree's
own cone construction. This is a second implementation of the transform:
ROOTS[k] = MU^(2k) per vanishing_periods.py line 16, and the transform formula
is fourfold_cold_replay.coefficient_transform line 78, re-derived here.
"""
import sys, os, json, hashlib, itertools, time
from collections import Counter

SRC, WIT, OUT, CONE = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
sys.path.insert(0, SRC)
import cycle_certificates as cc
# vm1's system python has no numpy; vanishing_periods (a numpy module) is
# imported by cubic_pair_cycles only for SQRT3. Stub it with the exact value
# from vanishing_periods.py line 17, computed in the same coefficient field.
import types
_stub = types.ModuleType('vanishing_periods')
_stub.SQRT3 = cc.add(cc.scale(cc.MU, 2), cc.scale(cc.I, -1))
_stub.ROOTS = [cc.fp(cc.MU, 2 * i) for i in range(6)]
sys.modules['vanishing_periods'] = _stub
import contact_conic_cycles as contact
import cubic_pair_cycles as cubic

ROOTS = [cc.fp(cc.MU, 2 * i) for i in range(6)]
GROUP_ORDER = 720 * 7776
PERMS = list(itertools.permutations(range(6)))
IDENT = tuple(range(6))
T0 = time.time()

def parity(p):
    return (-1) ** sum(1 for i, x in enumerate(p) for y in p[i + 1:] if x > y)

def transform(poly, p, s):
    par = parity(p)
    out = {}
    for e, v in poly.items():
        en = tuple(e[j] for j in p)
        ph = sum((e[p[i]] + 1) * s[i] for i in range(5)) % 6
        out[en] = cc.scale(cc.fm(v, ROOTS[ph]), par)
    return {e: v for e, v in out.items() if v != cc.Z}

def canon(poly):
    return repr(tuple(sorted((e, v) for e, v in poly.items()
                             if v != cc.Z))).encode()

def phase_orbit(poly):
    seen = set()
    for s in itertools.product(range(6), repeat=5):
        seen.add(hashlib.sha256(canon(transform(poly, IDENT, s))).hexdigest())
    return len(seen)

def coeff_class(v):
    variants = set()
    for k in range(6):
        w = cc.fm(v, ROOTS[k])
        variants.add(w)
        variants.add(cc.scale(w, -1))
    return min(variants)

def stabilizer(poly):
    base = Counter((e, coeff_class(v)) for e, v in poly.items()
                   if v != cc.Z)
    total = 0
    per_perm = {}
    # choose the phase-anchor term: the lexicographically smallest exponent
    e0 = min(poly.keys())
    v0 = poly[e0]
    for p in PERMS:
        permuted = Counter((tuple(e[j] for j in p), cl) for (e, cl) in base)
        if permuted != base:
            continue
        par = parity(p)
        en0 = tuple(e0[j] for j in p)
        # required phase at the anchor term
        need = None
        for k in range(6):
            if cc.scale(cc.fm(v0, ROOTS[k]), par) == poly[en0]:
                need = k
                break
        if need is None:
            continue
        w = [en0[i] + 1 for i in range(5)]
        cnt = 0
        for s in itertools.product(range(6), repeat=5):
            if sum(w[i] * s[i] for i in range(5)) % 6 != need:
                continue
            if transform(poly, p, s) == poly:
                cnt += 1
        if cnt:
            per_perm[str(p)] = cnt
        total += cnt
    return total, per_perm

def seed_of(k):
    if k in ('linear', 'aoki-shioda', 'type3'):
        return cc.residue(k)
    if k in contact.KINDS:
        return contact.residue(k)
    return cubic.residue(k)

def main():
    fams = ['linear', 'aoki-shioda', 'type3'] + list(contact.KINDS) + \
           list(cubic.KINDS)
    res = {}
    for k in fams:
        poly = seed_of(k)
        poly = {e: v for e, v in poly.items() if v != cc.Z}
        ph = phase_orbit(poly)
        stab, per_perm = stabilizer(poly)
        res[k] = {'seed_terms': len(poly), 'phase_orbit_size_poly': ph,
                  'stabilizer_total': stab,
                  'stabilizer_per_perm': per_perm,
                  'full_orbit_size_exact':
                      GROUP_ORDER // stab if stab and
                      GROUP_ORDER % stab == 0 else None}
        print('FAM', k, res[k]['full_orbit_size_exact'], 'stab', stab,
              'phase', ph, 't', round(time.time() - T0, 1), flush=True)
    cj = json.loads(open(CONE, 'rb').read())
    cpoly = {tuple(e): tuple(v) for e, v in
             [(tuple(t[0]), tuple(t[1])) for t in cj['terms']]}
    ph = phase_orbit(cpoly)
    stab, per_perm = stabilizer(cpoly)
    res['cone-over-D'] = {'seed_terms': len(cpoly),
                          'phase_orbit_size_poly': ph,
                          'stabilizer_total': stab,
                          'stabilizer_per_perm': per_perm,
                          'full_orbit_size_exact':
                              GROUP_ORDER // stab if stab and
                              GROUP_ORDER % stab == 0 else None}
    print('FAM cone-over-D', res['cone-over-D']['full_orbit_size_exact'],
          'stab', stab, 'phase', ph, flush=True)
    out = {'schema': 'wst-hodge-saturation-orbit-census-vm1-stdlib/v1',
           'work_id': 'hodge-saturation-orbit-census-20261231',
           'families': res, 'runtime_seconds': round(time.time() - T0, 1)}
    txt = json.dumps(out, sort_keys=True, separators=(',', ':')) + '\n'
    with open(OUT, 'w') as f:
        f.write(txt)
    print('OUTPUT_SHA256', hashlib.sha256(txt.encode()).hexdigest())

if __name__ == '__main__':
    main()
