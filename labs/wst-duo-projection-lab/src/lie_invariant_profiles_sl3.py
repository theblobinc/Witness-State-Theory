# Finite-field Lie invariant profiles: centre / derived / Killing rank over F_p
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
def nullity(rows,nc,p):
    _,piv=rref(rows,p); return nc-len(piv)
def coords(vec,basis,p):
    # solve sum c_i basis_i = vec via augmented rref; basis independent
    n=len(basis); d=len(vec)
    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]
    rr,piv=rref(aug,p)
    assert piv==list(range(n)), (piv,n)
    return [rr[i][n] for i in range(n)]
def comm(A,B,p):
    n=len(A)
    return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]
def flat(M): return [x for row in M for x in row]
def profile(basis,p):
    n=len(basis); bf=[flat(b) for b in basis]
    # structure: C[i][j]=coords of [Bi,Bj]
    C=[[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]
    # centre: for coeff vector c, for all j: sum_i c_i C[i][j]==0 vector
    eqs=[]
    for j in range(n):
        for k in range(n):
            eqs.append([C[i][j][k] for i in range(n)])
    centre=nullity(eqs,n,p)
    derived=rank([C[i][j] for i in range(n) for j in range(n)],p)
    # Killing: K[i][j]=trace(ad_i ad_j); (ad_i)_{k,l}=C[i][l][k]?? ad_i(e_l)=[Bi,Bl]=C[i][l] coords
    K=[[sum(C[i][l][m]*C[j][m][l] for l in range(n) for m in range(n))%p for j in range(n)] for i in range(n)]
    killing=rank(K,p)
    return {"dim":n,"centre":centre,"derived":derived,"killing_rank":killing,"profile":(centre,derived,killing)}
def E(n,i,j):
    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M
def mat(n,entries):
    M=[[0]*n for _ in range(n)]
    for (i,j),v in entries.items(): M[i][j]=v
    return M
SL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),
     mat(3,{(0,0):1,(1,1):-1}), mat(3,{(1,1):1,(2,2):-1})]
SL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]
HEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]
AB3=[E(3,0,0),E(3,1,1),E(3,2,2)]
ALGEBRAS={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3}
PRIMES=[2,3,5,7]
