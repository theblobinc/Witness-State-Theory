"""Cold replay: alternate Fourier evaluator, direct label substitutions,
and ordinary byte elimination. Shared inputs: exact geometric factor
identities, residue determinant and gamma normalization. No Orbit,
Action, cone_completion or previous rank engine. Rank concerns the
integral period presentation, conditional on the comparison theorems.
"""
from pathlib import Path
from itertools import product
from functools import lru_cache
from fractions import Fraction
import hashlib,json,subprocess,tempfile
import numpy as np
import cycle_certificates as cc
import surface_curves as sc
import contact_conic_cycles as contact
import cubic_pair_cycles as cubic
from vanishing_periods import weight,DEN,ROOTS

G=np.array(list(product(range(6),repeat=5)),dtype=np.int64)
A=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
H=np.array(list(product(range(6),repeat=3)),dtype=np.int64)
P6=np.array([1296,216,36,6,1])
P3=np.array([36,6,1])
def sha(a):return hashlib.sha256(np.asarray(a,dtype='<i8').tobytes()).hexdigest()
def parity(p):return (-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
def shift(t):
    x=(137*t+19)%7776
    return np.array([(x//6**i)%6 for i in range(5)],dtype=np.int64)
def transform(row,labels,p,s):
    # Evaluate at inverse-permuted full homogeneous labels, then rebase.
    x=np.column_stack((labels+s,np.zeros(len(labels),dtype=np.int64)))
    x=x[:,np.argsort(p)]
    n=labels.shape[1]
    return parity(p)*row[((x[:,:n]-x[:,n:])%6)@np.array([6**i for i in range(n-1,-1,-1)])]
def evaluate(poly):
    # Build the six-dimensional residue spectrum by character. For each
    # coefficient, construct an independent tensor of roots via repeated
    # one-coordinate rolls, not the Orbit phase-matrix code.
    out=np.zeros((6,6,6,6,6,12),dtype=np.int64)
    bound=0
    for e,v in poly.items():
        a=tuple(x+1 for x in e); w=cc.fm(v,weight(a))
        table=np.array([cc.fm(w,z) for z in ROOTS],dtype=np.int64)
        bound+=max(abs(int(x)) for x in table.ravel())
        if bound>=2**63:raise OverflowError('period bound')
        ix=np.zeros((1,),dtype=np.int64)
        for x in a[:5]:ix=(ix[...,None]+x*np.arange(6))%6
        out+=table[ix.reshape((6,)*5)]
    out=out.reshape(-1,12)
    if np.any(out[:,1:]) or np.any(out[:,0]%DEN):raise ValueError('nonintegral periods')
    return out[:,0]//DEN
@lru_cache(None)
def residue_seed(k):
    if k in ('linear','aoki-shioda','type3'):p=cc.residue(k)
    elif k in contact.KINDS:p=contact.residue(k)
    else:p=cubic.residue(k)
    return p
@lru_cache(None)
def seed(k):return evaluate(residue_seed(k))
@lru_cache(None)
def cone_poly(kind,p):
    # Reconstruct cone factors with the base vertex coordinate substituted.
    # Shared factors and determinant, but independently write substitution.
    def embed(f):
        d={}
        for e,v in f.items():
            a=tuple(e[j] for j in p)
            d[a[:3]+(0,0,a[3])]=cc.fm(v,cc.fp(cc.MU,10*a[3]))
        return d
    pairs=[tuple(embed(f) for f in pair) for pair in sc.factors(kind)]
    pairs.append(cc.linear(cc.x(3),cc.x(4)))
    if cc.plus(*(cc.pm(f,g) for f,g in pairs))!=cc.plus(*(cc.pp(cc.x(i),6) for i in range(6))):
        raise ValueError('cone factor identity')
    return cc.determinant([f for pair in pairs for f in pair])
@lru_cache(None)
def cone_seed(k,p):return evaluate(cone_poly(k,p))
def coefficient_transform(poly,p,s):
    return {tuple(e[j] for j in p):cc.scale(cc.fm(v,ROOTS[sum((e[p[i]]+1)*int(s[i]) for i in range(5))%6]),parity(p)) for e,v in poly.items()}
def plane_pair(poly,plane,degree):
    acc=cc.Z
    for e,z in poly.items():
        other=plane.get(tuple(4-x for x in e))
        if other is not None:acc=cc.add(acc,cc.fm(z,other))
    if any(acc[1:]):raise ValueError('irrational plane pairing')
    q=Fraction(degree,6)-Fraction(acc[0],6**7)
    if q.denominator!=1:raise ValueError('nonintegral plane pairing')
    return int(q)
def degree(k):
    return {'linear':1,'aoki-shioda':6,'type3':12,**dict(zip(contact.KINDS,contact.DEG)),**dict(zip(cubic.KINDS,(6,12)))}[k]
def lift(v):
    return v[((G[:,:3]+1)%6)@P3]*np.take([1,-1,0,0,0,0],(G[:,3]-G[:,4])%6)
def word_action(v,word):
    # Compose pullbacks on all six homogeneous labels, without zero-sum
    # extension of a truncated affine row or Action's lookup tables.
    a=np.column_stack((G,np.zeros(len(G),dtype=np.int64)))
    sign=1
    for j in reversed(word):
        if j<5:a[:,j]+=1
        elif j<10:
            k=j-5;a[:,[k,k+1]]=a[:,[k+1,k]];sign=-sign
        else:raise ValueError('generator')
    return sign*v[((a[:,:5]-a[:,5:])%6)@P6]
def elimination(exe,mat,p):
    b=np.ascontiguousarray(mat%p,dtype=np.uint8)
    inp=f'{b.shape[0]} {b.shape[1]} {p}\n'.encode()+b.tobytes()
    lines=subprocess.check_output([str(exe)],input=inp).decode().splitlines()
    r,d=map(int,lines[0].split()); rows=list(map(int,lines[1].split()));cols=list(map(int,lines[2].split()))
    if len(rows)!=r or len(cols)!=r or len(set(rows))!=r or len(set(cols))!=r or not 0<d<p:raise ValueError('rank receipt')
    return {'rank':r,'ordered_minor_det':d,'rows':rows,'columns':cols,'matrix_mod_p_sha256':hashlib.sha256(b.tobytes()).hexdigest()}
def run(w,known=None):
    def get(n):return json.loads((w/(n+'.json')).read_bytes())
    relation=get('divisor-compact-relation'); direct=get('direct-cone-relation'); cert=get('cone-completion')
    v=np.array(cert['surface_periods'],dtype=np.int64)
    if sha(v)!=cert['surface_period_sha256']:raise ValueError('surface hash')
    basis=get('translate-basis-certificate'); pg=basis['groups'][0]
    plane=coefficient_transform(residue_seed(pg['family']),tuple(pg['permutation']),shift(pg['translate_indices'][0]))
    total=np.zeros(7776,dtype=np.int64); plane_total=relation['hyperplane_coefficient']
    controls=[]
    for i,t in enumerate(relation['terms']):
        k=t['kind'];p=tuple(t['permutation']);s=np.array(t['shift'])
        # The geometric phase is on the first three embedded coordinates.
        row=cone_seed(k,p)[((G-np.r_[s,0,0])%6)@P6]
        expected=lift(transform(sc.periods(k),H,p,-s))
        if not np.array_equal(row,expected) or sha(row)!=direct['term_controls'][i]['period_sha256']:raise ValueError(f'cone control {i}')
        total+=t['coefficient']*t['sign']*row
        pair=plane_pair(coefficient_transform(cone_poly(k,p),tuple(range(6)),-np.r_[s,0,0]),plane,1 if k=='line' else 6)
        if pair!=direct['term_controls'][i]['plane_pairing']:raise ValueError('cone plane pairing')
        plane_total+=t['coefficient']*t['sign']*pair
        controls.append(sha(row))
    c=lift(v)
    if not np.array_equal(total,3*c) or sha(total)!=direct['numerator_period_sha256'] or sha(c)!=direct['cone_period_sha256']:raise ValueError('relation')
    if plane_total!=direct['numerator_plane_pairing'] or plane_total!=3*direct['cone_plane_pairing']:raise ValueError('plane relation')
    # Rebuild affine columns of every actual pre-cone cycle from the
    # original compact descriptors; h^2 has zero primitive row.
    records=[(g['family'],tuple(g['permutation']),t) for g in basis['groups'] for t in g['translate_indices']]
    def make(k,p,t):
        g=shift(t); r=transform(seed(k),A,p,g)
        return np.r_[r,plane_pair(coefficient_transform(residue_seed(k),p,g),plane,degree(k))]
    rows=[make(k,p,t) for k,p,t in records]
    rows.append(np.r_[np.zeros(3125,dtype=np.int64),1])
    for file in ('orbit-enlargement','orbit-closure-3','new-family-search','contact-conic-search'):
        r=get(file)
        for d in r.get('added_cycles',r.get('additional_rows',[])):
            row=make(d['family'],tuple(d['permutation']),d['translate_index'])
            if sha(row)!=d['row_sha256']:raise ValueError('descriptor row hash')
            rows.append(row)
    reconstructed=np.array(rows,dtype=np.int64)
    if sha(reconstructed)!=cert['known_matrix_sha256']:raise ValueError('reconstructed complete matrix hash')
    base=reconstructed[:,:-1]
    if known is not None:
        if sha(known)!=cert['known_matrix_sha256'] or not np.array_equal(reconstructed,known):raise ValueError('base matrix mismatch')
    ca=c[A@P6]
    if sha(ca)!=cert['cone_period_sha256']:raise ValueError('affine cone hash')
    orbit=np.array([word_action(c,word)[A@P6] for word in cert['independent_orbit_words']],dtype=np.int64)
    full=np.vstack([base,orbit])
    with tempfile.TemporaryDirectory(prefix='wst-fourfold-') as tmp:
        exe=Path(tmp)/'rank'
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('fourfold_rank_replay.cpp')),'-o',str(exe)],check=True)
        results={f'{name}_mod{p}':elimination(exe,m,p) for name,m,p in [('base',base,2),('base',base,3),('full',full,3)]}
        if [r['rank'] for r in results.values()]!=[1751,1706,1751]:raise ValueError('rank mismatch')
        # Re-run the selected full minor directly; no row/column index ambiguity.
        r=results['full_mod3'];minor=full[np.ix_(r['rows'],r['columns'])]
        check=elimination(exe,minor,3)
        if check['rank']!=r['rank'] or check['ordered_minor_det']!=r['ordered_minor_det']:raise ValueError('minor replay')
    return {'schema':'wst-hodge-fourfold-cold-replay/v1','scope':'Shared exact residue factors, determinant and normalization; independent tensor evaluation, label composition and ordinary byte elimination. Primitive columns plus independent h^2 row give full rank. Geometric comparison remains a classical obligation.','term_controls':controls,'entrywise_comparisons':54*7776,'numerator_sha256':sha(total),'cone_sha256':sha(c),'base_full_sha256':sha(reconstructed),'base_full_shape':list(reconstructed.shape),'base_shape':list(base.shape),'numerator_plane_pairing':plane_total,'cone_plane_pairing':plane_total//3,'base_primitive_sha256':sha(base),'orbit_sha256':sha(orbit),'orbit_words':len(orbit),'full_primitive_sha256':sha(full),'results':results,'full_rank_with_hyperplane':1752,'minor_replayed':True}
if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('witnesses',type=Path);ap.add_argument('output',type=Path);ap.add_argument('--known',type=Path)
    args=ap.parse_args();out=run(args.witnesses,np.load(args.known,allow_pickle=False) if args.known else None)
    args.output.write_text(json.dumps(out,sort_keys=True,separators=(',',':'))+'\n')
    print({k:v for k,v in out.items() if k not in ('term_controls','results')});print({k:(v['rank'],v['ordered_minor_det']) for k,v in out['results'].items()})
