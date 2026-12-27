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

def _permute(C, perm, p):
    # structure constants under basis relabelling: new basis a = old perm[a]
    n = len(C)
    return [[[C[perm[a]][perm[b]][perm[c]] % p for c in range(n)]
             for b in range(n)] for a in range(n)]

def _greedy_order(C, p):
    n = len(C)
    rels = [(i, j, [k for k in range(n) if C[i][j][k] % p])
            for i in range(n) for j in range(n) if any(C[i][j][k] % p for k in range(n))]
    chosen, rest = [], list(range(n))
    while rest:
        best, bestscore = None, -1
        for k in rest:
            s = set(chosen) | {k}
            score = 0
            for (i, j, supp) in rels:
                if i in s and j in s and all(t in s for t in supp):
                    score += 2
                if supp == [k] and i in chosen and j in chosen:
                    score += 5
            if score > bestscore:
                best, bestscore = k, score
        chosen.append(best); rest.remove(best)
    return chosen

def aut_count(C, p):
    # |Aut(L)| exactly. Zero bracket: Aut = GL_n(F_p), counted by the
    # sequential independent-column product. Otherwise: backtracking
    # over basis images in a greedily reordered basis (Aut order is
    # basis-independent), checking every bracket relation as soon as
    # it is determined, and using the forcing rule: if [e_i,e_j] is a
    # nonzero multiple of e_k alone with i,j already placed, the
    # image of e_k is forced to coeff^-1 [phi e_i, phi e_j].
    n = len(C)
    if all(C[i][j][k] % p == 0 for i in range(n) for j in range(n) for k in range(n)):
        order = 1
        for k in range(n):
            order *= p**n - p**k
        return {"aut_order": order, "nodes": 0, "capped": False, "method": "gl_product"}
    perm = _greedy_order(C, p)
    C = _permute(C, perm, p)
    rels = []
    for i in range(n):
        for j in range(n):
            supp = [k for k in range(n) if C[i][j][k] % p]
            if supp:
                rels.append((i, j, supp))
    allvecs = []
    def gen(k, cur):
        if k == n:
            allvecs.append(tuple(cur)); return
        for a in range(p):
            cur.append(a); gen(k + 1, cur); cur.pop()
    gen(0, [])
    nonzero = [v for v in allvecs if any(v)]
    images = [None] * n
    state = {"count": 0, "nodes": 0}
    def lin_comb(coeffs):
        out = [0] * n
        for k, c in enumerate(coeffs):
            if c % p:
                for t in range(n):
                    out[t] = (out[t] + c * images[k][t]) % p
        return out
    def relations_ok(k):
        # every relation with i,j <= k and supp <= k must hold
        for (i, j, supp) in rels:
            if i <= k and j <= k and all(t <= k for t in supp):
                if lin_comb(C[i][j]) != bracket_vec(C, list(images[i]), list(images[j]), p):
                    return False
        return True
    def independent(k):
        return rank([list(images[t]) for t in range(k + 1)], p) == k + 1
    def forced(k):
        for (i, j, supp) in rels:
            if supp == [k] and i < k and j < k:
                c = C[i][j][k] % p
                bv = bracket_vec(C, list(images[i]), list(images[j]), p)
                inv = pow(c, -1, p)
                return tuple((x * inv) % p for x in bv)
        return None
    def bt(k):
        if k == n:
            state["count"] += 1; return
        f = forced(k)
        cand = [f] if f is not None else (nonzero if k else allvecs)
        for v in cand:
            if f is None:
                state["nodes"] += 1
            images[k] = v
            if any(v) and independent(k) and relations_ok(k):
                bt(k + 1)
            images[k] = None
    bt(0)
    return {"aut_order": state["count"], "nodes": state["nodes"],
            "capped": False, "method": "backtrack"}

def analyse_aut(basis, p):
    C = struct(basis, p)
    r = aut_count(C, p)
    Z = centre_basis(C, p)
    D = derived_basis(C, p)
    return {"dim": len(C), "centre_dim": len(Z), "derived_dim": len(D),
            "aut_order": r["aut_order"], "nodes": r["nodes"],
            "capped": r["capped"], "method": r["method"]}
