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


def aut_count(C,p):
    import itertools
    n=len(C)
    vecs=list(itertools.product(range(p), repeat=n))
    def bracket(u,v):
        out=[0]*n
        for i in range(n):
            if u[i]==0: continue
            for j in range(n):
                if v[j]==0: continue
                cij=C[i][j]
                for k in range(n):
                    if cij[k]: out[k]=(out[k]+u[i]*v[j]*cij[k])%p
        return tuple(out)
    btab={(u,v):bracket(u,v) for u in vecs for v in vecs}
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    cnt=0
    for cols in itertools.product(vecs, repeat=n):
        if n==2:
            det=(cols[0][0]*cols[1][1]-cols[1][0]*cols[0][1])%p
            if det==0: continue
        elif n==3:
            a,b,c=cols
            det=(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%p
            if det==0: continue
        else:
            continue
        ok=True
        for (i,j) in pairs:
            lhs=btab[(cols[i],cols[j])]
            rhs=[0]*n
            for k in range(n):
                ck=C[i][j][k]
                if ck:
                    for r in range(n): rhs[r]=(rhs[r]+ck*cols[k][r])%p
            if lhs!=tuple(rhs): ok=False; break
        if ok: cnt+=1
    return cnt

def gl_order(n,p):
    o=1
    for i in range(n): o*=(p**n-p**i)
    return o

def analyse_aut(name,p):
    C=struct(ALG[name],p)
    return {"name":name,"p":p,"dim":len(C),"aut_order":aut_count(C,p)}


import itertools as _it

def _flat(M): return tuple(x for row in M for x in row)
def _det3(A, p):
    return (A[0][0] * (A[1][1] * A[2][2] - A[1][2] * A[2][1])
            - A[0][1] * (A[1][0] * A[2][2] - A[1][2] * A[2][0])
            + A[0][2] * (A[1][0] * A[2][1] - A[1][1] * A[2][0])) % p
def _inv3(A, p):
    di = pow(_det3(A, p), -1, p); cof = [[0] * 3 for _ in range(3)]
    for i in range(3):
        for j in range(3):
            rr = [r for r in range(3) if r != i]; cc = [c for c in range(3) if c != j]
            cof[i][j] = ((A[rr[0]][cc[0]] * A[rr[1]][cc[1]] - A[rr[0]][cc[1]] * A[rr[1]][cc[0]]) * (1 if (i + j) % 2 == 0 else -1)) % p
    return [[(cof[j][i] * di) % p for j in range(3)] for i in range(3)]
def _mm(A, B, p):
    return [[sum(A[i][k] * B[k][j] for k in range(3)) % p for j in range(3)] for i in range(3)]
def _coords_of(vec, bf, p):
    return tuple(coords(list(vec), [list(b) for b in bf], p))
def _tau_cols(p):
    bf = [_flat(b) for b in SL3]; out = []
    for B in SL3:
        T = [[(-B[j][i]) % p for j in range(3)] for i in range(3)]
        out.append(_coords_of(_flat(T), bf, p))
    return tuple(out)
def _check_aut(C, cols, p):
    n = 8
    for i in range(n):
        for j in range(n):
            lhs = tuple(bracket_vec(C, list(cols[i]), list(cols[j]), p))
            rhs = [0] * n
            for k in range(n):
                if C[i][j][k] % p:
                    for r in range(n): rhs[r] = (rhs[r] + C[i][j][k] * cols[k][r]) % p
            if tuple(rhs) != lhs: return False
    return True
def _centralizer_dim(p):
    rows = []
    for B in SL3:
        for i in range(3):
            for j in range(3):
                row = [0] * 9
                for k in range(3):
                    row[i * 3 + k] = (row[i * 3 + k] + B[k][j]) % p
                    row[k * 3 + j] = (row[k * 3 + j] - B[i][k]) % p
                rows.append(row)
    return 9 - rank(rows, p)
def _gl3(p): return (p ** 3 - 1) * (p ** 3 - p) * (p ** 3 - p ** 2)

def analyse518():
    expected = {}
    for p in (2, 3, 5, 7):
        C = struct(SL3, p); bf = [_flat(b) for b in SL3]
        rec = {"p": p, "gl3": _gl3(p), "centralizer_dim": _centralizer_dim(p)}
        rec["inner"] = _gl3(p) // (p - 1)
        tc = _tau_cols(p)
        rec["tau_aut"] = _check_aut(C, list(tc), p)
        if p in (2, 3):
            maps = set(); ngl = 0
            for t in _it.product(range(p), repeat=9):
                A = [list(t[i * 3:(i + 1) * 3]) for i in range(3)]
                if _det3(A, p) == 0: continue
                ngl += 1; Ai = _inv3(A, p)
                maps.add(tuple(_coords_of(_flat(_mm(_mm(A, B, p), Ai, p)), bf, p) for B in SL3))
            rec["gl3_enum"] = ngl; rec["inner_enum"] = len(maps)
            rec["tau_inner"] = tc in maps
            ms = sorted(maps)
            sample = ms if p == 2 else ms[:: max(1, len(ms) // 200)][:200]
            rec["conj_aut_checked"] = sum(1 for m in sample if _check_aut(C, list(m), p))
            rec["conj_aut_sample"] = len(sample)
        else:
            gens = []
            for (i, j) in _it.permutations(range(3), 2):
                for t in range(1, p):
                    A = [[1 if a == b else 0 for b in range(3)] for a in range(3)]; A[i][j] = t; gens.append(A)
            for t in range(2, p):
                A = [[1 if a == b else 0 for b in range(3)] for a in range(3)]; A[0][0] = t; gens.append(A)
            for perm in _it.permutations(range(3)):
                gens.append([[1 if perm[a] == b else 0 for b in range(3)] for a in range(3)])
            okc = 0
            for A in gens:
                if _det3(A, p) == 0: continue
                Ai = _inv3(A, p)
                cols = [_coords_of(_flat(_mm(_mm(A, B, p), Ai, p)), bf, p) for B in SL3]
                if _check_aut(C, cols, p): okc += 1
            rec["gen_checked"] = okc; rec["gen_total"] = len(gens)
            X0 = [[1, 0, 0], [0, 2, 0], [0, 0, (-3) % p]]
            rec["det_X0"] = _det3(X0, p)
            rec["det_neg_distinct"] = (rec["det_X0"] != (-rec["det_X0"]) % p)
        rec["lower_bound"] = 2 * rec["inner"]
        expected[str(p)] = rec
    return expected

def enumerate_aut_p2():
    p = 2; C = struct(SL3, p); N = 8
    vecs = list(_it.product(range(p), repeat=N))
    def bracket(u, v): return tuple(bracket_vec(C, list(u), list(v), p))
    def admat(u):
        cols = [bracket(u, tuple(1 if t == j else 0 for t in range(N))) for j in range(N)]
        return [[cols[j][i] for j in range(N)] for i in range(N)]
    def mmN(A, B): return [[sum(A[i][k] * B[k][j] for k in range(N)) % p for j in range(N)] for i in range(N)]
    def rk(rows): return rank([list(r) for r in rows], p)
    def iclass(u):
        A = admat(u); A2 = mmN(A, A); A3 = mmN(A2, A)
        return (rk(A), rk(A2), rk(A3))
    classes = {}
    for u in vecs: classes.setdefault(iclass(u), []).append(u)
    basis = [tuple(1 if t == i else 0 for t in range(N)) for i in range(N)]
    bclass = [iclass(b) for b in basis]
    rels = []
    for i in range(N):
        for j in range(i + 1, N):
            supp = tuple(k for k in range(N) if C[i][j][k] % p)
            if supp: rels.append((i, j, supp, tuple(C[i][j][k] % p for k in supp)))
    order = [6, 0, 1, 2, 3, 4, 5, 7]; cnt = [0]; nodes = [0]
    def dfs(assign):
        if len(assign) == N: cnt[0] += 1; return
        i = next(x for x in order if x not in assign)
        for cand in classes[bclass[i]]:
            if cand in assign.values(): continue
            new = dict(assign); new[i] = cand
            if rk(list(new.values())) != len(new): continue
            ok = True
            for (a, b, supp, coefs) in rels:
                if a in new and b in new and all(k in new for k in supp):
                    rhs = [0] * N
                    for k, c in zip(supp, coefs):
                        for r in range(N): rhs[r] = (rhs[r] + c * new[k][r]) % p
                    if tuple(rhs) != bracket(new[a], new[b]): ok = False; break
            if not ok: continue
            nodes[0] += 1; dfs(new)
    dfs({})
    return cnt[0], nodes[0]
