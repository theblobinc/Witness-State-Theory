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


def _lift101(x):
    x %= 101
    return x - 101 if x > 50 else x

def int_struct(name):
    C = struct(ALG[name], 101)
    return [[[_lift101(C[i][j][k]) for k in range(len(C))] for j in range(len(C))] for i in range(len(C))]

def bracket_map(C):
    n = len(C); cols = []
    for i in range(n):
        for j in range(i + 1, n):
            cols.append([C[i][j][k] for k in range(n)])
    return [[cols[c][r] for c in range(len(cols))] for r in range(n)]

def adjoint_map(C):
    n = len(C); rows = []
    for j in range(n):
        for k in range(n):
            rows.append([C[i][j][k] for i in range(n)])
    return rows

def snf(M):
    m = len(M); n = len(M[0]) if m else 0
    A = [row[:] for row in M]
    U = [[1 if i == j else 0 for j in range(m)] for i in range(m)]
    V = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    def rswap(i, j):
        A[i], A[j] = A[j], A[i]; U[i], U[j] = U[j], U[i]
    def radd(i, j, q):
        A[i] = [a + q * b for a, b in zip(A[i], A[j])]; U[i] = [a + q * b for a, b in zip(U[i], U[j])]
    def rneg(i):
        A[i] = [-a for a in A[i]]; U[i] = [-a for a in U[i]]
    def cswap(i, j):
        for r in range(m): A[r][i], A[r][j] = A[r][j], A[r][i]
        for r in range(n): V[r][i], V[r][j] = V[r][j], V[r][i]
    def cadd(i, j, q):
        for r in range(m): A[r][i] += q * A[r][j]
        for r in range(n): V[r][i] += q * V[r][j]
    t = 0
    while t < min(m, n):
        pos = None
        for i in range(t, m):
            for j in range(t, n):
                if A[i][j] != 0: pos = (i, j); break
            if pos: break
        if pos is None: break
        if pos[0] != t: rswap(t, pos[0])
        if pos[1] != t: cswap(t, pos[1])
        while True:
            changed = True
            while changed:
                changed = False
                for i in range(t + 1, m):
                    if A[i][t] != 0:
                        q = A[i][t] // A[t][t]
                        radd(i, t, -q)
                        if A[i][t] != 0: rswap(t, i)
                        changed = True
                for j in range(t + 1, n):
                    if A[t][j] != 0:
                        q = A[t][j] // A[t][t]
                        cadd(j, t, -q)
                        if A[t][j] != 0: cswap(t, j)
                        changed = True
            if all(A[i][t] == 0 for i in range(t + 1, m)) and all(A[t][j] == 0 for j in range(t + 1, n)):
                bad = None
                for i in range(t + 1, m):
                    for j in range(t + 1, n):
                        if A[i][j] % A[t][t] != 0: bad = (i, j); break
                    if bad: break
                if bad is None: break
                radd(t, bad[0], 1)
        if A[t][t] < 0: rneg(t)
        t += 1
    return A, U, V, [A[i][i] for i in range(min(m, n))]

def _matmul(X, Y):
    return [[sum(X[i][k] * Y[k][j] for k in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]

def _det(M):
    from fractions import Fraction
    A = [[Fraction(x) for x in row] for row in M]; n = len(A); d = Fraction(1)
    for c in range(n):
        piv = next((i for i in range(c, n) if A[i][c] != 0), None)
        if piv is None: return 0
        if piv != c: A[c], A[piv] = A[piv], A[c]; d = -d
        d *= A[c][c]
        for i in range(c + 1, n):
            f = A[i][c] / A[c][c]
            A[i] = [a - f * b for a, b in zip(A[i], A[c])]
    return int(d)

PRIMES31 = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]

def analyse_snf(name):
    C = int_struct(name)
    out = {"name": name, "dim": len(C)}
    for kind, M in (("bracket", bracket_map(C)), ("adjoint", adjoint_map(C))):
        D, U, V, diag = snf(M)
        nz = [d for d in diag if d != 0]
        out[kind] = {"diag": diag, "rank": len(nz),
                     "exceptional": sorted({q for d in nz for q in PRIMES31 if d % q == 0}),
                     "umv_ok": _matmul(_matmul(U, M), V) == D,
                     "unimodular": abs(_det(U)) == 1 and abs(_det(V)) == 1,
                     "divisibility": all(nz[i + 1] % nz[i] == 0 for i in range(len(nz) - 1))}
    return out
