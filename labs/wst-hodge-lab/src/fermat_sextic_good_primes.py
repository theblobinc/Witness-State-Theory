"""Exact all-good-prime certificate independent of initial discriminant.

Use one actual cycle from each of the 125 translate-basis groups.
Evaluate full period profiles via the existing exact geometric residue
evaluator. Recompute the Fourier transform independently in Z[z]/(z²-z+1);
a coefficient with norm supported on {2,3} is a unit over Z[1/6,z].
Diagonal translates then give pure Hodge characters over that ring.
This verifies arithmetic, not the classical geometric comparison.
"""
from itertools import product
from pathlib import Path
from collections import Counter
import hashlib,json
import numpy as np
from fourfold_cold_replay import G, P6, A, seed, shift, transform, sha

# Coefficients of z^j in (1,z), z²=z-1; generate by recurrence.
def powers():
    a,b=1,0;rows=[]
    for _ in range(6):
        rows.append((a,b));a,b=-b,a+b
    if (a,b)!=(1,0):raise ValueError("root order")
    return np.array(rows,dtype=np.int64)
ROOT=powers()

def dft(rows):
    """Unnormalized five-axis DFT over the actual integer quadratic ring."""
    rows=np.asarray(rows,dtype=np.int64)
    if rows.ndim!=2 or rows.shape[1]!=7776:raise ValueError("full profile")
    bound=int(np.max(np.abs(rows)))*12**5
    if 3*bound*bound>=2**63:raise OverflowError("Fourier ring bound")
    phases=(-np.arange(6)[:,None]*np.arange(6)[None,:])%6
    P,Q=ROOT[phases,0],ROOT[phases,1]
    x=rows.reshape((-1,6,6,6,6,6));y=np.zeros_like(x)
    for k in range(1,6):
        X=np.moveaxis(x,k,-1);Y=np.moveaxis(y,k,-1)
        # (a+bz)(c+dz)=(ac-bd)+(ad+bc+bd)z.
        Z=X@P.T-Y@Q.T;W=X@Q.T+Y@P.T+Y@Q.T
        x=np.moveaxis(Z,-1,k);y=np.moveaxis(W,-1,k)
    return x.reshape((-1,7776)),y.reshape((-1,7776))

def multiply(x,y,c,d):
    return x*c-y*d, x*d+y*c+y*d

def projection(row,a):
    """Unnormalized character projector as literal sums of translates."""
    x=row.reshape((6,)*5);y=np.zeros_like(x)
    for k in range(5):
        X=np.zeros_like(x);Y=np.zeros_like(y)
        for t in range(6):
            c,d=ROOT[(-a[k]*t)%6]
            v,w=multiply(np.roll(x,-t,axis=k),np.roll(y,-t,axis=k),c,d)
            X+=v;Y+=w
        x,y=X,Y
    return x.ravel(),y.ravel()

def orthogonality_check():
    for i,j in product(range(6),repeat=2):
        total=ROOT[((i-j)*np.arange(6))%6].sum(axis=0)
        if tuple(total)!=(6 if i==j else 0,0):raise ValueError("orthogonality")

def annihilator_projection_check(row,a,coefficient,r,s,M):
    x,y=projection(row,a)
    c,d=coefficient
    # Multiply by the algebraic conjugate and the exact norm quotient.
    factor=M//(2**r*3**s)
    if int(max(np.max(np.abs(x)),np.max(np.abs(y))))*max(abs(c+d),abs(d))*3*factor>=2**63:
        raise OverflowError("orbit projection")
    X,Y=multiply(x,y,c+d,-d)
    X*=factor;Y*=factor
    target=M*ROOT[(G@np.array(a[:5],dtype=np.int64))%6]
    if not np.array_equal(X,target[:,0]) or not np.array_equal(Y,target[:,1]):
        raise ValueError("constructive orbit projection")

def norm_factor(n):
    if n<=0:raise ValueError("nonpositive norm")
    a=b=0
    while n%2==0:n//=2;a+=1
    while n%3==0:n//=3;b+=1
    return a,b,n

def direct_coefficient(row,a):
    # A separate one-shot sum, no axis transform.
    phase=(-G@np.array(a[:5],dtype=np.int64))%6
    return tuple(int(z) for z in row@ROOT[phase])

def classify():
    return sorted(a for a in product(range(1,6),repeat=6) if sum(a)==18)

def run(w):
    raw=(Path(w)/"translate-basis-certificate.json").read_bytes()
    basis=json.loads(raw)
    rows=[];descriptors=[];idx=0
    for group in basis["groups"]:
        if not group["translate_indices"]:raise ValueError("empty group")
        family=group["family"];p=tuple(group["permutation"]);t=group["translate_indices"][0]
        v=transform(seed(family),G,p,shift(t))
        rows.append(v);descriptors.append({"row_index":idx,"family":family,"permutation":list(p),"translate_index":t})
        idx+=len(group["translate_indices"])
    rows=np.array(rows,dtype=np.int64)
    if len(rows)!=125 or idx!=1751:raise ValueError("initial basis group count")
    x,y=dft(rows)
    H=classify();hix=np.array([np.array(a[:5])@P6 for a in H])
    if len(H)!=1751 or len(set(hix))!=1751:raise ValueError("character census")
    outside=np.ones(7776,dtype=bool);outside[hix]=False
    if np.any(x[:,outside]) or np.any(y[:,outside]):raise ValueError("non-Hodge support")
    norms=x[:,hix]**2+x[:,hix]*y[:,hix]+y[:,hix]**2
    results=[];hist=Counter();good=set();orthogonality_check()
    for k,a in enumerate(H):
        # Select the first group with nonzero norm supported on the bad primes.
        for i,n in enumerate(norms[:,k]):
            if n<=0:continue
            r,s,cofactor=norm_factor(int(n))
            if cofactor==1:break
        else:raise ValueError("no localized unit at "+str(a))
        f=(int(x[i,hix[k]]),int(y[i,hix[k]]))
        if direct_coefficient(rows[i],a)!=f:raise ValueError("independent direct sum")
        if f[0]*f[0]+f[0]*f[1]+f[1]*f[1]!=2**r*3**s:raise ValueError("norm factorization")
        good.add(i);hist[(r,s)]+=1
        results.append({"character":list(a),"representative":i,"coefficient":list(f),
                        "norm_2_exponent":r,"norm_3_exponent":s})
    # Uniform multiplier, derived from the actual integer coefficients.
    max2=max(v["norm_2_exponent"] for v in results)
    max3=max(v["norm_3_exponent"] for v in results)
    M=2**max2*3**max3
    for v in results:
        annihilator_projection_check(rows[v["representative"]],v["character"],
            v["coefficient"],v["norm_2_exponent"],v["norm_3_exponent"],M)
    # Every chosen representative lies in the existing actual-cycle set.
    return {"schema":"wst-hodge-sextic-good-prime-fourier/v1",
            "basis_certificate_sha256":hashlib.sha256(raw).hexdigest(),
            "representatives":descriptors,"profile_sha256":sha(rows),
            "fourier_real_sha256":sha(x),"fourier_root_sha256":sha(y),
            "primitive_hodge_count":len(H),"group_count":len(rows),
            "representatives_used":len(good),"all_non_hodge_entries_zero":True,
            "non_hodge_coefficients_checked":len(rows)*int(outside.sum()),
            "direct_sums_checked":len(results),"direct_terms_checked":len(results)*7776,
            "uniform_norm_multiplier":M,"annihilator_2_exponent":max2+5,"annihilator_3_exponent":max3+5,
            "uniform_annihilator":M*7776,"one_axis_orthogonality_checks":36,
            "constructive_orbit_projection_pairs_checked":len(results)*7776,
            "norm_exponent_histogram":[[r,s,c] for (r,s),c in sorted(hist.items())],
            "character_witnesses":results,
            "scope":"All good primes via localized diagonal orbit and faithful scalar extension; no discriminant input. Classical period/Hodge comparison and actual algebraic diagonal translates remain premises."}
if __name__=="__main__":
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(",",":"))+"\n")
    print({k:v for k,v in r.items() if k not in ("representatives","character_witnesses")})
