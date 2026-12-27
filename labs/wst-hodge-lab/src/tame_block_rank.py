"""Independent tame-projection rank certificate over F4 (p=2) and F3.

The signed source matrix is reconstructed from existing explicit cycles.
No prior pivot trace or 1752-square minor is used for rank. The genuine
geometric identification of nonlinear rows remains a classical premise.
"""
from collections import Counter
from itertools import product
from pathlib import Path
import hashlib,json
import numpy as np

# F4 = F2[w]/(w²+w+1); binary encodings 0, 1, w, 1+w.
F4_MUL=np.array([[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]],dtype=np.uint8)
F4_INV=np.array([0,1,3,2],dtype=np.uint8)
F3_MUL=np.array([[0,0,0],[0,1,2],[0,2,1]],dtype=np.uint8)
F3_INV=np.array([0,1,2],dtype=np.uint8)

def extend(rows,p):
    """Extend five-coordinate norm relations mod p, not a period evaluator."""
    a=np.asarray(rows%p,dtype=np.uint8).reshape((-1,5,5,5,5,5))
    for k in range(1,6):
        a=np.concatenate((a,(-a.sum(axis=k,keepdims=True,dtype=np.int64)%p).astype(np.uint8)),axis=k)
    return a

def project(rows,p):
    """CRT g=q*w+p*t in each coordinate; DFT only in prime-to-p t."""
    q=6//p
    # row, w0,t0,...,w4,t4 (using explicit CRT index rather than assuming order)
    ix=np.array([(q*w+p*t)%6 for w in range(p) for t in range(q)])
    a=extend(rows,p)
    for k in range(1,6):a=np.take(a,ix,axis=k)
    a=a.reshape((-1,p,q,p,q,p,q,p,q,p,q))
    a=a.transpose(0,2,4,6,8,10,1,3,5,7,9)
    # axes 1..5: tame output frequency in lexicographic order.
    for k in range(1,6):
        b=np.moveaxis(a,k,-1)
        if p==2:
            field=np.array([1,2,3],dtype=np.uint8)
            c=np.stack([np.bitwise_xor.reduce(F4_MUL[b,field[(-f*np.arange(q))%q]],axis=-1) for f in range(q)],axis=-1)
        else:
            c=np.stack([(b*np.array([1,(-1)**f%3],dtype=np.uint8)).sum(axis=-1)%3 for f in range(q)],axis=-1).astype(np.uint8)
        a=np.moveaxis(c,-1,k)
    return a.reshape((-1,q**5,p**5))

def eliminate(a,p):
    """Independent exact rectangular elimination with original row identities."""
    a=np.array(a,dtype=np.uint8,copy=True)
    ids=np.arange(len(a)); n=0;piv=[]
    mul,inv=(F4_MUL,F4_INV) if p==2 else (F3_MUL,F3_INV)
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[n:,j])
        if not len(nz):continue
        i=n+int(nz[0]);a[[n,i]]=a[[i,n]];ids[[n,i]]=ids[[i,n]]
        a[n]=mul[inv[a[n,j]],a[n]]
        z=np.flatnonzero(a[n+1:,j])+n+1
        if len(z):
            t=mul[a[z,j,None],a[n]]
            a[z]=np.bitwise_xor(a[z],t) if p==2 else ((a[z].astype(np.int16)-t)%3).astype(np.uint8)
        piv.append(j);n+=1
        if n==a.shape[0]:break
    if np.any(a[n:]):raise ValueError("rank residual")
    return [int(x) for x in ids[:n]],piv

def binary_expansion(a):
    """Matrix of F4-linear map in coefficient basis (1,w), over F2."""
    a=np.asarray(a,dtype=np.uint8)
    n,m=a.shape
    out=np.empty((2*n,2*m),dtype=np.uint8)
    out[0::2,0::2]=a&1
    out[1::2,0::2]=(a>>1)&1
    b=F4_MUL[a,2]
    out[0::2,1::2]=b&1
    out[1::2,1::2]=(b>>1)&1
    return out

def ground_rank(a,p):
    """Second elimination implementation on prime-field square matrices."""
    a=np.array(a,dtype=np.int64,copy=True);r=0;det=1
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[r:,j])
        if not len(nz):continue
        k=r+int(nz[0])
        if k!=r:a[[r,k]]=a[[k,r]];det=-det
        v=int(a[r,j]);det=det*v%p
        a[r]=a[r]*pow(v,-1,p)%p
        a[r+1:]=(a[r+1:]-a[r+1:,j,None]*a[r])%p
        r+=1
    return r,det%p if r==a.shape[0]==a.shape[1] else 0

def counts(q):
    return Counter(tuple(x%q for x in a[:5]) for a in product(range(1,6),repeat=6) if sum(a)==18)

def digest(x):
    return hashlib.sha256(np.asarray(x,dtype=np.uint8).tobytes()).hexdigest()

def run_prime(raw,p):
    q=6//p; labels=list(product(range(q),repeat=5));target=counts(q)
    data=project(raw,p)
    records=[];weighted=0;seen=set();ground_entries=0
    for ix,a in enumerate(labels):
        if a in seen:continue
        orbit=sorted({a,tuple(2*x%q for x in a)}) if p==2 else [a]
        seen.update(orbit)
        block=data[:,ix,:]
        if p==2:
            # Check entire conjugate projection, not just equal rank.
            for b in orbit:
                j=labels.index(b)
                if a!=b and not np.array_equal(data[:,j,:],F4_MUL[block,block]):raise ValueError("Frobenius")
        r,c=eliminate(block,p)
        if len(r)!=target[a] or any(target[b]!=len(r) for b in orbit):
            raise ValueError(("component rank",p,a,len(r),target[a]))
        minor=block[np.ix_(r,c)]
        if p==2 and len(orbit)==1:
            if np.any(block>1):raise ValueError("non-ground trivial component")
            ground=minor
        elif p==2:ground=binary_expansion(minor)
        else:ground=minor
        rank,det=ground_rank(ground,p)
        if rank!=len(ground) or det==0:raise ValueError("noninvertible block")
        ground_entries+=int(ground.size)
        weighted+=len(r)*len(orbit)
        records.append({"character":list(a),"orbit":[list(b) for b in orbit],
                        "rank":len(r),"ground_dimension":len(ground),"ground_determinant":det,
                        "rows":r,"columns":c,"minor_sha256":digest(minor),
                        "ground_matrix_sha256":digest(ground),"ground_matrix":ground.tolist()})
    if weighted!=1751:raise ValueError("primitive rank")
    return {"prime":p,"component_count":len(records),"weighted_rank":weighted,
            "rank_counts":dict(Counter(x["rank"] for x in records)),
            "ground_entries":ground_entries,"max_ground_dimension":max(x["ground_dimension"] for x in records),
            "projected_matrix_sha256":digest(data),"components":records}

def run(w):
    from explicit_spanning_replay import reconstruct
    from pham_integral_basis import sha
    _,raw,_=reconstruct(w)
    basis=json.loads((w/"pham-integral-basis.json").read_bytes())
    full=np.column_stack((raw[:,basis["free_indices"]],raw[:,-1]))
    if sha(full)!=basis["full_matrix_sha256"]:raise ValueError("signed source binding")
    # h² has zero primitive periods and reference-plane intersection 1.
    if not np.array_equal(raw[1751],np.r_[np.zeros(3125,dtype=np.int64),1]):raise ValueError("ambient correction")
    results={str(p):run_prime(raw[:,:-1],p) for p in (2,3)}
    return {"schema":"wst-hodge-tame-block-rank/v1","source_matrix_sha256":sha(full),
            "source_matrix_shape":list(full.shape),"raw_matrix_sha256":sha(raw),
            "ambient_h2_row":1751,"primitive_rank":1751,"full_rank_with_h2":1752,"primes":results,
            "scope":"Exact independent tame-character block rank of projected explicit-cycle profiles; uses actual-cycle translate invariance and classical comparison conditionally. Ground matrices are not kernel-qualified or geometrically source-bound in Lean."}
if __name__=="__main__":
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,separators=(",",":"),sort_keys=True)+"\n")
    for p,x in r["primes"].items():print(p,{k:v for k,v in x.items() if k!="components"},flush=True)
