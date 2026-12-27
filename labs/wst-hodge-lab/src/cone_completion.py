"""Single-divisor cone certificate for the remaining Fermat sextic quotient."""
from collections import deque
from fractions import Fraction
from itertools import product
from pathlib import Path
import json
import numpy as np
from shioda_surface import lattice,line,push,G3,G5,AFF5,hodge
from surface_curves import periods
from orbit_saturation import Rank,sha
from orbit_closure import Action,G
from independent_rank import rank_mod3

Z=np.array([[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1]],dtype=np.int64)
D=np.array([1,-1,0,0,0,0],dtype=np.int64)

def mul(x,y):
    a,b=map(int,x);c,d=map(int,y)
    return (a*c-b*d,a*d+b*c+b*d)

def fourier(v,g,a):
    return tuple(map(int,v@Z[-g@np.array(a[:-1])%6]))

def support(v,n):
    g=G3 if n==2 else G5
    out=[]
    for b in product(range(6),repeat=n+1):
        a=b+((-sum(b))%6,)
        if fourier(v,g,a)!=(0,0):out.append(a)
    return out

def pairing(v,w,n):
    g=G3 if n==2 else G5;out=[Fraction(0),Fraction(0)]
    for a in hodge(n):
        den=(1,0)
        for z in a:den=mul(den,np.array([1,0])-Z[z])
        if den[1] or not den[0]:raise ValueError("nonrational pairing denominator")
        u=fourier(v,g,a);t=fourier(w,g,tuple((-x)%6 for x in a))
        x=mul(u,t)
        for j in range(2):out[j]+=Fraction((-1)**(n*(n+1)//2)*x[j],len(g)*den[0])
    if out[1]:raise ValueError("nonrational pairing")
    return out[0]

def cone(v):
    """Period row of projective cone: embed glue as mu^-2 z5, vertex z3=mu z4."""
    return (v[((G5[:,:3]+1)%6)@np.array([36,6,1])]*D[(G5[:,3]-G5[:,4])%6]).reshape((6,)*5)

def run(known,cert):
    if sha(known)!=cert["enlarged_matrix_sha256"]:raise ValueError("source matrix")
    m,meta=lattice();v=m[53]
    s=support(v,2)
    if not set(s)<=set(hodge(2)):raise ValueError("not surface Hodge")
    norms={k:str(pairing(periods(k),periods(k),2)) for k in ("line","aoki","diagonal","weighted")}
    if norms!={"line":"-25/6","aoki":"-12","diagonal":"-12","weighted":"-12"}:raise ValueError("surface geometric norm")
    square=pairing(v,v,2);ell=pairing(v,line(),2)
    # A degree-one line supplements the primitive integral generators;
    # an integral pairing with it means degree zero is allowed.
    if square!=-234 or ell!=-2:raise ValueError("target norm or plane comparison")
    c=cone(v)
    if not np.array_equal(c,-push(v,line())):raise ValueError("cone/transfer mismatch")
    primitive_square=pairing(c.ravel(),c.ravel(),4)
    if primitive_square!=1170:raise ValueError("cone norm")
    a=Action();r=Rank(3,3125)
    for row in known:r.add(row[:-1])
    initial=r.rank+1;z=c[AFF5].ravel()
    if initial!=1707 or not r.add(z) or not np.array_equal(a.extend(z),c.ravel()):raise ValueError("initial rank")
    q=deque([(z,[])]);words=[[]];rows=[z]
    while q:
        w,word=q.popleft();ext=a.extend(w)
        for j,gen in enumerate(G):
            t=a.apply(ext,gen)
            if r.add(t):
                nw=word+[j];q.append((t,nw));words.append(nw);rows.append(t)
    if r.rank+1!=1752 or len(words)!=45:raise ValueError("rank incomplete")
    # Independent replay of explicit words, with separate rank engine.
    replay=[]
    for word in words:
        w=z%3
        for j in word:w=a.apply(a.extend(w),G[j])%3
        replay.append(w)
    if rank_mod3(np.vstack([known[:,:-1],*replay]))+1!=1752:raise ValueError("rank replay")
    return {"schema":"wst-hodge-single-cone-completion/v1","known_matrix_sha256":sha(known),"surface_lattice":meta,"surface_index":53,"surface_periods":v.tolist(),"surface_period_sha256":sha(v),"surface_support":[list(x) for x in s],"surface_primitive_square":str(square),"surface_line_pairing":str(ell),"surface_degree":0,"surface_curve_norm_controls":norms,"cone_period_sha256":sha(z),"cone_primitive_square":str(primitive_square),"initial_rank":initial,"final_rank":1752,"orbit_rank_gain":45,"independent_orbit_words":words,"independent_rank_replay":True,"scope":"single cone over an integral (1,1) divisor class, conditional on classical Pham/residue comparison, Lefschetz (1,1), and the cone correspondence identification in the proof note; not a Lean-qualified theorem"}
if __name__=="__main__":
    import sys
    r=run(np.load(sys.argv[1],allow_pickle=False),json.loads(Path(sys.argv[2]).read_bytes()))
    Path(sys.argv[3]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n");print({k:v for k,v in r.items() if k not in ("surface_periods","surface_support","independent_orbit_words")},flush=True)
