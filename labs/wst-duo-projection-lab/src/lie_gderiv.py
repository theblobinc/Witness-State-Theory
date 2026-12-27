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

def _proj_dim(rows, total, keep, p):
    basis = nullbasis(rows, total, p)
    if not basis: return 0
    return len(span_basis([v[:keep] for v in basis], keep, p))

def analyse_gderiv(basis, p):
    C = struct(basis, p)
    n = len(C); N = n*n
    Z = centre_basis(C, p); D = derived_basis(C, p)
    cent = centroid_basis(C, p)
    def idx(a,b): return a*n+b
    # derivations: phi([ei,ej]) = [phi ei, ej] + [ei, phi ej]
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
    der_dim = len(nullbasis(rows, N, p))
    # quasi-derivations: unknowns (phi, psi), [phi ei,ej]+[ei,phi ej]=psi([ei,ej])
    rows=[]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r=[0]*(2*N)
                for a in range(n):
                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]+C[a][j][k])%p
                    if C[i][a][k]%p: r[idx(a,j)]=(r[idx(a,j)]+C[i][a][k])%p
                for t in range(n):
                    if C[i][j][t]%p: r[N+idx(k,t)]=(r[N+idx(k,t)]-C[i][j][t])%p
                rows.append(r)
    qd_dim = _proj_dim(rows, 2*N, N, p)
    # generalized derivations: unknowns (phi, psi, chi)
    rows=[]
    for i in range(n):
        for j in range(n):
            for k in range(n):
                r=[0]*(3*N)
                for a in range(n):
                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]+C[a][j][k])%p
                    if C[i][a][k]%p: r[N+idx(a,j)]=(r[N+idx(a,j)]+C[i][a][k])%p
                for t in range(n):
                    if C[i][j][t]%p: r[2*N+idx(k,t)]=(r[2*N+idx(k,t)]-C[i][j][t])%p
                rows.append(r)
    gd_dim = _proj_dim(rows, 3*N, N, p)
    return {"dim": n, "centre_dim": len(Z), "derived_dim": len(D),
            "centroid_dim": len(cent), "derivation_dim": der_dim,
            "qderiv_dim": qd_dim, "gderiv_dim": gd_dim,
            "hierarchy_ok": der_dim <= qd_dim <= gd_dim <= N}
