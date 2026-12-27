"""Explicit ground-field translate combinations and block-separation replay.

No rank inference over an extension field is needed. Actual translated
cycle profiles are still interpreted via the classical residue/Pham bridge.
The packed rank proof and full geometric Lean proof are separate gates.
"""
import hashlib,json,subprocess
from pathlib import Path
from itertools import product
import numpy as np
from bind_signed_profiles import independent_rows, P6, AI, sha
from tame_block_rank import project, ground_rank, F4_MUL

ROOT4=np.array([1,2,3],dtype=np.uint8)
TRACE4=np.array([0,0,1,1],dtype=np.uint8)
DUAL4=(3,1)
BASIS4=(1,2)
def digest(a):return hashlib.sha256(np.asarray(a,dtype=np.uint8).tobytes()).hexdigest()

def grid(q):
    return np.array(list(product(range(q),repeat=5)),dtype=np.int64)
def index(q):
    return np.array([q**i for i in range(4,-1,-1)],dtype=np.int64)
def trace_kernel(a,t,p,dual=None):
    # We sum actual pullbacks v(g+p*u) with coefficient chi_a(-u).
    q=6//p;ph=(-t@np.asarray(a))%q
    if p==2:
        z=ROOT4[ph]
        return TRACE4[F4_MUL[dual,z]] if dual is not None else z
    return (((-1)**ph%p)*pow(q**5,-1,p)%p).astype(np.uint8)
def construct_ground(full,records,p):
    q=6//p;t,w=grid(q),grid(p);Pq=index(q)
    labels=((q*w[:,None,:]+p*t[None,:,:])%6)@P6
    # Matrix multiplication implements the literal sum over translates;
    # shift index u=j-t yields v(w,j) and coefficient c(u).
    shift=((t[None,:,:]-t[:,None,:])%q)@Pq
    blocks=[];rows=[];convolutions=[]
    for c in records:
        selected=full[np.asarray(c["rows"])[:,None,None],labels[None,:,:]]%p
        selected=selected.astype(np.uint8)
        paired=p==2 and len(c["orbit"])==2
        ds=DUAL4 if paired else (None,)
        vals=[];kernels=[]
        for d in ds:
            coeff=trace_kernel(c["character"],t,p,d)
            if np.any(coeff>=p):raise ValueError("non-ground translate coefficient")
            matrix=coeff[shift]
            z=(selected@matrix.T)%p # uint8 safe: 243 terms of <=1 or 32 of <=4
            vals.append(z);kernels.append(coeff)
        # Published matrix order: source row r then trace-dual index i.
        combined=np.stack(vals,axis=1).reshape((-1,len(w),len(t)))
        out=np.empty((len(combined),7776),dtype=np.uint8)
        out[:,labels.ravel()]=combined.reshape((len(combined),-1))
        rows.append(out)
        blocks.append({"character":c["character"],"rows":c["rows"],"duals":list(ds),
             "ground_dimension":len(out),"coefficient_sha256":[digest(x) for x in kernels],
             "nonzero_translate_terms":len(c["rows"])*sum(int(np.count_nonzero(x)) for x in kernels),
             "profile_sha256":digest(out)})
    return np.concatenate(rows,axis=0),blocks

def assemble(full,records,p):
    actual,blocks=construct_ground(full,records,p)
    if len(actual)!=1751:raise ValueError("ground dimension")
    # These combinations must satisfy all five norm relations too.
    a=actual.reshape((-1,6,6,6,6,6))
    for axis in range(1,6):
        if np.any(a.sum(axis=axis,dtype=np.int64)%p):raise ValueError("norm")
    f=project(actual[:,AI],p)
    q=6//p;Pq=index(q);offset=0
    evaluations=[]
    for c,b in zip(records,blocks):
        rank=c["ground_dimension"];aidx=int(np.array(c["character"])@Pq)
        z=f[:,aidx,:][:,c["columns"]]
        if p==2 and len(c["orbit"])==2:
            tests=np.empty((len(actual),2*len(c["columns"])),dtype=np.uint8)
            for j,e in enumerate(BASIS4):tests[:,j::2]=TRACE4[F4_MUL[z,e]]
        else:tests=z
        if np.any(tests>=p):raise ValueError("non-ground probe")
        if np.any(tests[:offset]) or np.any(tests[offset+rank:]):raise ValueError("cross-block probe")
        diag=tests[offset:offset+rank]
        if not np.array_equal(diag,c["ground_matrix"]):raise ValueError("published block orientation")
        n,det=ground_rank(diag,p)
        if n!=rank or det!=c["ground_determinant"]:raise ValueError("determinant")
        b["ground_matrix_sha256"]=digest(diag);b["determinant"]=det
        evaluations.append(tests)
        offset+=rank
    B=np.column_stack(evaluations)
    if B.shape!=(1751,1751):raise ValueError("dimension")
    diag_entries=sum(x["ground_dimension"]**2 for x in records)
    return {"prime":p,"rows":len(actual),"profile_entries":int(actual.size),"profile_sha256":digest(actual),
        "ground_probe_shape":list(B.shape),"ground_probe_sha256":digest(B),"ground_diagonal_entries":diag_entries,
        "off_diagonal_zero_entries":int(B.size)-diag_entries,"probe_entries":int(B.size),
        "nonzero_translate_terms":sum(x["nonzero_translate_terms"] for x in blocks),
        "blocks":blocks,"rank":offset}
def run(w,js,geo,tame):
    prof=json.loads(subprocess.check_output(["node",str(js),str(w/"divisor-equation-target.json")]))
    full,plane,_,_=independent_rows(w,prof,geo)
    if sha(np.column_stack((full[:,AI],plane)))!=tame["raw_matrix_sha256"]:raise ValueError("source")
    if np.any(full[1751]) or plane[1751]!=1:raise ValueError("ambient h²")
    out={"schema":"wst-hodge-tame-ground-direct-sum/v1","source_sha256":sha(full),
        "source_matrix_sha256":tame["source_matrix_sha256"],"scope":"Literal ground-field translate combinations, full block-separated evaluation and exact ranks. Classical period and actual cycle comparison remain premises; not a kernel qualification.",
        "primes":{str(p):assemble(full,tame["primes"][str(p)]["components"],p) for p in (2,3)},
        "ambient_h2":{"source_row":1751,"primitive_zero":True,"reference_plane":1},"full_rank":1752}
    return out
if __name__=="__main__":
    import sys
    w,js,geo,tame,out=map(Path,sys.argv[1:])
    d=run(w,js,json.loads(geo.read_bytes()),json.loads(tame.read_bytes()))
    out.write_text(json.dumps(d,sort_keys=True,separators=(",",":"))+"\n")
    print({p:{k:v for k,v in x.items() if k!="blocks"} for p,x in d["primes"].items()})
