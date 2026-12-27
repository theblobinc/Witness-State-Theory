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

def ad_matrix(C, v, p):
    n = len(C)
    cols = [bracket_vec(C, v, [1 if t == j else 0 for t in range(n)], p) for j in range(n)]
    return [[cols[j][i] % p for j in range(n)] for i in range(n)]
def mat_mul(A, B, p):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]
def mat_rank(M, p):
    return rank([list(r) for r in M], p)
def mat_det(M, p):
    # determinant over F_p via fraction-free-free Gaussian elimination with pivoting
    n = len(M)
    A = [list(r) for r in M]; det = 1; swaps = 0
    for c in range(n):
        piv = next((i for i in range(c, n) if A[i][c] % p), None)
        if piv is None: return 0
        if piv != c:
            A[c], A[piv] = A[piv], A[c]; swaps += 1
        pv = A[c][c] % p; det = det * pv % p
        inv = pow(pv, -1, p)
        for i in range(c + 1, n):
            f = A[i][c] * inv % p
            if f:
                A[i] = [(a - f * b) % p for a, b in zip(A[i], A[c])]
    return det if swaps % 2 == 0 else (-det) % p
def analyse_killing(basis, p):
    C = struct(basis, p)
    n = len(C)
    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    ads = [ad_matrix(C, e, p) for e in ident]
    K = [[sum((ads[i][a][b] * ads[j][b][a]) for a in range(n) for b in range(n)) % p
          for j in range(n)] for i in range(n)]
    kr = mat_rank(K, p)
    Z = centre_basis(C, p)
    D = derived_basis(C, p)
    return {"dim": n, "killing": K, "killing_rank": kr,
            "killing_nullity": n - kr, "killing_det": mat_det(K, p) if n else 1,
            "killing_trace": sum(K[i][i] for i in range(n)) % p,
            "killing_diag": [K[i][i] % p for i in range(n)],
            "killing_zero": all(x % p == 0 for row in K for x in row),
            "killing_symmetric": all(K[i][j] == K[j][i] for i in range(n) for j in range(n)),
            "centre_dim": len(Z), "derived_dim": len(D),
            "centre_subset_radical": None}

def derivation_basis(C, p):
    n = len(C)
    # unknowns D[l][m], index l*n+m; D acts on coords: (Dx)_l = sum_m D[l][m] x_m
    rows = []
    for i in range(n):
        for j in range(n):
            for l in range(n):
                row = [0] * (n * n)
                for m in range(n):
                    row[l * n + m] = (row[l * n + m] + C[i][j][m]) % p
                    row[m * n + i] = (row[m * n + i] - C[m][j][l]) % p
                    row[m * n + j] = (row[m * n + j] - C[i][m][l]) % p
                rows.append(row)
    return nullbasis(rows, n * n, p)

def analyse_derivations(basis, p):
    C = struct(basis, p)
    n = len(C)
    Z = centre_basis(C, p)
    centre_dim = len(Z)
    db = derivation_basis(C, p)
    der_dim = len(db)
    inner_dim = n - centre_dim
    # verify every ad map lies in the derivation span, and derivations close under commutator
    def flatD(M):
        return [M[a][b] % p for a in range(n) for b in range(n)]
    def unflat(v):
        return [[v[a * n + b] % p for b in range(n)] for a in range(n)]
    def in_span(v, B):
        if not B:
            return all(x % p == 0 for x in v)
        return len(span_basis(B + [list(v)], n * n, p)) == len(span_basis(B, n * n, p))
    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    ads_in = True
    for e in ident:
        if not in_span(flatD(ad_matrix(C, e, p)), db):
            ads_in = False
    closed = True
    mats = [unflat(v) for v in db]
    for A in mats:
        for B in mats:
            commD = [[(sum(A[a][k] * B[k][b] for k in range(n)) - sum(B[a][k] * A[k][b] for k in range(n))) % p
                      for b in range(n)] for a in range(n)]
            if not in_span(flatD(commD), db):
                closed = False
    # independent re-verification: each basis derivation satisfies the Leibniz rule on all basis pairs
    leibniz_ok = True
    for v in db:
        D = unflat(v)
        for i in range(n):
            for j in range(n):
                lhs = [sum(D[l][m] * C[i][j][m] for m in range(n)) % p for l in range(n)]
                dei = [D[a][i] for a in range(n)]
                dej = [D[a][j] for a in range(n)]
                rhs = [(bracket_vec(C, dei, ident[j], p)[l] + bracket_vec(C, ident[i], dej, p)[l]) % p
                       for l in range(n)]
                if lhs != rhs:
                    leibniz_ok = False
    return {"dim": n, "centre_dim": centre_dim, "der_dim": der_dim,
            "inner_dim": inner_dim, "outer_dim": der_dim - inner_dim,
            "all_derivations_inner": der_dim == inner_dim,
            "ads_in_der": ads_in, "der_closed_under_commutator": closed,
            "leibniz_reverified": leibniz_ok}

def der_struct(C, p):
    # structure constants of Der(L) under the commutator bracket,
    # in the RREF derivation basis; every commutator re-expressed
    # via coords() (which asserts the basis is independent).
    db = derivation_basis(C, p)
    n = len(C)
    d = len(db)
    def unflat(v):
        return [[v[a * n + b] % p for b in range(n)] for a in range(n)]
    def flatD(M):
        return [M[a][b] % p for a in range(n) for b in range(n)]
    mats = [unflat(v) for v in db]
    Cd = []
    for i in range(d):
        row = []
        for j in range(d):
            commD = [[(sum(mats[i][a][k] * mats[j][k][b] for k in range(n))
                       - sum(mats[j][a][k] * mats[i][k][b] for k in range(n))) % p
                      for b in range(n)] for a in range(n)]
            row.append(coords(flatD(commD), db, p) if d else [])
        Cd.append(row)
    return db, Cd

def analyse_tower(basis, p):
    C = struct(basis, p)
    n = len(C)
    Z = centre_basis(C, p)
    centre_dim = len(Z)
    db, Cd = der_struct(C, p)
    d1 = len(db)
    inner1 = n - centre_dim
    # re-verify: bracket in Cd coordinates reproduces commutators
    reverified = True
    for i in range(d1):
        for j in range(d1):
            got = bracket_vec(Cd, [1 if t == i else 0 for t in range(d1)],
                              [1 if t == j else 0 for t in range(d1)], p)
            if got != Cd[i][j]:
                reverified = False
    Zder = centre_basis(Cd, p) if d1 else []
    Dder = derived_basis(Cd, p) if d1 else []
    centre_der = len(Zder)
    inner_der = d1 - centre_der
    capped = d1 > 9
    d2 = None
    if d1 and not capped:
        d2 = len(derivation_basis(Cd, p))
    complete_L = (centre_dim == 0 and d1 == inner1)
    complete_der = (d2 is not None and centre_der == 0 and d2 == d1)
    return {"dim": n, "centre_dim": centre_dim, "der_dim": d1,
            "inner_dim": inner1, "outer_dim": d1 - inner1,
            "der_centre_dim": centre_der, "der_derived_dim": len(Dder),
            "der_inner_dim": inner_der, "der2_dim": d2,
            "der2_capped": capped, "complete_L": complete_L,
            "complete_der": complete_der, "der_struct_reverified": reverified}
