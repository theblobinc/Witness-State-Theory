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
def centre_basis(C,p):
    n=len(C); eqs=[]
    for j in range(n):
        for k in range(n): eqs.append([C[i][j][k] for i in range(n)])
    return nullbasis(eqs,n,p)
def analyse(basis,p):
    n=len(basis); C=struct(basis,p)
    Z=centre_basis(C,p); c=len(Z)
    derived=rank([C[i][j] for i in range(n) for j in range(n)],p)
    cents=[]
    for i in range(n):
        eqs=[[C[i2][i][k] for i2 in range(n)] for k in range(n)]
        cents.append(len(nullbasis(eqs,n,p)))
    _,zpiv=rref(Z,p) if Z else ([],[])
    S=[i for i in range(n) if i not in zpiv]; m=len(S)
    def qcoords(v):
        unknowns=[[1 if r==s else 0 for r in range(n)] for s in S]+[list(z) for z in Z]
        aug=[[unknowns[u][r] for u in range(len(unknowns))]+[v[r]] for r in range(n)]
        rr,piv=rref(aug,p); assert piv==list(range(len(unknowns))), (piv,v)
        return [rr[i][len(unknowns)] for i in range(m)]
    QC=[[None]*m for _ in range(m)]
    for a,i in enumerate(S):
        for b,j in enumerate(S): QC[a][b]=qcoords(C[i][j])
    qcentre=len(centre_basis(QC,p)) if m else 0
    qderived=rank([QC[a][b] for a in range(m) for b in range(m)],p) if m else 0
    return {"dim":n,"centre":c,"derived":derived,"centralizers":cents,"quotient":{"dim":m,"centre":qcentre,"derived":qderived}}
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
ALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3}

ALGEBRAS=ALG
PRIMES=[2,3,5,7]
