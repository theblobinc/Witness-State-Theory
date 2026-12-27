def rref(rows,p):
    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []
    if not rows: return [],[]
    nc=len(rows[0]); piv=[]; r=0
    for c in range(nc):
        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)
        if pivrow is None: continue
        rows[r],rows[pivrow]=rows[pivrow],rows[r]
        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]
        for i in range(len(rows)):
            if i!=r and rows[i][c]%p:
                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]
        piv.append(c); r+=1
        if r==len(rows): break
    return rows,piv
def rank(rows,p): return len(rref(rows,p)[1])
def nullbasis(rows,nc,p):
    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]
    for f in free:
        v=[0]*nc; v[f]=1
        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p
        basis.append(v)
    return basis
def comm(A,B,p):
    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]
def flat(M): return [x for row in M for x in row]
def coords(vec,basis,p):
    n=len(basis); d=len(vec)
    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]
    rr,piv=rref(aug,p); assert piv==list(range(n))
    return [rr[i][n] for i in range(n)]
def struct(basis,p):
    n=len(basis); bf=[flat(b) for b in basis]
    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]
def bracket_vec(C,u,v,p):
    n=len(C); out=[0]*n
    for i in range(n):
        if u[i]%p==0: continue
        for j in range(n):
            if v[j]%p==0: continue
            for k in range(n):
                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p
    return out
def span_basis(vecs,n,p):
    if not vecs: return []
    rr,piv=rref([list(v) for v in vecs],p)
    return rr[:len(piv)]
def bracket_subspace(C,U,V,p):
    if not U or not V: return []
    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)
def series(C,p,kind):
    n=len(C)
    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    cur=ident; dims=[n]
    for _ in range(2*n+2):
        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)
        dims.append(len(nxt))
        if len(nxt)==0: break
        if len(nxt)==len(cur):
            joined=span_basis(nxt+cur,n,p)
            if len(joined)==len(cur): break
        cur=nxt
    return dims
def centre_basis(C,p):
    n=len(C); rows=[]
    for i in range(n):
        for k in range(n):
            rows.append([C[j][i][k] for j in range(n)])
    return nullbasis(rows,n,p)
def derived_basis(C,p):
    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    return bracket_subspace(C,ident,ident,p)
def quotient_struct(C,Ibasis,p):
    # structure constants of L/I; Ibasis = RREF-able subspace basis rows
    n=len(C)
    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])
    free=[c for c in range(n) if c not in piv]
    def qmap(v):
        w=list(v)
        for i,pc in enumerate(piv):
            if w[pc]%p:
                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]
        return [w[f]%p for f in free]
    def lift(a):
        v=[0]*n
        for idx,f in enumerate(free): v[f]=a[idx]
        return v
    m=len(free)
    Cq=[]
    for a in range(m):
        row=[]
        for b in range(m):
            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))
        Cq.append(row)
    return Cq
def analyse(basis,p):
    C=struct(basis,p)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}
    for name,Ib in (("quot_centre",Z),("quot_derived",D)):
        Cq=quotient_struct(C,Ib,p)
        out[name]={"dim":len(Cq),
                   "derived_series":series(Cq,p,"derived") if Cq else [0],
                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}
        out[name]["solvable"]=out[name]["derived_series"][-1]==0
        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0
    return out
def E(n,i,j):
    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M
def mat(n,entries):
    M=[[0]*n for _ in range(n)]
    for (i,j),v in entries.items(): M[i][j]=v
    return M
SL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]
SL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]
HEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]
AB3=[E(3,0,0),E(3,1,1),E(3,2,2)]
AFF2=[mat(2,{(0,0):1}),E(2,0,1)]
BOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]
ALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}

def centroid_basis(C,p):
    n=len(C)
    # unknown Phi[a][b] = coeff of e_a in phi(e_b)  (column b)
    # conditions for all i,j: phi([e_i,e_j]) = [phi(e_i),e_j]
    # LHS_k = sum_t C[i][j][t]*Phi[k][t]
    # RHS_k = sum_a Phi[a][i]*C[a][j][k]
    # second equality [phi(e_i),e_j]=[e_i,phi(e_j)] is implied by first + alternation? Keep both sets.
    rows=[]
    N=n*n
    def idx(a,b): return a*n+b  # Phi[a][b]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r=[0]*N
                for t in range(n):
                    if C[i][j][t]%p: r[idx(k,t)]=(r[idx(k,t)]+C[i][j][t])%p
                for a in range(n):
                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]-C[a][j][k])%p
                rows.append(r)
                r2=[0]*N
                for t in range(n):
                    if C[i][j][t]%p: r2[idx(k,t)]=(r2[idx(k,t)]+C[i][j][t])%p
                for a in range(n):
                    if C[i][a][k]%p: r2[idx(a,j)]=(r2[idx(a,j)]-C[i][a][k])%p
                rows.append(r2)
    basis=nullbasis(rows,N,p)
    mats=[]
    for v in basis:
        M=[[v[idx(a,b)] for b in range(n)] for a in range(n)]  # M[a][b]=Phi[a][b], phi(e_b)=col b
        mats.append(M)
    return mats

def analyse_centroid(basis,p):
    C=struct(basis,p)
    mats=centroid_basis(C,p)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    n=len(C)
    # centroid commutative? check pairwise comm of basis mats
    commutes=all(comm(A,B,p)==[[0]*n for _ in range(n)] for A in mats for B in mats)
    # scalars present: identity in span?
    flatm=[flat(M) for M in mats]
    ident=flat([[1 if i==j else 0 for j in range(n)] for i in range(n)])
    has_scalar = len(span_basis(flatm+[ident],n*n,p))==len(flatm) if flatm else False
    # centroid preserves centre? phi(Z) subset Z: for each basis mat, each centre vec z, phi(z) in centre span
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(n))%p for a in range(n)]
    preserves=True
    for M in mats:
        for z in Z:
            w=apply(M,z)
            if len(span_basis(Z+[w],n,p))!=len(Z): preserves=False
    return {"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"centroid_dim":len(mats),
            "centroid_is_scalars": len(mats)==1, "centroid_commutative": commutes,
            "centroid_has_scalars": has_scalar, "centroid_preserves_centre": preserves}

def der_mats(C,p):
    n=len(C); N=n*n
    def idx(a,b): return a*n+b
    rows=[]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r=[0]*N
                for t in range(n):
                    if C[i][j][t]%p: r[idx(k,t)]=(r[idx(k,t)]+C[i][j][t])%p
                for a in range(n):
                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]-C[a][j][k])%p
                    if C[i][a][k]%p: r[idx(a,j)]=(r[idx(a,j)]-C[i][a][k])%p
                rows.append(r)
    basis=nullbasis(rows,N,p)
    return [[[v[idx(a,b)] for b in range(n)] for a in range(n)] for v in basis]

def analyse_deralg(basis,p):
    C=struct(basis,p)
    n=len(C)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    mats=der_mats(C,p)
    d=len(mats)
    if d==0:
        return {"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":0,
                "der_centre_dim":0,"der_derived_dim":0,"der_series":[0],"der_lcs":[0],
                "der_solvable":True,"der_nilpotent":True,"complete":len(Z)==0}
    bf=[flat(M) for M in mats]
    # structure constants of Der(L) in its basis
    Cd=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        Cd.append(row)
    Zd=centre_basis(Cd,p); Dd=derived_basis(Cd,p)
    ds=series(Cd,p,"derived"); ls=series(Cd,p,"lower")
    return {"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":d,
            "der_centre_dim":len(Zd),"der_derived_dim":len(Dd),
            "der_series":ds,"der_lcs":ls,
            "der_solvable":ds[-1]==0,"der_nilpotent":ls[-1]==0,
            "complete":len(Z)==0 and len(Zd)==0}

def centroid_basis(C,p):
    n=len(C)
    # unknown Phi[a][b] = coeff of e_a in phi(e_b)  (column b)
    # conditions for all i,j: phi([e_i,e_j]) = [phi(e_i),e_j]
    # LHS_k = sum_t C[i][j][t]*Phi[k][t]
    # RHS_k = sum_a Phi[a][i]*C[a][j][k]
    # second equality [phi(e_i),e_j]=[e_i,phi(e_j)] is implied by first + alternation? Keep both sets.
    rows=[]
    N=n*n
    def idx(a,b): return a*n+b  # Phi[a][b]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r=[0]*N
                for t in range(n):
                    if C[i][j][t]%p: r[idx(k,t)]=(r[idx(k,t)]+C[i][j][t])%p
                for a in range(n):
                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]-C[a][j][k])%p
                rows.append(r)
                r2=[0]*N
                for t in range(n):
                    if C[i][j][t]%p: r2[idx(k,t)]=(r2[idx(k,t)]+C[i][j][t])%p
                for a in range(n):
                    if C[i][a][k]%p: r2[idx(a,j)]=(r2[idx(a,j)]-C[i][a][k])%p
                rows.append(r2)
    basis=nullbasis(rows,N,p)
    mats=[]
    for v in basis:
        M=[[v[idx(a,b)] for b in range(n)] for a in range(n)]  # M[a][b]=Phi[a][b], phi(e_b)=col b
        mats.append(M)
    return mats

def analyse_centroid(basis,p):
    C=struct(basis,p)
    mats=centroid_basis(C,p)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    n=len(C)
    # centroid commutative? check pairwise comm of basis mats
    commutes=all(comm(A,B,p)==[[0]*n for _ in range(n)] for A in mats for B in mats)
    # scalars present: identity in span?
    flatm=[flat(M) for M in mats]
    ident=flat([[1 if i==j else 0 for j in range(n)] for i in range(n)])
    has_scalar = len(span_basis(flatm+[ident],n*n,p))==len(flatm) if flatm else False
    # centroid preserves centre? phi(Z) subset Z: for each basis mat, each centre vec z, phi(z) in centre span
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(n))%p for a in range(n)]
    preserves=True
    for M in mats:
        for z in Z:
            w=apply(M,z)
            if len(span_basis(Z+[w],n,p))!=len(Z): preserves=False
    return {"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"centroid_dim":len(mats),
            "centroid_is_scalars": len(mats)==1, "centroid_commutative": commutes,
            "centroid_has_scalars": has_scalar, "centroid_preserves_centre": preserves}

def analyse_dercentroid(basis,p):
    C=struct(basis,p)
    n=len(C)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    mats=der_mats(C,p)
    d=len(mats)
    base={"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":d}
    if d==0:
        base.update({"der_centre_dim":0,"der_derived_dim":0,"dercentroid_dim":0,
                     "dercentroid_is_scalars":False,"dercentroid_commutative":True,
                     "dercentroid_has_scalars":False,"dercentroid_preserves_centre":True})
        return base
    bf=[flat(M) for M in mats]
    Cd=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        Cd.append(row)
    Zd=centre_basis(Cd,p); Dd=derived_basis(Cd,p)
    cmats=centroid_basis(Cd,p)
    commutes=all(comm(A,B,p)==[[0]*d for _ in range(d)] for A in cmats for B in cmats)
    flatm=[flat(M) for M in cmats]
    ident=flat([[1 if i==j else 0 for j in range(d)] for i in range(d)])
    has_scalar = len(span_basis(flatm+[ident],d*d,p))==len(flatm) if flatm else False
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(d))%p for a in range(d)]
    preserves=True
    for M in cmats:
        for z in Zd:
            w=apply(M,z)
            if len(span_basis(Zd+[w],d,p))!=len(Zd): preserves=False
    base.update({"der_centre_dim":len(Zd),"der_derived_dim":len(Dd),
                 "dercentroid_dim":len(cmats),
                 "dercentroid_is_scalars": len(cmats)==1,
                 "dercentroid_commutative": commutes,
                 "dercentroid_has_scalars": has_scalar,
                 "dercentroid_preserves_centre": preserves})
    return base

def analyse_der2(basis,p):
    C=struct(basis,p)
    n=len(C)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    mats=der_mats(C,p)
    d=len(mats)
    base={"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":d}
    if d==0:
        base.update({"der2_dim":0,"der2_centre_dim":0,"der2_derived_dim":0,
                     "der_centre_dim":0,"der_derived_dim":len(D)*0})
        return base
    bf=[flat(M) for M in mats]
    Cd=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        Cd.append(row)
    Zd=centre_basis(Cd,p); Dd=derived_basis(Cd,p)
    mats2=der_mats(Cd,p)
    d2=len(mats2)
    base.update({"der_centre_dim":len(Zd),"der_derived_dim":len(Dd),"der2_dim":d2})
    if d2==0:
        base.update({"der2_centre_dim":0,"der2_derived_dim":0})
        return base
    bf2=[flat(M) for M in mats2]
    Cdd=[]
    for i in range(d2):
        row=[]
        for j in range(d2):
            row.append(coords(flat(comm(mats2[i],mats2[j],p)),bf2,p))
        Cdd.append(row)
    base.update({"der2_centre_dim":len(centre_basis(Cdd,p)),
                 "der2_derived_dim":len(derived_basis(Cdd,p))})
    return base

def analyse_der2centroid(basis,p):
    C=struct(basis,p)
    n=len(C)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    mats=der_mats(C,p)
    d=len(mats)
    base={"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":d}
    if d==0:
        base.update({"der2_dim":0,"der2_centre_dim":0,"der2_derived_dim":0,
                     "der2centroid_dim":0,"der2centroid_is_scalars":False,
                     "der2centroid_commutative":True,"der2centroid_has_scalars":False,
                     "der2centroid_preserves_centre":True})
        return base
    bf=[flat(M) for M in mats]
    Cd=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        Cd.append(row)
    mats2=der_mats(Cd,p)
    d2=len(mats2)
    base.update({"der2_dim":d2})
    if d2==0:
        base.update({"der2_centre_dim":0,"der2_derived_dim":0,
                     "der2centroid_dim":0,"der2centroid_is_scalars":False,
                     "der2centroid_commutative":True,"der2centroid_has_scalars":False,
                     "der2centroid_preserves_centre":True})
        return base
    bf2=[flat(M) for M in mats2]
    Cdd=[]
    for i in range(d2):
        row=[]
        for j in range(d2):
            row.append(coords(flat(comm(mats2[i],mats2[j],p)),bf2,p))
        Cdd.append(row)
    Zdd=centre_basis(Cdd,p); Ddd=derived_basis(Cdd,p)
    base.update({"der2_centre_dim":len(Zdd),"der2_derived_dim":len(Ddd)})
    cmats=centroid_basis(Cdd,p)
    commutes=all(comm(A,B,p)==[[0]*d2 for _ in range(d2)] for A in cmats for B in cmats)
    flatm=[flat(M) for M in cmats]
    ident=flat([[1 if i==j else 0 for j in range(d2)] for i in range(d2)])
    has_scalar = len(span_basis(flatm+[ident],d2*d2,p))==len(flatm) if flatm else False
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(d2))%p for a in range(d2)]
    preserves=True
    for M in cmats:
        for z in Zdd:
            w=apply(M,z)
            if len(span_basis(Zdd+[w],d2,p))!=len(Zdd): preserves=False
    base.update({"der2centroid_dim":len(cmats),
                 "der2centroid_is_scalars": len(cmats)==1,
                 "der2centroid_commutative": commutes,
                 "der2centroid_has_scalars": has_scalar,
                 "der2centroid_preserves_centre": preserves})
    return base


def analyse_der3(basis,p):
    C=struct(basis,p)
    n=len(C)
    Z=centre_basis(C,p); D=derived_basis(C,p)
    mats=der_mats(C,p)
    d=len(mats)
    base={"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"der_dim":d}
    if d==0:
        base.update({"der2_dim":0,"der3_dim":0,"der3_centre_dim":0,"der3_derived_dim":0,
                     "der2_centre_dim":0,"der2_derived_dim":0})
        return base
    bf=[flat(M) for M in mats]
    Cd=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        Cd.append(row)
    mats2=der_mats(Cd,p)
    d2=len(mats2)
    base.update({"der2_dim":d2})
    if d2==0:
        base.update({"der2_centre_dim":0,"der2_derived_dim":0,"der3_dim":0,
                     "der3_centre_dim":0,"der3_derived_dim":0})
        return base
    bf2=[flat(M) for M in mats2]
    Cdd=[]
    for i in range(d2):
        row=[]
        for j in range(d2):
            row.append(coords(flat(comm(mats2[i],mats2[j],p)),bf2,p))
        Cdd.append(row)
    base.update({"der2_centre_dim":len(centre_basis(Cdd,p)),
                 "der2_derived_dim":len(derived_basis(Cdd,p))})
    mats3=der_mats(Cdd,p)
    d3=len(mats3)
    base.update({"der3_dim":d3})
    if d3==0:
        base.update({"der3_centre_dim":0,"der3_derived_dim":0})
        return base
    bf3=[flat(M) for M in mats3]
    Cddd=[]
    for i in range(d3):
        row=[]
        for j in range(d3):
            row.append(coords(flat(comm(mats3[i],mats3[j],p)),bf3,p))
        Cddd.append(row)
    base.update({"der3_centre_dim":len(centre_basis(Cddd,p)),
                 "der3_derived_dim":len(derived_basis(Cddd,p))})
    return base

def der_struct(mats,p):
    d=len(mats)
    if d==0: return []
    bf=[flat(M) for M in mats]
    C=[]
    for i in range(d):
        row=[]
        for j in range(d):
            row.append(coords(flat(comm(mats[i],mats[j],p)),bf,p))
        C.append(row)
    return C

def analyse_der4(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C; keys=["der","der2","der3","der4"]
    for idx,key in enumerate(keys):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            for k2 in keys[idx:]:
                base.setdefault(k2+"_dim",0)
                base[k2+"_centre_dim"]=0; base[k2+"_derived_dim"]=0
            break
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    return base

def analyse_der4centroid(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4centroid_dim"]=0; base["der4centroid_is_scalars"]=False
            base["der4centroid_commutative"]=True; base["der4centroid_has_scalars"]=False
            base["der4centroid_preserves_centre"]=True
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    d=base["der4_dim"]; Z=centre_basis(cur,p)
    cmats=centroid_basis(cur,p)
    commutes=all(comm(A,B,p)==[[0]*d for _ in range(d)] for A in cmats for B in cmats)
    flatm=[flat(M) for M in cmats]
    ident=flat([[1 if i==j else 0 for j in range(d)] for i in range(d)])
    has_scalar = len(span_basis(flatm+[ident],d*d,p))==len(flatm) if flatm else False
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(d))%p for a in range(d)]
    preserves=True
    for M in cmats:
        for z in Z:
            w=apply(M,z)
            if len(span_basis(Z+[w],d,p))!=len(Z): preserves=False
    base.update({"der4centroid_dim":len(cmats),
                 "der4centroid_is_scalars": len(cmats)==1,
                 "der4centroid_commutative": commutes,
                 "der4centroid_has_scalars": has_scalar,
                 "der4centroid_preserves_centre": preserves})
    return base


def centroid_info(C,p):
    d=len(C)
    if d==0:
        return {"dim":0,"centre_dim":0,"derived_dim":0,"centroid_dim":0,
                "centroid_is_scalars":False,"centroid_commutative":True,
                "centroid_has_scalars":False,"centroid_preserves_centre":True}
    Z=centre_basis(C,p); D=derived_basis(C,p)
    cmats=centroid_basis(C,p)
    commutes=all(comm(A,B,p)==[[0]*d for _ in range(d)] for A in cmats for B in cmats)
    flatm=[flat(M) for M in cmats]
    ident=flat([[1 if i==j else 0 for j in range(d)] for i in range(d)])
    has_scalar = len(span_basis(flatm+[ident],d*d,p))==len(flatm) if flatm else False
    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(d))%p for a in range(d)]
    preserves=True
    for M in cmats:
        for z in Z:
            w=apply(M,z)
            if len(span_basis(Z+[w],d,p))!=len(Z): preserves=False
    return {"dim":d,"centre_dim":len(Z),"derived_dim":len(D),"centroid_dim":len(cmats),
            "centroid_is_scalars": len(cmats)==1, "centroid_commutative": commutes,
            "centroid_has_scalars": has_scalar, "centroid_preserves_centre": preserves}

def analyse_der4quotcentroid(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            for q in ("qc","qd"):
                base[q]={"dim":0,"centre_dim":0,"derived_dim":0,"centroid_dim":0,
                         "centroid_is_scalars":False,"centroid_commutative":True,
                         "centroid_has_scalars":False,"centroid_preserves_centre":True}
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=centroid_info(quotient_struct(cur,Z,p),p)
    base["qd"]=centroid_info(quotient_struct(cur,D,p),p)
    return base


def proj_dim(C,p,generalized):
    d=len(C)
    if d==0:
        return 0
    nb=3 if generalized else 2
    N=nb*d*d
    def fi(a,b): return a*d+b
    def ci(a,b): return d*d+a*d+b
    def si(a,b): return (2*d*d if generalized else d*d)+a*d+b
    rows=[]
    for i in range(d):
        for j in range(d):
            for k in range(d):
                r=[0]*N
                for t in range(d):
                    if C[t][j][k]%p: r[fi(t,i)]=(r[fi(t,i)]+C[t][j][k])%p
                    if generalized:
                        if C[i][t][k]%p: r[ci(t,j)]=(r[ci(t,j)]+C[i][t][k])%p
                    else:
                        if C[i][t][k]%p: r[fi(t,j)]=(r[fi(t,j)]+C[i][t][k])%p
                    if C[i][j][t]%p: r[si(k,t)]=(r[si(k,t)]-C[i][j][t])%p
                rows.append(r)
    basis=nullbasis(rows,N,p)
    return rank([v[:d*d] for v in basis],p)

def qderiv_dim(C,p): return proj_dim(C,p,False)
def gderiv_dim(C,p): return proj_dim(C,p,True)

def analyse_der4qgderiv(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_der_dim"]=0; base["der4_qderiv_dim"]=0; base["der4_gderiv_dim"]=0
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    base["der4_der_dim"]=len(der_mats(cur,p))
    base["der4_qderiv_dim"]=qderiv_dim(cur,p)
    base["der4_gderiv_dim"]=gderiv_dim(cur,p)
    return base


import itertools as _it
def _canon(rows,n,p):
    rr,piv=rref([list(r) for r in rows],p) if rows else ([],[])
    return tuple(tuple(r) for r in rr[:len(piv)])
def _ideal_closure(C,seed,p):
    n=len(C)
    U=_canon([seed],n,p)
    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    while True:
        gens=list(U)+[bracket_vec(C,e,list(u),p) for e in ident for u in U]
        V=_canon(gens,n,p)
        if V==U: return U
        U=V
def _line_canon(v,p):
    v=[x%p for x in v]
    for x in v:
        if x:
            inv=pow(x,-1,p)
            return tuple((a*inv)%p for a in v)
    return None
def _ideal_lattice(C,p,exhaustive):
    n=len(C)
    if exhaustive:
        vecs=[list(v) for v in _it.product(range(p),repeat=n) if any(v)]
    else:
        vals=sorted({0,1,p-1})
        vecs=[list(v) for v in _it.product(vals,repeat=n) if any(v)]
    lines={}
    for v in vecs:
        lc=_line_canon(v,p)
        if lc is not None and lc not in lines: lines[lc]=v
    closures=set()
    for v in lines.values():
        closures.add(_ideal_closure(C,v,p))
    ident=tuple(tuple(1 if i==j else 0 for j in range(n)) for i in range(n))
    ideals=set(closures)|{(),ident}
    changed=True
    while changed:
        changed=False
        cur=list(ideals)
        for i in range(len(cur)):
            for j in range(i,len(cur)):
                s=_canon(list(cur[i])+list(cur[j]),n,p)
                if s not in ideals:
                    ideals.add(s); changed=True
    return ideals
def analyse_ideals_C(C,p):
    n=len(C)
    exhaustive=n<=3
    ideals=_ideal_lattice(C,p,exhaustive)
    dims=sorted(len(I) for I in ideals)
    Z=_canon(centre_basis(C,p),n,p)
    D=_canon(derived_basis(C,p),n,p)
    return {"dim":n,"n_ideals":len(ideals),"ideal_dims":dims,
            "centre_is_ideal":Z in ideals,"derived_is_ideal":D in ideals,
            "exhaustive":exhaustive}
def analyse_der4ideals(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_n_ideals"]=1; base["der4_ideal_dims"]=[0]
            base["der4_centre_is_ideal"]=True; base["der4_derived_is_ideal"]=True
            base["der4_exhaustive"]=True
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    lat=analyse_ideals_C(cur,p)
    base["der4_n_ideals"]=lat["n_ideals"]
    base["der4_ideal_dims"]=lat["ideal_dims"]
    base["der4_centre_is_ideal"]=lat["centre_is_ideal"]
    base["der4_derived_is_ideal"]=lat["derived_is_ideal"]
    base["der4_exhaustive"]=lat["exhaustive"]
    return base


def _cent_dims_C(C,p):
    n=len(C)
    dims=[]
    for i in range(n):
        rows=[[C[j][i][k] for j in range(n)] for k in range(n)]
        dims.append(len(nullbasis(rows,n,p)))
    return sorted(dims)
def analyse_der4cent(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_cent_dims"]=[]; base["der4_cent_min"]=0; base["der4_cent_max"]=0
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    cd=_cent_dims_C(cur,p)
    base["der4_cent_dims"]=cd
    base["der4_cent_min"]=min(cd) if cd else 0
    base["der4_cent_max"]=max(cd) if cd else 0
    return base


def _killing(C,p):
    n=len(C)
    ad=[[[C[i][j][k] for j in range(n)] for k in range(n)] for i in range(n)]
    B=[[sum(ad[i][a][b]*ad[j][b][a] for a in range(n) for b in range(n))%p for j in range(n)] for i in range(n)]
    r=rank([row[:] for row in B],p) if n else 0
    return B,r
def analyse_der4killing(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_killing_rank"]=0; base["der4_killing_radical_dim"]=0; base["der4_killing_B"]=[]
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    B,r=_killing(cur,p)
    base["der4_killing_rank"]=r
    base["der4_killing_radical_dim"]=base["der4_dim"]-r
    base["der4_killing_B"]=B
    return base


def _adj_ranks(C,p):
    n=len(C)
    out=[]
    for i in range(n):
        M=[[C[i][j][k] for k in range(n)] for j in range(n)]
        out.append(rank([row[:] for row in M],p) if n else 0)
    return sorted(out)
def analyse_der4adj(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_adj_ranks"]=[]; base["der4_adj_min"]=0; base["der4_adj_max"]=0; base["der4_adj_sum"]=0
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    ar=_adj_ranks(cur,p)
    base["der4_adj_ranks"]=ar
    base["der4_adj_min"]=min(ar) if ar else 0
    base["der4_adj_max"]=max(ar) if ar else 0
    base["der4_adj_sum"]=sum(ar)
    return base


def analyse_der4series(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_derived_series"]=[0]; base["der4_lower_series"]=[0]
            base["der4_solvable"]=True; base["der4_nilpotent"]=True
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    ds=series(cur,p,"derived"); ls=series(cur,p,"lower")
    base["der4_derived_series"]=ds; base["der4_lower_series"]=ls
    base["der4_solvable"]=ds[-1]==0; base["der4_nilpotent"]=ls[-1]==0
    return base


def _quot_killing_info(Cq,p):
    if not Cq:
        return {"dim":0,"killing_rank":0,"killing_radical_dim":0,"killing_B":[]}
    B,r=_killing(Cq,p)
    return {"dim":len(Cq),"killing_rank":r,"killing_radical_dim":len(Cq)-r,"killing_B":B}
def analyse_der4quotkill(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["qc"]=_quot_killing_info([],p); base["qd"]=_quot_killing_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_killing_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_killing_info(quotient_struct(cur,D,p),p)
    return base


def _quot_adj_info(Cq,p):
    if not Cq:
        return {"dim":0,"adj_ranks":[],"adj_min":0,"adj_max":0,"adj_sum":0}
    ar=_adj_ranks(Cq,p)
    return {"dim":len(Cq),"adj_ranks":ar,"adj_min":min(ar) if ar else 0,"adj_max":max(ar) if ar else 0,"adj_sum":sum(ar)}
def analyse_der4quotadj(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_adj_ranks"]=[]; base["qc"]=_quot_adj_info([],p); base["qd"]=_quot_adj_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    base["der4_adj_ranks"]=_adj_ranks(cur,p)
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_adj_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_adj_info(quotient_struct(cur,D,p),p)
    return base


def _quot_series_info(Cq,p):
    if not Cq:
        return {"dim":0,"derived_series":[0],"lower_series":[0],"solvable":True,"nilpotent":True}
    ds=series(Cq,p,"derived"); ls=series(Cq,p,"lower")
    return {"dim":len(Cq),"derived_series":ds,"lower_series":ls,"solvable":ds[-1]==0,"nilpotent":ls[-1]==0}
def analyse_der4quotseries(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_derived_series"]=[0]; base["der4_lower_series"]=[0]
            base["der4_solvable"]=True; base["der4_nilpotent"]=True
            base["qc"]=_quot_series_info([],p); base["qd"]=_quot_series_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    ds=series(cur,p,"derived"); ls=series(cur,p,"lower")
    base["der4_derived_series"]=ds; base["der4_lower_series"]=ls
    base["der4_solvable"]=ds[-1]==0; base["der4_nilpotent"]=ls[-1]==0
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_series_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_series_info(quotient_struct(cur,D,p),p)
    return base


def _quot_ideal_info(Cq,p):
    if not Cq:
        return {"dim":0,"n_ideals":1,"ideal_dims":[0],"centre_is_ideal":True,"derived_is_ideal":True,"exhaustive":True,"simple":False}
    lat=dict(analyse_ideals_C(Cq,p)); lat["simple"]=lat["n_ideals"]==2
    return lat
def analyse_der4quotideals(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_n_ideals"]=1; base["der4_ideal_dims"]=[0]
            base["qc"]=_quot_ideal_info([],p); base["qd"]=_quot_ideal_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    lat=analyse_ideals_C(cur,p)
    base["der4_n_ideals"]=lat["n_ideals"]; base["der4_ideal_dims"]=lat["ideal_dims"]
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_ideal_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_ideal_info(quotient_struct(cur,D,p),p)
    return base


def _quot_cent_info(Cq,p):
    if not Cq:
        return {"dim":0,"centre_dim":0,"cent_dims":[],"cent_min":0,"cent_max":0,"cent_sum":0}
    cd=_cent_dims_C(Cq,p)
    return {"dim":len(Cq),"centre_dim":len(centre_basis(Cq,p)),"cent_dims":cd,"cent_min":min(cd) if cd else 0,"cent_max":max(cd) if cd else 0,"cent_sum":sum(cd)}
def analyse_der4quotcent(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_cent_dims"]=[]; base["der4_cent_min"]=0; base["der4_cent_max"]=0
            base["qc"]=_quot_cent_info([],p); base["qd"]=_quot_cent_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    cd=_cent_dims_C(cur,p)
    base["der4_cent_dims"]=cd; base["der4_cent_min"]=min(cd) if cd else 0; base["der4_cent_max"]=max(cd) if cd else 0
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_cent_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_cent_info(quotient_struct(cur,D,p),p)
    return base


def _quot_der_info(Cq,p):
    if not Cq:
        return {"dim":0,"centre_dim":0,"derived_dim":0,"der_dim":0,"inner_dim":0,"outer_dim":0}
    dm=der_mats(Cq,p); n=len(Cq); z=len(centre_basis(Cq,p))
    return {"dim":n,"centre_dim":z,"derived_dim":len(derived_basis(Cq,p)),"der_dim":len(dm),"inner_dim":n-z,"outer_dim":len(dm)-(n-z)}
def analyse_der4quotder(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_der_dim"]=0; base["der4_inner_dim"]=0; base["der4_outer_dim"]=0
            base["qc"]=_quot_der_info([],p); base["qd"]=_quot_der_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    di=_quot_der_info(cur,p)
    base["der4_der_dim"]=di["der_dim"]; base["der4_inner_dim"]=di["inner_dim"]; base["der4_outer_dim"]=di["outer_dim"]
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_der_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_der_info(quotient_struct(cur,D,p),p)
    return base


def _quot_qg_info(Cq,p):
    if not Cq:
        return {"dim":0,"centre_dim":0,"derived_dim":0,"der_dim":0,"qderiv_dim":0,"gderiv_dim":0,"end_dim":0}
    n=len(Cq)
    return {"dim":n,"centre_dim":len(centre_basis(Cq,p)),"derived_dim":len(derived_basis(Cq,p)),"der_dim":len(der_mats(Cq,p)),"qderiv_dim":qderiv_dim(Cq,p),"gderiv_dim":gderiv_dim(Cq,p),"end_dim":n*n}
def analyse_der4quotqg(basis,p):
    C=struct(basis,p); n=len(C)
    base={"dim":n,"centre_dim":len(centre_basis(C,p)),"derived_dim":len(derived_basis(C,p))}
    cur=C
    for key in ("der","der2","der3","der4"):
        mats=der_mats(cur,p); d=len(mats)
        base[key+"_dim"]=d
        if d==0:
            base[key+"_centre_dim"]=0; base[key+"_derived_dim"]=0
            base["der4_der_dim"]=0; base["der4_qderiv_dim"]=0; base["der4_gderiv_dim"]=0
            base["qc"]=_quot_qg_info([],p); base["qd"]=_quot_qg_info([],p)
            return base
        cur=der_struct(mats,p)
        base[key+"_centre_dim"]=len(centre_basis(cur,p))
        base[key+"_derived_dim"]=len(derived_basis(cur,p))
    base["der4_der_dim"]=len(der_mats(cur,p))
    base["der4_qderiv_dim"]=qderiv_dim(cur,p)
    base["der4_gderiv_dim"]=gderiv_dim(cur,p)
    Z=centre_basis(cur,p); D=derived_basis(cur,p)
    base["qc"]=_quot_qg_info(quotient_struct(cur,Z,p),p)
    base["qd"]=_quot_qg_info(quotient_struct(cur,D,p),p)
    return base


def _sub_struct(C, B, p):
    m = len(B)
    if m == 0:
        return []
    Bs = [list(r) for r in B]
    return [[coords(bracket_vec(C, Bs[i], Bs[j], p), Bs, p) for j in range(m)] for i in range(m)]

def _rad_info(Cq, p):
    if not Cq:
        return {"dim": 0, "centre_dim": 0, "derived_dim": 0, "rad_dim": 0, "nilrad_dim": 0,
                "rad_eq_nil": True, "rad_full": False, "exhaustive": True,
                "n_solv_ideals": 1, "n_nilp_ideals": 1, "centre_in_nil": True}
    n = len(Cq)
    ideals = _ideal_lattice(Cq, p, n <= 3)
    solv = []
    nilp = []
    for I in ideals:
        Cs = _sub_struct(Cq, I, p)
        if series(Cs, p, "derived")[-1] == 0:
            solv.append(I)
        if series(Cs, p, "lower")[-1] == 0:
            nilp.append(I)
    rad = _canon([r for I in solv for r in I], n, p)
    nil = _canon([r for I in nilp for r in I], n, p)
    # verify by effect: the summed radical is itself solvable, the summed
    # nilradical is itself nilpotent, and nilradical sits inside radical
    assert series(_sub_struct(Cq, rad, p), p, "derived")[-1] == 0
    assert series(_sub_struct(Cq, nil, p), p, "lower")[-1] == 0
    assert _canon(list(nil) + list(rad), n, p) == rad
    Z = _canon(centre_basis(Cq, p), n, p)
    centre_in_nil = _canon(list(Z) + list(nil), n, p) == nil
    return {"dim": n, "centre_dim": len(centre_basis(Cq, p)), "derived_dim": len(derived_basis(Cq, p)),
            "rad_dim": len(rad), "nilrad_dim": len(nil), "rad_eq_nil": rad == nil,
            "rad_full": len(rad) == n, "exhaustive": n <= 3,
            "n_solv_ideals": len(solv), "n_nilp_ideals": len(nilp), "centre_in_nil": centre_in_nil}

def rad_info(Cq, p):
    return _rad_info(Cq, p)

def analyse_der4quotrad(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            rec["der4_rad"] = _rad_info([], p); rec["qc"] = _rad_info([], p); rec["qd"] = _rad_info([], p)
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4_rad"] = _rad_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = _rad_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = _rad_info(quotient_struct(cur, D, p), p)
    return rec


def _tower(Cq, p, levels=3):
    if not Cq:
        return {"dim": 0, "centre_dim": 0, "derived_dim": 0, "tower": [0] * levels,
                "tower_centre": [0] * levels, "tower_derived": [0] * levels, "stable_at": 0}
    cur = Cq
    tower = []; tc = []; td = []; stable_at = 0
    prev = len(Cq)
    for lv in range(levels):
        mats = der_mats(cur, p); d = len(mats)
        tower.append(d)
        if d == 0:
            tc.append(0); td.append(0)
            if not stable_at: stable_at = lv + 1
            cur = []
            continue
        cur = der_struct(mats, p)
        tc.append(len(centre_basis(cur, p))); td.append(len(derived_basis(cur, p)))
        if d == prev and not stable_at:
            stable_at = lv + 1
        prev = d
    return {"dim": len(Cq), "centre_dim": len(centre_basis(Cq, p)), "derived_dim": len(derived_basis(Cq, p)),
            "tower": tower, "tower_centre": tc, "tower_derived": td, "stable_at": stable_at}

def analyse_der4quottower(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            rec["qc"] = _tower([], p); rec["qd"] = _tower([], p)
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = _tower(quotient_struct(cur, Z, p), p)
    rec["qd"] = _tower(quotient_struct(cur, D, p), p)
    return rec


def killing(C, p):
    n = len(C)
    if n == 0:
        return {"dim": 0, "rank": 0, "nullity": 0, "zero": True}
    ads = [[[C[i][j][k] for j in range(n)] for k in range(n)] for i in range(n)]
    def tr_prod(A, B):
        return sum(A[a][b] * B[b][a] for a in range(n) for b in range(n)) % p
    K = [[tr_prod(ads[i], ads[j]) for j in range(n)] for i in range(n)]
    r = rank(K, p)
    return {"dim": n, "rank": r, "nullity": n - r, "zero": r == 0}

def analyse_der4quotkill(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            rec["der4kill"] = killing([], p); rec["qc"] = killing([], p); rec["qd"] = killing([], p)
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4kill"] = killing(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = killing(quotient_struct(cur, Z, p), p)
    rec["qd"] = killing(quotient_struct(cur, D, p), p)
    return rec


def killing_matrix(C, p):
    n = len(C)
    if n == 0:
        return []
    ads = [[[C[i][j][k] for j in range(n)] for k in range(n)] for i in range(n)]
    def tr_prod(A, B):
        return sum(A[a][b] * B[b][a] for a in range(n) for b in range(n)) % p
    return [[tr_prod(ads[i], ads[j]) for j in range(n)] for i in range(n)]

def _in_span(vec, basis, p):
    if not basis:
        return all(x % p == 0 for x in vec)
    return rank([list(r) for r in basis] + [list(vec)], p) == rank([list(r) for r in basis], p)

def radical_info(C, p):
    n = len(C)
    if n == 0:
        return {"dim": 0, "rank": 0, "nullity": 0, "rad_dim": 0, "centre_in_rad": True, "rad_ideal": True, "rad_abelian": True}
    K = killing_matrix(C, p)
    r = rank(K, p)
    rad = nullbasis(K, n, p)
    Z = centre_basis(C, p)
    cir = all(_in_span(z, rad, p) for z in Z)
    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    br = bracket_subspace(C, ident, rad, p) if rad else []
    ideal = all(_in_span(v, rad, p) for v in br)
    rr = bracket_subspace(C, rad, rad, p) if rad else []
    return {"dim": n, "rank": r, "nullity": n - r, "rad_dim": len(rad), "centre_in_rad": cir, "rad_ideal": ideal, "rad_abelian": len(rr) == 0}

def analyse_der4quotradical(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = radical_info([], p); rec["der4rad"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4rad"] = radical_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = radical_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = radical_info(quotient_struct(cur, D, p), p)
    return rec


def rad2_info(C, p):
    n = len(C)
    if n == 0:
        return {"dim": 0, "rad_dim": 0, "rad_centre_dim": 0, "rad_derived_dim": 0, "rad_in_centre": True, "rad_abelian": True}
    K = killing_matrix(C, p)
    rad = nullbasis(K, n, p)
    if not rad:
        return {"dim": n, "rad_dim": 0, "rad_centre_dim": 0, "rad_derived_dim": 0, "rad_in_centre": True, "rad_abelian": True}
    sub = _sub_struct(C, rad, p)
    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    brc = bracket_subspace(C, rad, ident, p)
    return {"dim": n, "rad_dim": len(rad), "rad_centre_dim": len(centre_basis(sub, p)),
            "rad_derived_dim": len(derived_basis(sub, p)), "rad_in_centre": len(brc) == 0,
            "rad_abelian": len(derived_basis(sub, p)) == 0}

def analyse_der4quotrad2(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = rad2_info([], p); rec["der4rad2"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4rad2"] = rad2_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = rad2_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = rad2_info(quotient_struct(cur, D, p), p)
    return rec


def rad3_info(C, p):
    n = len(C)
    if n == 0:
        return {"dim": 0, "rad_dim": 0, "rad_centre_dim": 0, "rad_derived_dim": 0, "rad_in_centre": True, "rad_abelian": True,
                "rad_derived_series": [0], "rad_lower_series": [0], "rad_solvable": True, "rad_nilpotent": True,
                "rad_mod_centre_dim": 0, "rad_mod_derived_dim": 0}
    K = killing_matrix(C, p)
    rad = nullbasis(K, n, p)
    if not rad:
        return {"dim": n, "rad_dim": 0, "rad_centre_dim": 0, "rad_derived_dim": 0, "rad_in_centre": True, "rad_abelian": True,
                "rad_derived_series": [0], "rad_lower_series": [0], "rad_solvable": True, "rad_nilpotent": True,
                "rad_mod_centre_dim": 0, "rad_mod_derived_dim": 0}
    sub = _sub_struct(C, rad, p)
    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    brc = bracket_subspace(C, rad, ident, p)
    cd = len(centre_basis(sub, p)); dd = len(derived_basis(sub, p))
    ds = series(sub, p, "derived"); ls = series(sub, p, "lower")
    return {"dim": n, "rad_dim": len(rad), "rad_centre_dim": cd, "rad_derived_dim": dd,
            "rad_in_centre": len(brc) == 0, "rad_abelian": dd == 0,
            "rad_derived_series": ds, "rad_lower_series": ls,
            "rad_solvable": ds[-1] == 0, "rad_nilpotent": ls[-1] == 0,
            "rad_mod_centre_dim": len(rad) - cd, "rad_mod_derived_dim": len(rad) - dd}

def analyse_der4quotrad2(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = rad3_info([], p); rec["der4rad2"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4rad2"] = rad3_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = rad3_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = rad3_info(quotient_struct(cur, D, p), p)
    return rec


def _rad_sub(C, p):
    n = len(C)
    if n == 0:
        return []
    K = killing_matrix(C, p)
    rad = nullbasis(K, n, p)
    if not rad:
        return []
    return _sub_struct(C, rad, p)

def rad4_info(C, p):
    base = rad3_info(C, p)
    tower = []
    cur = C
    seen_dims = []
    for _ in range(12):
        sub = _rad_sub(cur, p)
        d = len(sub)
        tower.append(d)
        if d == 0:
            break
        if seen_dims and d == seen_dims[-1]:
            # check stabilisation: radical of radical has same dim => perfect radical, stop
            sub2 = _rad_sub(sub, p)
            if len(sub2) == d:
                break
        seen_dims.append(d)
        cur = sub
    out = dict(base)
    out["rad_tower_dims"] = tower
    out["rad2_dim"] = tower[1] if len(tower) > 1 else 0
    out["rad_tower_terminal"] = tower[-1] if tower else 0
    out["rad_tower_reaches_zero"] = bool(tower) and tower[-1] == 0
    out["rad_tower_len"] = len(tower)
    out["rad_mod_rad2_dim"] = base["rad_dim"] - out["rad2_dim"]
    return out

def analyse_der4quotrad3(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = rad4_info([], p); rec["der4rad3"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4rad3"] = rad4_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = rad4_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = rad4_info(quotient_struct(cur, D, p), p)
    return rec


def centz_info(C, p):
    n = len(C)
    dims = []
    for i in range(n):
        rows = [[C[j][i][k] for j in range(n)] for k in range(n)]
        dims.append(n - rank(rows, p))
    # centralizer of the all-ones vector (generic-ish test element)
    if n:
        rows = []
        for k in range(n):
            row = [0]*n
            for j in range(n):
                s = 0
                for i in range(n):
                    s = (s + C[j][i][k]) % p
                row[j] = s
            rows.append(row)
        gen_dim = n - rank(rows, p)
    else:
        gen_dim = 0
    centre_dim = len(centre_basis(C, p)) if n else 0
    return {"dim": n, "basis_cent_dims": dims, "cent_sum": sum(dims),
            "cent_min": min(dims) if dims else 0, "cent_max": max(dims) if dims else 0,
            "num_central_basis": sum(1 for d in dims if d == n),
            "gen_cent_dim": gen_dim, "centre_dim": centre_dim}

def analyse_der4quotcentz(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = centz_info([], p); rec["der4centz"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4centz"] = centz_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = centz_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = centz_info(quotient_struct(cur, D, p), p)
    return rec


def _matmul(A, B, p):
    n = len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]

def _nil_index(M, p):
    n = len(M)
    if n == 0:
        return 1
    cur = [row[:] for row in M]
    for t in range(1, n+1):
        if all(x % p == 0 for row in cur for x in row):
            return t
        cur = _matmul(cur, M, p)
    return 0

def _ad_matrix(C, coeffs, p):
    n = len(C)
    M = [[0]*n for _ in range(n)]
    for i in range(n):
        if coeffs[i] % p == 0:
            continue
        for j in range(n):
            for k in range(n):
                M[k][j] = (M[k][j] + coeffs[i]*C[i][j][k]) % p
    return M

def adj_info(C, p):
    n = len(C)
    ranks = []; traces = []; nils = []
    for i in range(n):
        M = _ad_matrix(C, [1 if t == i else 0 for t in range(n)], p)
        ranks.append(rank(M, p))
        traces.append(sum(M[j][j] for j in range(n)) % p)
        nils.append(_nil_index(M, p))
    if n:
        Mg = _ad_matrix(C, [1]*n, p)
        gen_rank = rank(Mg, p); gen_trace = sum(Mg[j][j] for j in range(n)) % p; gen_nil = _nil_index(Mg, p)
    else:
        gen_rank = 0; gen_trace = 0; gen_nil = 1
    centre_dim = len(centre_basis(C, p)) if n else 0
    return {"dim": n, "basis_ad_ranks": ranks, "rank_sum": sum(ranks),
            "basis_ad_traces": traces, "trace_sum_mod": sum(traces) % p,
            "basis_ad_nils": nils, "num_nilpotent_basis": sum(1 for t in nils if t > 0),
            "all_basis_nilpotent": all(t > 0 for t in nils) if n else True,
            "gen_ad_rank": gen_rank, "gen_ad_trace": gen_trace, "gen_ad_nil": gen_nil,
            "centre_dim": centre_dim}

def analyse_der4quotadj(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = adj_info([], p); rec["der4adj"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4adj"] = adj_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = adj_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = adj_info(quotient_struct(cur, D, p), p)
    return rec


def _pairs(n):
    return [(i, j) for i in range(n) for j in range(i+1, n)]

def _omega_val(C, avec, bvec, pidx, p):
    # alternating bilinear form with coefficients indexed by pidx applied to (avec, bvec)
    n = len(C); tot = 0
    for a in range(n):
        if avec[a] % p == 0:
            continue
        for b in range(n):
            if bvec[b] % p == 0 or a == b:
                continue
            if a < b:
                tot = (tot + avec[a]*bvec[b]*1) % p  # placeholder, replaced below
    return tot

def ce_info(C, p):
    n = len(C)
    pairs = _pairs(n); pidx = {pr: t for t, pr in enumerate(pairs)}
    triples = [(i, j, k) for i in range(n) for j in range(i+1, n) for k in range(j+1, n)]
    # D1: C^1 -> C^2, (df)(e_i,e_j) = -f([e_i,e_j]); rows=pairs, cols=n
    D1 = [[(-C[i][j][t]) % p for t in range(n)] for (i, j) in pairs]
    def om(avec, bvec, coeffs):
        # coeffs: dict pair-index -> value; evaluate alternating form
        tot = 0
        nn = len(avec)
        for a in range(nn):
            if avec[a] % p == 0:
                continue
            for b in range(nn):
                if bvec[b] % p == 0 or a == b:
                    continue
                if a < b:
                    tot += avec[a]*bvec[b]*coeffs[pidx[(a, b)]]
                else:
                    tot -= avec[a]*bvec[b]*coeffs[pidx[(b, a)]]
        return tot % p
    # D2: C^2 -> C^3, (dw)(x,y,z) = w([x,y],z) + w([y,z],x) + w([z,x],y); rows=triples, cols=pairs
    D2 = []
    for (i, j, k) in triples:
        row = []
        ei = [1 if t == i else 0 for t in range(n)]; ej = [1 if t == j else 0 for t in range(n)]; ek = [1 if t == k else 0 for t in range(n)]
        bij = bracket_vec(C, ei, ej, p); bjk = bracket_vec(C, ej, ek, p); bki = bracket_vec(C, ek, ei, p)
        for t in range(len(pairs)):
            coeffs = [1 if s == t else 0 for s in range(len(pairs))]
            row.append((om(bij, ek, coeffs) + om(bjk, ei, coeffs) + om(bki, ej, coeffs)) % p)
        D2.append(row)
    # verify d2 o d1 = 0
    d2d1_zero = True
    if D1 and D2:
        for r in range(len(D2)):
            for c in range(n):
                s = sum(D2[r][t]*D1[t][c] for t in range(len(pairs))) % p
                if s:
                    d2d1_zero = False
    elif not pairs:
        d2d1_zero = True
    r1 = rank(D1, p) if pairs else 0
    r2 = rank(D2, p) if triples and pairs else 0
    z2 = len(pairs) - r2
    b2 = r1
    return {"dim": n, "centre_dim": len(centre_basis(C, p)) if n else 0,
            "derived_dim": len(derived_basis(C, p)) if n else 0,
            "c2_dim": len(pairs), "d1_rank": r1, "d2_rank": r2,
            "z2_dim": z2, "b2_dim": b2, "h2_dim": z2 - b2, "d2d1_zero": d2d1_zero}

def analyse_der4quotce(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = ce_info([], p); rec["der4ce"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4ce"] = ce_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = ce_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = ce_info(quotient_struct(cur, D, p), p)
    return rec


def _pairs(n):
    return [(i, j) for i in range(n) for j in range(i+1, n)]

def _combos(n, k):
    from itertools import combinations
    return list(combinations(range(n), k))

def ce_info(C, p):
    n = len(C)
    pairs = _pairs(n); pidx = {pr: t for t, pr in enumerate(pairs)}
    triples = _combos(n, 3); tidx = {t: i for i, t in enumerate(triples)}
    quads = _combos(n, 4)
    D1 = [[(-C[i][j][t]) % p for t in range(n)] for (i, j) in pairs]
    def om(avec, bvec, coeffs):
        tot = 0
        nn = len(avec)
        for a in range(nn):
            if avec[a] % p == 0: continue
            for b in range(nn):
                if bvec[b] % p == 0 or a == b: continue
                if a < b: tot += avec[a]*bvec[b]*coeffs[pidx[(a, b)]]
                else: tot -= avec[a]*bvec[b]*coeffs[pidx[(b, a)]]
        return tot % p
    def basis_vec(i):
        return [1 if t == i else 0 for t in range(n)]
    D2 = []
    for (i, j, k) in triples:
        ei, ej, ek = basis_vec(i), basis_vec(j), basis_vec(k)
        bij = bracket_vec(C, ei, ej, p); bjk = bracket_vec(C, ej, ek, p); bki = bracket_vec(C, ek, ei, p)
        row = []
        for t in range(len(pairs)):
            coeffs = [1 if s == t else 0 for s in range(len(pairs))]
            row.append((om(bij, ek, coeffs) + om(bjk, ei, coeffs) + om(bki, ej, coeffs)) % p)
        D2.append(row)
    # om3: alternating 3-form evaluation on three vectors, coeffs indexed by tidx
    def om3(u, v, w, coeffs):
        tot = 0
        for a in range(n):
            if u[a] % p == 0: continue
            for b in range(n):
                if v[b] % p == 0: continue
                for c in range(n):
                    if w[c] % p == 0: continue
                    inds = (a, b, c)
                    if len(set(inds)) < 3: continue
                    srt = tuple(sorted(inds))
                    # sign of permutation sorting inds
                    inv = sum(1 for x in range(3) for y in range(x+1, 3) if inds[x] > inds[y])
                    tot += ((-1) ** inv) * u[a]*v[b]*w[c]*coeffs[tidx[srt]]
        return tot % p
    # D3: rows=quads, cols=triples; (dw)(a,b,c,d)= sum_{i<j} (-1)^(i+j) w([vi,vj], rest in order)
    D3 = []
    for quad in quads:
        vecs = [basis_vec(i) for i in quad]
        row = []
        for t in range(len(triples)):
            coeffs = [1 if s == t else 0 for s in range(len(triples))]
            tot = 0
            for ii in range(4):
                for jj in range(ii+1, 4):
                    rest = [vecs[m] for m in range(4) if m not in (ii, jj)]
                    bv = bracket_vec(C, vecs[ii], vecs[jj], p)
                    tot += ((-1) ** (ii+jj)) * om3(bv, rest[0], rest[1], coeffs)
            row.append(tot % p)
        D3.append(row)
    d2d1_zero = True
    if D1 and D2:
        for r in range(len(D2)):
            for c in range(n):
                if sum(D2[r][t]*D1[t][c] for t in range(len(pairs))) % p: d2d1_zero = False
    d3d2_zero = True
    if D2 and D3:
        for r in range(len(D3)):
            for c in range(len(pairs)):
                if sum(D3[r][t]*D2[t][c] for t in range(len(triples))) % p: d3d2_zero = False
    r1 = rank(D1, p) if pairs else 0
    r2 = rank(D2, p) if triples and pairs else 0
    r3 = rank(D3, p) if quads and triples else 0
    z2 = len(pairs) - r2; b2 = r1
    z3 = len(triples) - r3; b3 = r2
    return {"dim": n, "centre_dim": len(centre_basis(C, p)) if n else 0,
            "derived_dim": len(derived_basis(C, p)) if n else 0,
            "c2_dim": len(pairs), "d1_rank": r1, "d2_rank": r2, "z2_dim": z2, "b2_dim": b2, "h2_dim": z2 - b2, "d2d1_zero": d2d1_zero,
            "c3_dim": len(triples), "d3_rank": r3, "z3_dim": z3, "b3_dim": b3, "h3_dim": z3 - b3, "d3d2_zero": d3d2_zero}

def analyse_der4quotce3(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = ce_info([], p); rec["der4ce"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4ce"] = ce_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = ce_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = ce_info(quotient_struct(cur, D, p), p)
    return rec


def der_info(C, p):
    n = len(C)
    if n == 0:
        return {"dim": 0, "centre_dim": 0, "derived_dim": 0, "der_dim": 0, "inner_dim": 0, "outer_dim": 0, "deralg_centre_dim": 0, "deralg_derived_dim": 0}
    N = n * n
    def idx(a, b): return a * n + b
    rows = []
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r = [0] * N
                for t in range(n):
                    if C[i][j][t] % p: r[idx(k, t)] = (r[idx(k, t)] + C[i][j][t]) % p
                for a in range(n):
                    if C[a][j][k] % p: r[idx(a, i)] = (r[idx(a, i)] - C[a][j][k]) % p
                    if C[i][a][k] % p: r[idx(a, j)] = (r[idx(a, j)] - C[i][a][k]) % p
                rows.append(r)
    basis = nullbasis(rows, N, p)
    der_dim = len(basis)
    cen = len(centre_basis(C, p)); der = len(derived_basis(C, p))
    inner = n - cen
    assert der_dim >= inner, (der_dim, inner)
    # derivation algebra's own centre/derived dims via commutator structure
    if der_dim == 0:
        ac = ad = 0
    else:
        mats = []
        for v in basis:
            mats.append([[v[idx(a, b)] for b in range(n)] for a in range(n)])
        Cd = struct(mats, p)
        ac = len(centre_basis(Cd, p)); ad = len(derived_basis(Cd, p))
    return {"dim": n, "centre_dim": cen, "derived_dim": der, "der_dim": der_dim, "inner_dim": inner, "outer_dim": der_dim - inner, "deralg_centre_dim": ac, "deralg_derived_dim": ad}

def analyse_der4quotderiv(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e = der_info([], p); rec["der4dv"] = e; rec["qc"] = e; rec["qd"] = e
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4dv"] = der_info(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = der_info(quotient_struct(cur, Z, p), p)
    rec["qd"] = der_info(quotient_struct(cur, D, p), p)
    return rec


def ce_adj(C, p):
    n = len(C)
    zero = {"dim": 0, "centre_dim": 0, "derived_dim": 0, "rank_d0": 0, "rank_d1": 0, "rank_d2": 0, "ker_d1": 0, "h1": 0, "h2": 0}
    if n == 0:
        return dict(zero)
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    triples = [(i, j, k) for i in range(n) for j in range(i + 1, n) for k in range(j + 1, n)]
    pidx = {pr: t for t, pr in enumerate(pairs)}
    tidx = {tr: t for t, tr in enumerate(triples)}
    def e(i):
        v = [0] * n; v[i] = 1; return v
    def br(u, v):
        out = [0] * n
        for i in range(n):
            if u[i] % p:
                for j in range(n):
                    if v[j] % p:
                        c = C[i][j]
                        for k in range(n):
                            if c[k] % p: out[k] = (out[k] + u[i] * v[j] * c[k]) % p
        return out
    def psi_of(vec):
        # vec encodes an alternating bilinear map on pairs
        def psi(u, v):
            if u == v: return [0] * n
            if u < v: return vec[pidx[(u, v)] * n:(pidx[(u, v)] + 1) * n]
            return [(-x) % p for x in vec[pidx[(v, u)] * n:(pidx[(v, u)] + 1) * n]]
        return psi
    def d2_apply(vec):
        psi = psi_of(vec)
        out = [0] * (len(triples) * n)
        for (a, b, c) in triples:
            t = [(x + y + z) % p for x, y, z in zip(br(e(a), psi(b, c)), br(e(b), psi(c, a)), br(e(c), psi(a, b)))]
            for (u, v, w) in ((a, b, c), (b, c, a), (c, a, b)):
                wv = C[u][v]
                s = [0] * n
                for tt in range(n):
                    if wv[tt] % p:
                        pv = psi(tt, w)
                        s = [(x + wv[tt] * y) % p for x, y in zip(s, pv)]
                t = [(x - y) % p for x, y in zip(t, s)]
            base = tidx[(a, b, c)] * n
            for tt in range(n): out[base + tt] = t[tt]
        return out
    # d0: v -> (x |-> [x, v])
    d0vecs = []
    for a in range(n):
        vec = []
        for i in range(n): vec += br(e(i), e(a))
        d0vecs.append(vec)
    rank_d0 = len(rref(d0vecs, p)[1]) if d0vecs else 0
    # d1: phi(e_i) = e_k basis maps; (d phi)(x,y) = [x, phi y] - [y, phi x] - phi([x,y])
    d1vecs = []
    for k in range(n):
        for i in range(n):
            vec = [0] * (len(pairs) * n)
            for (a, b) in pairs:
                out = [0] * n
                if b == i: out = [(x + y) % p for x, y in zip(out, br(e(a), e(k)))]
                if a == i: out = [(x - y) % p for x, y in zip(out, br(e(b), e(k)))]
                cc = C[a][b][i]
                if cc % p: out[k] = (out[k] - cc) % p
                base = pidx[(a, b)] * n
                for t in range(n): vec[base + t] = out[t]
            d1vecs.append(vec)
    rank_d1 = len(rref(d1vecs, p)[1]) if d1vecs else 0
    ker_d1 = n * n - rank_d1
    # d2 o d1 = 0 verified on every basis 1-cochain
    for vec in d1vecs:
        assert all(x % p == 0 for x in d2_apply(vec)), "d2 o d1 != 0"
    # d2: psi(e_i, e_j) = e_k basis maps
    d2vecs = []
    for (i, j) in pairs:
        for k in range(n):
            vec = [0] * (len(pairs) * n)
            vec[pidx[(i, j)] * n + k] = 1
            d2vecs.append(d2_apply(vec))
    rank_d2 = len(rref(d2vecs, p)[1]) if d2vecs else 0
    ker_d2 = len(pairs) * n - rank_d2
    h1 = ker_d1 - rank_d0
    h2 = ker_d2 - rank_d1
    assert h1 >= 0 and h2 >= 0
    return {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p)),
            "rank_d0": rank_d0, "rank_d1": rank_d1, "rank_d2": rank_d2, "ker_d1": ker_d1, "h1": h1, "h2": h2}

def analyse_der4quotceadj(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e0 = ce_adj([], p); rec["der4dv"] = e0; rec["qc"] = e0; rec["qd"] = e0
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4dv"] = ce_adj(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = ce_adj(quotient_struct(cur, Z, p), p)
    rec["qd"] = ce_adj(quotient_struct(cur, D, p), p)
    return rec


def ce_h3(C, p):
    base = ce_adj(C, p)
    n = len(C)
    if n == 0:
        out = dict(base); out.update({"rank_d3": 0, "ker_d3": 0, "h3": 0}); return out
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    triples = [(i, j, k) for i in range(n) for j in range(i + 1, n) for k in range(j + 1, n)]
    quads = [(i, j, k, l) for i in range(n) for j in range(i + 1, n) for k in range(j + 1, n) for l in range(k + 1, n)]
    tidx = {tr: t for t, tr in enumerate(triples)}
    qidx = {q: t for t, q in enumerate(quads)}
    def e(i):
        v = [0] * n; v[i] = 1; return v
    def br(u, v):
        out = [0] * n
        for i in range(n):
            if u[i] % p:
                for j in range(n):
                    if v[j] % p:
                        c = C[i][j]
                        for k in range(n):
                            if c[k] % p: out[k] = (out[k] + u[i] * v[j] * c[k]) % p
        return out
    def psi3(vec, y, z, w):
        # alternating trilinear evaluation on basis indices y,z,w
        if y == z or y == w or z == w: return [0] * n
        idx = [y, z, w]; sgn = 1
        for a in range(3):
            for b in range(a + 1, 3):
                if idx[a] > idx[b]: idx[a], idx[b] = idx[b], idx[a]; sgn = -sgn
        base_i = tidx[tuple(idx)] * n
        return [sgn * x % p for x in vec[base_i:base_i + n]]
    def psi3_vec(vec, u, y, z):
        # psi(u, e_y, e_z) for a vector u in the first slot
        out = [0] * n
        for t in range(n):
            if u[t] % p:
                pv = psi3(vec, t, y, z)
                out = [(a + u[t] * b) % p for a, b in zip(out, pv)]
        return out
    def d3_apply(vec):
        out = [0] * (len(quads) * n)
        for (a, b, c, d) in quads:
            t = [0] * n
            for sgn, x, rest in ((1, a, (b, c, d)), (-1, b, (a, c, d)), (1, c, (a, b, d)), (-1, d, (a, b, c))):
                pv = psi3(vec, *rest)
                bv = br(e(x), pv)
                t = [(u + sgn * v) % p for u, v in zip(t, bv)]
            for sgn, (i, j), rest in ((-1, (a, b), (c, d)), (1, (a, c), (b, d)), (-1, (a, d), (b, c)),
                                     (-1, (b, c), (a, d)), (1, (b, d), (a, c)), (-1, (c, d), (a, b))):
                pv = psi3_vec(vec, C[i][j], rest[0], rest[1])
                t = [(u + sgn * v) % p for u, v in zip(t, pv)]
            base_i = qidx[(a, b, c, d)] * n
            for tt in range(n): out[base_i + tt] = t[tt]
        return out
    # d3 o d2 = 0 verified on every basis 2-cochain, via the step-508 d2 construction:
    # rebuild d2 basis images exactly as in ce_adj (psi on pairs, same formula).
    pidx = {pr: t for t, pr in enumerate(pairs)}
    def psi2_of(vec):
        def psi(u, v):
            if u == v: return [0] * n
            if u < v: return vec[pidx[(u, v)] * n:(pidx[(u, v)] + 1) * n]
            return [(-x) % p for x in vec[pidx[(v, u)] * n:(pidx[(v, u)] + 1) * n]]
        return psi
    def d2_apply(vec):
        psi = psi2_of(vec)
        out = [0] * (len(triples) * n)
        for (a, b, c) in triples:
            t = [(x + y + z) % p for x, y, z in zip(br(e(a), psi(b, c)), br(e(b), psi(c, a)), br(e(c), psi(a, b)))]
            for (u, v, w) in ((a, b, c), (b, c, a), (c, a, b)):
                wv = C[u][v]
                s = [0] * n
                for tt in range(n):
                    if wv[tt] % p:
                        pv = psi(tt, w)
                        s = [(x + wv[tt] * y) % p for x, y in zip(s, pv)]
                t = [(x - y) % p for x, y in zip(t, s)]
            base_i = tidx[(a, b, c)] * n
            for tt in range(n): out[base_i + tt] = t[tt]
        return out
    for (i, j) in pairs:
        for k in range(n):
            vec = [0] * (len(pairs) * n); vec[pidx[(i, j)] * n + k] = 1
            img2 = d2_apply(vec)
            assert all(x % p == 0 for x in d3_apply(img2)), "d3 o d2 != 0"
    d3vecs = []
    for tr in triples:
        for k in range(n):
            vec = [0] * (len(triples) * n); vec[tidx[tr] * n + k] = 1
            d3vecs.append(d3_apply(vec))
    rank_d3 = len(rref(d3vecs, p)[1]) if d3vecs else 0
    ker_d3 = len(triples) * n - rank_d3
    h3 = ker_d3 - base["rank_d2"]
    assert h3 >= 0
    out = dict(base); out.update({"rank_d3": rank_d3, "ker_d3": ker_d3, "h3": h3})
    return out

def analyse_der4quotceh3(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e0 = ce_h3([], p); rec["der4dv"] = e0; rec["qc"] = e0; rec["qd"] = e0
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4dv"] = ce_h3(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = ce_h3(quotient_struct(cur, Z, p), p)
    rec["qd"] = ce_h3(quotient_struct(cur, D, p), p)
    return rec


def _ce_generic(C, p, kmax):
    # generic alternating CE differentials with adjoint coefficients, degrees 1..kmax
    n = len(C)
    from itertools import combinations as _comb
    combos = {k: list(_comb(range(n), k)) for k in range(1, kmax + 2)}
    idx = {k: {t: i for i, t in enumerate(combos[k])} for k in combos}
    def e(i):
        v = [0] * n; v[i] = 1; return v
    def br(u, v):
        out = [0] * n
        for i in range(n):
            if u[i] % p:
                for j in range(n):
                    if v[j] % p:
                        c = C[i][j]
                        for k in range(n):
                            if c[k] % p: out[k] = (out[k] + u[i] * v[j] * c[k]) % p
        return out
    def psi(vec, k, args):
        if len(set(args)) < len(args): return [0] * n
        lst = list(args); sgn = 1
        for a in range(len(lst)):
            for b in range(a + 1, len(lst)):
                if lst[a] > lst[b]: lst[a], lst[b] = lst[b], lst[a]; sgn = -sgn
        base_i = idx[k][tuple(lst)] * n
        return [sgn * x % p for x in vec[base_i:base_i + n]]
    def psi_vec(vec, k, u, rest):
        out = [0] * n
        for t in range(n):
            if u[t] % p:
                pv = psi(vec, k, (t,) + tuple(rest))
                out = [(a + u[t] * b) % p for a, b in zip(out, pv)]
        return out
    def d_apply(vec, k):
        # d_k : C^k -> C^{k+1}
        out = [0] * (len(combos[k + 1]) * n)
        for tup in combos[k + 1]:
            t = [0] * n
            for i in range(k + 1):
                rest = tup[:i] + tup[i + 1:]
                pv = psi(vec, k, rest)
                bv = br(e(tup[i]), pv)
                sgn = 1 if i % 2 == 0 else -1
                t = [(u + sgn * v) % p for u, v in zip(t, bv)]
            for i in range(k + 1):
                for j in range(i + 1, k + 1):
                    rest = tuple(tup[m] for m in range(k + 1) if m != i and m != j)
                    pv = psi_vec(vec, k, C[tup[i]][tup[j]], rest)
                    sgn = 1 if (i + j) % 2 == 0 else -1
                    t = [(u + sgn * v) % p for u, v in zip(t, pv)]
            base_i = idx[k + 1][tup] * n
            for tt in range(n): out[base_i + tt] = t[tt]
        return out
    return combos, idx, d_apply

def ce_h4(C, p):
    base = ce_h3(C, p)
    n = len(C)
    if n == 0:
        out = dict(base); out.update({"rank_d4": 0, "ker_d4": 0, "h4": 0}); return out
    combos, idx, d_apply = _ce_generic(C, p, 4)
    triples = combos[3]; quads = combos[4]
    # generic d3 must reproduce step-509 rank_d3 / ker_d3 exactly
    d3vecs = []
    for tr in triples:
        for k in range(n):
            vec = [0] * (len(triples) * n); vec[idx[3][tr] * n + k] = 1
            d3vecs.append(d_apply(vec, 3))
    rank_d3g = len(rref(d3vecs, p)[1]) if d3vecs else 0
    assert rank_d3g == base["rank_d3"], (rank_d3g, base["rank_d3"])
    # d4 o d3 = 0 on every basis 3-cochain
    for vec_img in d3vecs:
        assert all(x % p == 0 for x in d_apply(vec_img, 4)), "d4 o d3 != 0"
    d4vecs = []
    for q in quads:
        for k in range(n):
            vec = [0] * (len(quads) * n); vec[idx[4][q] * n + k] = 1
            d4vecs.append(d_apply(vec, 4))
    rank_d4 = len(rref(d4vecs, p)[1]) if d4vecs else 0
    ker_d4 = len(quads) * n - rank_d4
    h4 = ker_d4 - base["rank_d3"]
    assert h4 >= 0
    out = dict(base); out.update({"rank_d4": rank_d4, "ker_d4": ker_d4, "h4": h4})
    return out

def analyse_der4quotceh4(basis, p):
    C = struct(basis, p); n = len(C)
    rec = {"dim": n, "centre_dim": len(centre_basis(C, p)), "derived_dim": len(derived_basis(C, p))}
    cur = C
    for key in ("der", "der2", "der3", "der4"):
        mats = der_mats(cur, p); d = len(mats)
        rec[key + "_dim"] = d
        if d == 0:
            rec[key + "_centre_dim"] = 0; rec[key + "_derived_dim"] = 0
            e0 = ce_h4([], p); rec["der4dv"] = e0; rec["qc"] = e0; rec["qd"] = e0
            return rec
        cur = der_struct(mats, p)
        rec[key + "_centre_dim"] = len(centre_basis(cur, p))
        rec[key + "_derived_dim"] = len(derived_basis(cur, p))
    rec["der4dv"] = ce_h4(cur, p)
    Z = centre_basis(cur, p); D = derived_basis(cur, p)
    rec["qc"] = ce_h4(quotient_struct(cur, Z, p), p)
    rec["qd"] = ce_h4(quotient_struct(cur, D, p), p)
    return rec
