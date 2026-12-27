"""Direct equation-to-rank replay. No target D period, compact relation,
saved matrix, or division by 3 is input to the rank computation."""
from pathlib import Path
import json, tempfile, subprocess, hashlib
import numpy as np
import cycle_certificates as cc
from fourfold_cold_replay import (A,G,P6,sha,shift,residue_seed,coefficient_transform,
    seed,transform,plane_pair,degree,cone_poly,evaluate,elimination,word_action)
from divisor_explicit_cone import embed
from divisor_explicit_norm import equations

def add_scaled(poly,other,k):
    return cc.pa(poly,cc.ps(other,cc.integer(k)))

def reconstruct(w):
    """Return actual-cycle rows and metadata without reading discriminants."""
    def get(name): return json.loads((w/(name+'.json')).read_bytes())
    basis=get('translate-basis-certificate')
    pg=basis['groups'][0]
    plane=coefficient_transform(residue_seed(pg['family']),tuple(pg['permutation']),shift(pg['translate_indices'][0]))
    q,a,c,cg,_=equations(2,1,-1)
    pairs=[(embed(q),embed(a)),(embed(c),embed(cg)),cc.linear(cc.x(3),cc.x(4))]
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):
        raise ValueError('explicit cone equation')
    poly=cc.determinant([f for pair in pairs for f in pair])
    # The target file supplies just actual signed cycle descriptors.
    # Its saved periods, and all old cone hashes, are unused.
    tar=get('divisor-equation-target')
    deg=6-6*tar['hyperplane_shift']
    for t in tar['shift_terms']:
        if t['sign'] not in (-1,1) or t['degree']!=t['sign']*(1 if t['kind']=='line' else 6):raise ValueError('signed curve degree')
        k=t['coefficient']*t['sign']
        z=coefficient_transform(cone_poly(t['kind'],tuple(t['permutation'])),tuple(range(6)),-np.r_[t['shift'],0,0])
        poly=add_scaled(poly,z,-k)
        deg-=t['coefficient']*t['degree']
    if deg!=0: raise ValueError('degree zero')
    v=evaluate(poly)
    pp=plane_pair(poly,plane,deg)
    if pp!=-1: raise ValueError('plane pairing')
    def make(k,p,t):
        g=shift(t)
        return np.r_[transform(seed(k),A,p,g),plane_pair(coefficient_transform(residue_seed(k),p,g),plane,degree(k))]
    rows=[make(g['family'],tuple(g['permutation']),t) for g in basis['groups'] for t in g['translate_indices']]
    hrow=len(rows)
    rows.append(np.r_[np.zeros(3125,dtype=np.int64),1])
    for name in ('orbit-enlargement','orbit-closure-3','new-family-search','contact-conic-search'):
        r=get(name)
        for d in r.get('added_cycles',r.get('additional_rows',[])):
            rows.append(make(d['family'],tuple(d['permutation']),d['translate_index']))
    base=np.array(rows,dtype=np.int64)
    # Apply each automorphism directly to the residue determinant, including
    # its phase and differential sign; verify periods against label action.
    words=get('cone-completion')['independent_orbit_words']
    orbit=[]
    for word in words:
        z=poly
        for j in word:
            p=list(range(6));s=np.zeros(5,dtype=np.int64)
            if j<5:s[j]=1
            elif j<10:p[j-5],p[j-4]=p[j-4],p[j-5]
            else:raise ValueError('orbit generator')
            z=coefficient_transform(z,tuple(p),s)
        vz=evaluate(z)
        if not np.array_equal(vz,word_action(v,word)):raise ValueError('orbit direct comparison')
        orbit.append(np.r_[vz[A@P6],plane_pair(z,plane,0)])
    full=np.vstack([base,orbit])
    return base,full,{'explicit_cone_full_period_sha256':sha(v),'explicit_cone_degree':deg,
      'explicit_cone_plane_pairing':pp,'shift_terms':len(tar['shift_terms']),
      'orbit_direct_comparisons':len(words)*7776,'orbit_plane_pairings':[int(z[-1]) for z in orbit],
      'base_shape':list(base.shape),'base_sha256':sha(base),'full_shape':list(full.shape),
      'full_sha256':sha(full),'hyperplane_row':hrow}

def run(w,matrix_observer=None):
    base,full,meta=reconstruct(w)
    if matrix_observer is not None:matrix_observer(base,full)
    def get(name): return json.loads((w/(name+'.json')).read_bytes())
    with tempfile.TemporaryDirectory(prefix='wst-explicit-span-') as d:
        exe=Path(d)/'rank'
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('fourfold_rank_replay.cpp')),'-o',str(exe)],check=True)
        result={}
        for name,m,p in [('precone',base,2),('precone',base,3),('explicit',full,2),('explicit',full,3)]:
            r=elimination(exe,m,p)
            check=elimination(exe,m[np.ix_(r['rows'],r['columns'])],p)
            if check['rank']!=r['rank'] or check['ordered_minor_det']!=r['ordered_minor_det']:raise ValueError('selected minor')
            result[f'{name}_mod{p}']=r
    if [r['rank'] for r in result.values()]!=[1752,1707,1752,1752]:raise ValueError('rank')
    disc=get('exact-discriminant')
    if disc['basis_sha256']!=hashlib.sha256((w/'translate-basis-certificate.json').read_bytes()).hexdigest() or not disc['complete_factorization'] or set(disc['raw_cycle_lattice_known_prime_factors'])!={'2','3'}:
        raise ValueError('bad prime exclusion')
    return {'schema':'wst-hodge-explicit-spanning/v1','scope':'Direct explicit cycle determinants and integral evaluation matrix; classical Pham/residue comparison and certified initial discriminant remain premises. No saved D periods or division.',
      **meta,'results':result,
      'initial_discriminant_factors':disc['raw_cycle_lattice_known_prime_factors']}
if __name__=='__main__':
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print({k:v for k,v in r.items() if k not in ('results','orbit_plane_pairings')})
    print({k:(v['rank'],v['ordered_minor_det']) for k,v in r['results'].items()})
