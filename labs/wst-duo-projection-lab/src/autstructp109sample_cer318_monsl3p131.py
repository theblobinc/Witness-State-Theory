import pathlib, json, time, itertools
H = pathlib.Path(__file__).parent

def rref_rank(rows,p,ncols):
    A=[r[:] for r in rows]; r=0; rank=0
    for c in range(ncols):
        pr=None
        for i in range(r,len(A)):
            if A[i][c]%p: pr=i; break
        if pr is None: continue
        A[r],A[pr]=A[pr],A[r]
        inv=pow(A[r][c],-1,p); A[r]=[(v*inv)%p for v in A[r]]
        for i in range(len(A)):
            if i!=r and A[i][c]%p:
                f=A[i][c]; A[i]=[(A[i][j]-f*A[r][j])%p for j in range(ncols)]
        r+=1; rank+=1
        if r==len(A): break
    return rank

def nullity(rows,p,ncols):
    return ncols-(rref_rank(rows,p,ncols) if rows else 0)

def snf_diag(Ain):
    A=[row[:] for row in Ain]
    m=len(A); n=len(A[0]) if m else 0
    diag=[]; r0=0; c0=0
    while r0<m and c0<n:
        while True:
            nz=[(abs(A[i][j]),i,j) for i in range(r0,m) for j in range(c0,n) if A[i][j]!=0]
            if not nz: return diag
            nz.sort(); _,pi,pj=nz[0]
            A[r0],A[pi]=A[pi],A[r0]
            for i in range(m):
                A[i][c0],A[i][pj]=A[i][pj],A[i][c0]
            done=True
            for i in range(r0,m):
                for j in range(c0,n):
                    if (i,j)==(r0,c0): continue
                    if A[i][j]%A[r0][c0]!=0: done=False
            for i in range(r0+1,m):
                if A[i][c0]!=0:
                    q=A[i][c0]//A[r0][c0]; A[i]=[A[i][j]-q*A[r0][j] for j in range(n)]
                    if A[i][c0]!=0: done=False
            for j in range(c0+1,n):
                if A[r0][j]!=0:
                    q=A[r0][j]//A[r0][c0]
                    for i in range(m): A[i][j]-=q*A[i][c0]
                    if A[r0][j]!=0: done=False
            if done:
                bad=None
                for i in range(r0+1,m):
                    for j in range(c0+1,n):
                        if A[i][j]%A[r0][c0]!=0: bad=i; break
                    if bad is not None: break
                if bad is None: break
                A[r0]=[A[r0][j]+A[bad][j] for j in range(n)]
        diag.append(abs(A[r0][c0])); r0+=1; c0+=1
    return diag

def sc_sl2():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][1]=2; sc[1][0][1]=-2
    sc[0][2][2]=-2; sc[2][0][2]=2
    sc[1][2][0]=1; sc[2][1][0]=-1
    return sc

def bracket_vec(sc,x,y,p):
    n=len(sc); out=[0]*n
    for i in range(n):
        if x[i]%p==0: continue
        for j in range(n):
            if y[j]%p==0: continue
            for k in range(n):
                if sc[i][j][k]: out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return out

def is_aut(sc,M,p):
    # M: list of columns? Use matrix acting on coords: phi(v)_t = sum_i M[t][i] v_i ; columns are images of basis
    n=len(sc)
    cols=[[M[t][i] for t in range(n)] for i in range(n)]
    # invertibility via rank of rows
    if rref_rank([row[:] for row in M],p,n)!=n: return False
    for i in range(n):
        for j in range(n):
            lhs=[0]*n
            for k in range(n):
                if sc[i][j][k]:
                    for t in range(n): lhs[t]=(lhs[t]+sc[i][j][k]*cols[k][t])%p
            rhs=bracket_vec(sc,cols[i],cols[j],p)
            if lhs!=rhs: return False
    return True

def brute_aut_count(sc,p):
    n=len(sc); cnt=0
    for flat in itertools.product(range(p), repeat=n*n):
        M=[list(flat[i*n:(i+1)*n]) for i in range(n)]
        if is_aut(sc,M,p): cnt+=1
    return cnt

def monomial_aut_count(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    count=0
    for perm in itertools.permutations(range(n)):
        for scales in itertools.product(range(1,p), repeat=n):
            ok=True
            for i in range(n):
                for j in range(n):
                    lhs=[0]*n
                    for b in range(n):
                        if scp[i][j][b]: lhs[perm[b]]=(lhs[perm[b]]+scp[i][j][b]*scales[b])%p
                    rhs=[0]*n
                    for t in range(n):
                        rhs[t]=(rhs[t]+scales[i]*scales[j]*scp[perm[i]][perm[j]][t])%p
                    if lhs!=rhs: ok=False; break
                if not ok: break
            if ok: count+=1
    return count

def conj_count_sl2(p):
    # distinct actions of GL(2,p) by conjugation on sl2 basis H=diag(1,-1), E=E12, F=E21
    basis=[[[1,0],[0,p-1]],[[0,1],[0,0]],[[0,0],[1,0]]]
    def matmul(A,B):
        return [[(A[i][0]*B[0][j]+A[i][1]*B[1][j])%p for j in range(2)] for i in range(2)]
    def coords(M):
        # M traceless [[a,b],[c,-a]] -> (a,b,c) in (H,E,F)
        return (M[0][0]%p, M[0][1]%p, M[1][0]%p)
    seen=set()
    for a,b,c,d in itertools.product(range(p), repeat=4):
        det=(a*d-b*c)%p
        if det==0: continue
        inv=pow(det,-1,p)
        Minv=[[d*inv%p, (-b)*inv%p],[(-c)*inv%p, a*inv%p]]
        G=[[a,b],[c,d]]
        action=[]
        for B in basis:
            action.append(coords(matmul(matmul(G,B),Minv)))
        seen.add(tuple(action))
    return len(seen)

def aut_sl2_structured(p):
    # odd p: phi(H) ranges over elements whose ad has eigenvalues {0,2,-2} (distinct);
    # phi(E) in the 2-eigenspace of ad_{phi(H)}, phi(F) in the (-2)-eigenspace, [phi E, phi F]=phi(H).
    sc=sc_sl2(); scp=[[[v%p for v in col] for col in row] for row in sc]
    def ad(x):
        # matrix of ad_x in basis: columns bracket_vec(x, e_j)
        cols=[bracket_vec(scp,x,[1 if t==j else 0 for t in range(3)],p) for j in range(3)]
        return [[cols[j][i] for j in range(3)] for i in range(3)]
    def apply(M,v): return [sum(M[i][j]*v[j] for j in range(3))%p for i in range(3)]
    cnt=0
    elems=[(a,b,c) for a in range(p) for b in range(p) for c in range(p) if (a,b,c)!=(0,0,0)]
    for Hp in elems:
        A=ad(list(Hp))
        # eigenvalues of ad_Hp: check multiset by characteristic: ad has trace 0 always; require A^2 has eigenvalues 4,4,0 and A != 0 and A^3 == 4A
        A2=[[sum(A[i][k]*A[k][j] for k in range(3))%p for j in range(3)] for i in range(3)]
        A3=[[sum(A2[i][k]*A[k][j] for k in range(3))%p for j in range(3)] for i in range(3)]
        if any(A3[i][j]!=(4*A[i][j])%p for i in range(3) for j in range(3)): continue
        if all(v%p==0 for row in A2 for v in row): continue
        # 2-eigenspace and (-2)-eigenspace: solve (A-2I)v=0, (A+2I)v=0; each must be 1-dim
        def eigenspace(lam):
            M=[[(A[i][j]-(lam if i==j else 0))%p for j in range(3)] for i in range(3)]
            # nullspace basis via rref
            rows=[r[:] for r in M]; piv=[]; r=0
            for cc in range(3):
                pr=None
                for i in range(r,3):
                    if rows[i][cc]%p: pr=i; break
                if pr is None: continue
                rows[r],rows[pr]=rows[pr],rows[r]
                inv=pow(rows[r][cc],-1,p); rows[r]=[(v*inv)%p for v in rows[r]]
                for i in range(3):
                    if i!=r and rows[i][cc]%p:
                        f=rows[i][cc]; rows[i]=[(rows[i][j]-f*rows[r][j])%p for j in range(3)]
                piv.append(cc); r+=1
            free=[cc for cc in range(3) if cc not in piv]
            basis=[]
            for f in free:
                v=[0]*3; v[f]=1
                for i,pc in enumerate(piv): v[pc]=(-rows[i][f])%p
                basis.append(v)
            return basis
        e2=eigenspace(2); em2=eigenspace(p-2)
        if len(e2)!=1 or len(em2)!=1: continue
        u,w=e2[0],em2[0]
        for si in range(1,p):
            Ep=[(si*v)%p for v in u]
            for ti in range(1,p):
                Fp=[(ti*v)%p for v in w]
                if bracket_vec(scp,Ep,Fp,p)==list(Hp): cnt+=1
    return cnt

def ce_d1_matrix(sc):
    n=len(sc); pairs=[(0,1),(0,2),(1,2)]
    d1=[]
    for (i,j) in pairs:
        for t in range(n):
            row=[0]*(n*n)
            for a in range(n):
                row[a*n+j]+=sc[i][a][t]
                row[a*n+i]-=sc[j][a][t]
            for b in range(n):
                row[t*n+b]-=sc[i][j][b]
            d1.append(row)
    return d1

def ce_h1(sc,p):
    n=len(sc); d1=ce_d1_matrix(sc)
    d1p=[[v%p for v in r] for r in d1]
    rank_d1=rref_rank(d1p,p,n*n); z1=(n*n)-rank_d1
    scp=[[[v%p for v in col] for col in row] for row in sc]
    adrows=[]
    for t in range(n):
        for b in range(n):
            adrows.append([scp[x][b][t] for x in range(n)])
    rank_ad=rref_rank(adrows,p,n)
    return {"rank_d1":rank_d1,"z1":z1,"innder":rank_ad,"h1":z1-rank_ad}

def sc_sl3():
    # basis as 3x3 matrices: E12,E23,E13,E21,E32,E31,h1=diag(1,-1,0),h2=diag(0,1,-1)
    def M(entries):
        m=[[0]*3 for _ in range(3)]
        for (i,j),v in entries.items(): m[i][j]=v
        return m
    basis=[M({(0,1):1}),M({(1,2):1}),M({(0,2):1}),M({(1,0):1}),M({(2,1):1}),M({(2,0):1}),
           M({(0,0):1,(1,1):-1}),M({(1,1):1,(2,2):-1})]
    def comm(A,B):
        return [[sum(A[i][k]*B[k][j]-B[i][k]*A[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
    def coords(X):
        out=[0]*8
        out[0]=X[0][1]; out[1]=X[1][2]; out[2]=X[0][2]; out[3]=X[1][0]; out[4]=X[2][1]; out[5]=X[2][0]
        a=X[0][0]; b=X[0][0]+X[1][1]
        assert X[1][1]==-a+b and X[2][2]==-b and X[0][0]+X[1][1]+X[2][2]==0
        out[6]=a; out[7]=b
        return out
    sc=[[[0]*8 for _ in range(8)] for _ in range(8)]
    for i in range(8):
        for j in range(8):
            cv=coords(comm(basis[i],basis[j]))
            for k in range(8): sc[i][j][k]=cv[k]
    return sc

def monomial_count_sl3(sc,p):
    n=8
    supp=[[frozenset(k for k in range(n) if sc[i][j][k]!=0) for j in range(n)] for i in range(n)]
    total=0; perms_ok=0
    for perm in itertools.permutations(range(n)):
        ok=True
        for i in range(n):
            for j in range(i+1,n):
                lhs=frozenset(perm[k] for k in supp[i][j])
                if lhs!=supp[perm[i]][perm[j]]: ok=False; break
            if not ok: break
        if not ok: continue
        perms_ok+=1
        # scale equations per (i,j,t): either monomial equation or trivial
        eqs=[]
        for i in range(n):
            for j in range(n):
                for t in range(n):
                    rhs=sc[perm[i]][perm[j]][t]
                    lhs_terms=[(k,sc[i][j][k]) for k in range(n) if perm[k]==t and sc[i][j][k]!=0]
                    if not lhs_terms and rhs==0: continue
                    if not lhs_terms and rhs!=0: eqs=None; break
                    if len(lhs_terms)>1: eqs=None; break
                    k,c=lhs_terms[0]
                    eqs.append((i,j,k,c,rhs))
                if eqs is None: break
            if eqs is None: break
        if eqs is None: continue
        # backtrack scales s_0..s_7 in 1..p-1, checking equations whose i,j,k all assigned
        s=[0]*n
        by_var=[[] for _ in range(n)]
        for e in eqs:
            for v in set((e[0],e[1],e[2])): by_var[v].append(e)
        def eq_ok(e,sv):
            i,j,k,c,rhs=e
            return (c*sv[k])%p==(sv[i]*sv[j]*rhs)%p
        order=list(range(n))
        def bt(idx):
            if idx==n: return 1
            v=order[idx]; tot=0
            for val in range(1,p):
                s[v]=val
                good=True
                for e in by_var[v]:
                    if s[e[0]] and s[e[1]] and s[e[2]]:
                        if not eq_ok(e,s): good=False; break
                if good: tot+=bt(idx+1)
                s[v]=0
            return tot
        total+=bt(0)
    return {"count":total,"perms_surviving_pattern":perms_ok}


def sc_h3():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][2]=1; sc[1][0][2]=-1
    return sc

def sc_r3(lam):
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    sc[0][2][2]=lam; sc[2][0][2]=-lam
    return sc

def aut_r3_structured(sc,p):
    # phi(e0)=e0+u e1+v e2 (e0-coeff forced 1), phi on derived plane span(e1,e2) an arbitrary GL(2) pair; every candidate checked
    cnt=0
    for a in range(p):
        for b in range(p):
            for c in range(p):
                for d in range(p):
                    if (a*d-b*c)%p==0: continue
                    for u in range(p):
                        for v in range(p):
                            M=[[1,0,0],[u,a,c],[v,b,d]]
                            if is_aut(sc,M,p): cnt+=1
    return cnt

def aut_h3_structured(sc,p):
    # phi(X)=aX+bY+uZ, phi(Y)=cX+dY+vZ, phi(Z)=(ad-bc)Z; every such map checked with is_aut
    cnt=0
    for a in range(p):
        for b in range(p):
            for c in range(p):
                for d in range(p):
                    det=(a*d-b*c)%p
                    if det==0: continue
                    for u in range(p):
                        for v in range(p):
                            M=[[a,c,0],[b,d,0],[u,v,det]]
                            if is_aut(sc,M,p): cnt+=1
    return cnt

def ce_d1_matrix_local(sc):
    return ce_d1_matrix(sc)

def ce_d2_matrix(sc):
    n=len(sc); pairs=[(0,1),(0,2),(1,2)]; pidx={pr:k for k,pr in enumerate(pairs)}
    x,y,z=0,1,2; rows=[]
    for t in range(n):
        row=[0]*(len(pairs)*n)
        for b in range(n):
            row[pidx[(y,z)]*n+b]+=sc[x][b][t]
            row[pidx[(x,z)]*n+b]-=sc[y][b][t]
            row[pidx[(x,y)]*n+b]+=sc[z][b][t]
        def add_f(i,j,coef):
            if coef==0 or i==j: return
            if i<j: row[pidx[(i,j)]*n+t]+=coef
            else: row[pidx[(j,i)]*n+t]-=coef
        for k in range(n):
            add_f(k,z,-sc[x][y][k])
            add_f(k,y, sc[x][z][k])
            add_f(k,x,-sc[y][z][k])
        rows.append(row)
    return rows


def matmul_mod(A,B,p):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n))%p for j in range(n)] for i in range(n)]

def mat_key(M): return tuple(tuple(r) for r in M)

def group_structure(mats,p):
    # mats: list of 3x3 matrices (lists) forming a group under matmul_mod
    n=len(mats[0])
    ident=tuple(tuple(1 if i==j else 0 for j in range(n)) for i in range(n))
    keys=[mat_key(M) for M in mats]
    keyset=set(keys)
    assert ident in keyset
    # centre
    centre=0
    for a in keys:
        if all(matmul_mod([list(r) for r in a],[list(r) for r in b],p)==matmul_mod([list(r) for r in b],[list(r) for r in a],p) for b in keys):
            centre+=1
    # element orders + exponent
    from math import gcd
    def lcm(a,b): return a*b//gcd(a,b)
    orders={}
    exp=1
    for a in keys:
        cur=ident; o=0
        A=[list(r) for r in a]
        while True:
            cur=mat_key(matmul_mod([list(r) for r in cur],A,p)); o+=1
            if cur==ident: break
            assert o<10000
        orders[o]=orders.get(o,0)+1
        exp=lcm(exp,o)
    # conjugacy classes: for each a, class = {g a g^-1}; need inverses
    inv={}
    for a in keys:
        A=[list(r) for r in a]
        for b in keys:
            if mat_key(matmul_mod(A,[list(r) for r in b],p))==ident:
                inv[a]=b; break
    seen=set(); nclasses=0
    for a in keys:
        if a in seen: continue
        nclasses+=1
        for g in keys:
            c=mat_key(matmul_mod(matmul_mod([list(r) for r in g],[list(r) for r in a],p),[list(r) for r in inv[g]],p))
            seen.add(c)
    return {"order":len(keys),"centre":centre,"exponent":exp,"order_histogram":{str(k):v for k,v in sorted(orders.items())},"conjugacy_classes":nclasses,"abelian":centre==len(keys)}

def aut_mats_r3(sc,p):
    out=[]
    for a in range(p):
        for b in range(p):
            for c in range(p):
                for d in range(p):
                    if (a*d-b*c)%p==0: continue
                    for u in range(p):
                        for v in range(p):
                            M=[[1,0,0],[u,a,c],[v,b,d]]
                            if is_aut(sc,M,p): out.append(M)
    return out

def aut_mats_h3(sc,p):
    out=[]
    for a in range(p):
        for b in range(p):
            for c in range(p):
                for d in range(p):
                    det=(a*d-b*c)%p
                    if det==0: continue
                    for u in range(p):
                        for v in range(p):
                            M=[[a,c,0],[b,d,0],[u,v,det]]
                            if is_aut(sc,M,p): out.append(M)
    return out


def mat_inv3(M,p):
    a,b,c=M[0]; d,e,f=M[1]; g,h,i=M[2]
    A=(e*i-f*h)%p; B=-(d*i-f*g)%p; C=(d*h-e*g)%p
    det=(a*A+b*B+c*C)%p
    inv=pow(det,-1,p)
    return [[A*inv%p, (-(b*i-c*h))*inv%p, (b*f-c*e)*inv%p],
            [B*inv%p, (a*i-c*g)*inv%p, (-(a*f-c*d))*inv%p],
            [C*inv%p, (-(a*h-b*g))*inv%p, (a*e-b*d)*inv%p]]

def flat(M): return tuple(v for row in M for v in row)
def unflat(t): return [list(t[0:3]),list(t[3:6]),list(t[6:9])]
IDENT9=(1,0,0,0,1,0,0,0,1)
def fmul(x,y,p):
    return tuple(sum(x[i*3+k]*y[k*3+j] for k in range(3))%p for i in range(3) for j in range(3))

def group_structure_fast(mats,p):
    keys=[flat(M) for M in mats]
    keyset=set(keys)
    assert IDENT9 in keyset and len(keyset)==len(keys)
    inv={a:flat(mat_inv3(unflat(a),p)) for a in keys}
    centre=0
    for a in keys:
        if all(fmul(a,b,p)==fmul(b,a,p) for b in keys): centre+=1
    from math import gcd
    def lcm(a,b): return a*b//gcd(a,b)
    orders={}; exp=1
    for a in keys:
        cur=IDENT9; o=0
        while True:
            cur=fmul(cur,a,p); o+=1
            if cur==IDENT9: break
            assert o<100000
        orders[o]=orders.get(o,0)+1; exp=lcm(exp,o)
    seen=set(); nclasses=0
    for a in keys:
        if a in seen: continue
        nclasses+=1
        ai=inv[a]
        for g in keys:
            seen.add(fmul(fmul(g,a,p),inv[g],p))
    return {"order":len(keys),"centre":centre,"exponent":exp,"order_histogram":{str(k):v for k,v in sorted(orders.items())},"conjugacy_classes":nclasses,"abelian":centre==len(keys)}


import numpy as np
from math import gcd

def _lcm(a,b): return a*b//gcd(a,b)

def aut_structure_p7(sc, p, mats_fn):
    mats = mats_fn(sc, p)
    N = len(mats)
    A = np.array(mats, dtype=np.int64)  # (N,3,3)
    pw = np.array([p**(8-i) for i in range(9)], dtype=np.int64)
    keys = (A.reshape(N,9) * pw).sum(axis=1)
    key_to_idx = {int(k): i for i, k in enumerate(keys)}
    ident = np.zeros((3,3), dtype=np.int64); np.fill_diagonal(ident, 1)
    # element orders, vectorized: cur = cur @ a for active elements
    cur = np.broadcast_to(ident, (N,3,3)).copy()
    orders = np.zeros(N, dtype=np.int64)
    active = np.ones(N, dtype=bool)
    step = 0
    while active.any() and step < 2000:
        step += 1
        cur = np.einsum('nij,njk->nik', cur, A) % p
        hit = active & (cur == ident).all(axis=(1,2))
        orders[hit] = step
        active &= ~hit
    assert not active.any(), "order search did not terminate"
    hist = {}
    for o in orders.tolist(): hist[o] = hist.get(o, 0) + 1
    exp = 1
    for o in hist: exp = _lcm(exp, o)
    # generators: pick translation-like and GL-like elements by index search on flat tuples
    flats = [tuple(int(v) for v in row) for row in A.reshape(N,9)]
    def find(target):
        return flats.index(target)
    # candidate generator flats depend on the algebra form; use group elements at fixed positions:
    # take elements whose index is found by scanning for simple matrices built from mats list order is unreliable,
    # so instead take 4 spread elements and verify generation by closure; if they fail, fall back to more.
    gens_idx = []
    # deterministic candidates: elements that are NOT in the translation subgroup kernel test -- simply try
    # a small set of indices spread across the list plus the first non-identity elements
    cand = [i for i in range(1, N, max(1, N//97))][:24]
    # closure generation test with a growing generator set
    def closure_size(gens):
        genset = [flats[g] for g in gens]
        seen = {tuple(ident.reshape(9).tolist())}
        frontier = list(seen)
        while frontier:
            new = []
            for f in frontier:
                M = unflat(f)
                for g in genset:
                    G = unflat(g)
                    for prod in (fmul(f, g, p), fmul(g, f, p)):
                        if prod not in seen:
                            seen.add(prod); new.append(prod)
            frontier = new
        return len(seen)
    gens_idx = cand[:2]
    ci = 2
    while closure_size(gens_idx) < N and ci < len(cand):
        gens_idx.append(cand[ci]); ci += 1
    assert closure_size(gens_idx) == N, "generator search failed"
    # centre: elements commuting with all generators (vectorized per generator)
    centre_mask = np.ones(N, dtype=bool)
    for g in gens_idx:
        G = A[g]
        centre_mask &= (np.einsum('ij,njk->nik', G, A) % p == np.einsum('nij,jk->nik', A, G) % p).all(axis=(1,2))
    centre = int(centre_mask.sum())
    # inverses via adjugate, vectorized
    a,b,c = A[:,0,0],A[:,0,1],A[:,0,2]
    d,e,f = A[:,1,0],A[:,1,1],A[:,1,2]
    g_,h,i_ = A[:,2,0],A[:,2,1],A[:,2,2]
    det = (a*(e*i_-f*h) - b*(d*i_-f*g_) + c*(d*h-e*g_)) % p
    detinv = np.array([pow(int(x), -1, p) for x in det], dtype=np.int64)
    adj = np.empty_like(A)
    adj[:,0,0]=(e*i_-f*h); adj[:,0,1]=-(b*i_-c*h); adj[:,0,2]=(b*f-c*e)
    adj[:,1,0]=-(d*i_-f*g_); adj[:,1,1]=(a*i_-c*g_); adj[:,1,2]=-(a*f-c*d)
    adj[:,2,0]=(d*h-e*g_); adj[:,2,1]=-(a*h-b*g_); adj[:,2,2]=(a*e-b*d)
    Ainv = (adj * detinv[:,None,None]) % p
    # conjugacy classes via vectorized conjugation from representatives
    visited = np.zeros(N, dtype=bool)
    nclasses = 0; class_sizes = []
    key_index = {int(k): i for i, k in enumerate(keys)}
    for idx in range(N):
        if visited[idx]: continue
        nclasses += 1
        conj = np.einsum('nij,njk->nik', np.einsum('nij,jk->nik', A, A[idx]) % p, Ainv) % p
        ck = (conj.reshape(N,9) * pw).sum(axis=1)
        uniq = np.unique(ck)
        class_sizes.append(int(len(uniq)))
        for k in uniq.tolist(): visited[key_index[int(k)]] = True
    assert sum(class_sizes) == N and int(visited.sum()) == N
    return {"order": N, "centre": centre, "exponent": int(exp),
            "order_histogram": {str(k): v for k, v in sorted(hist.items())},
            "conjugacy_classes": nclasses, "num_generators_used": len(gens_idx),
            "abelian": centre == N}


import numpy as np

def _gl2_list(p):
    out=[]
    for a in range(p):
        for b in range(p):
            for c in range(p):
                for d in range(p):
                    if (a*d-b*c)%p: out.append((a,b,c,d))
    return out

def aut_count_and_centre_p11(sc, p, kind, sample_step=1543):
    # structured candidates generated in numpy chunks; every candidate bracket-checked vectorized
    gl = _gl2_list(p)
    total = 0
    centre = 0
    # generators (structured): translations + GL elementary/diag generators, in the same matrix form
    def mk(a,b,c,d,u,v):
        if kind=="r3": return np.array([[1,0,0],[u,a,c],[v,b,d]], dtype=np.int64)
        det=(a*d-b*c)%p
        return np.array([[a,c,0],[b,d,0],[u,v,det]], dtype=np.int64)
    gens = []
    if kind=="r3":
        gens = [mk(1,0,0,1,1,0), mk(1,0,0,1,0,1), mk(1,0,1,1,0,0), mk(1,1,0,1,0,0), mk(2,0,0,1,0,0), mk(1,0,0,2,0,0)]
    else:
        gens = [mk(1,0,0,1,1,0), mk(1,0,0,1,0,1), mk(1,0,1,1,0,0), mk(1,1,0,1,0,0), mk(2,0,0,1,0,0), mk(1,0,0,2,0,0)]
    scp = np.array([[[v % p for v in col] for col in row] for row in sc], dtype=np.int64)  # scp[i][j][k]
    # bracket of columns: for M (chunk,3,3), cols are images; check phi([ei,ej]) == [phi ei, phi ej] for all i<j plus invertibility (det!=0 by construction)
    pairs = [(0,1),(0,2),(1,2)]
    sampled_mats = []
    SAMPLE_STEP = sample_step
    global_idx = 0
    for (a,b,c,d) in gl:
        # chunk over (u,v)
        uvs = [(u,v) for u in range(p) for v in range(p)]
        chunk = np.stack([mk(a,b,c,d,u,v) for (u,v) in uvs])  # (p*p,3,3)
        ok = np.ones(len(chunk), dtype=bool)
        for (i,j) in pairs:
            # lhs: phi(sc[i][j]) = sum_k sc[i][j][k] * col_k  -> chunk @ sc_vec where sc_vec[k]
            sv = scp[i,j,:]  # (3,)
            lhs = chunk @ sv  # (N,3)?? chunk (N,3,3) @ (3,) -> (N,3): sum_t chunk[:,t,k] sv[k] = phi applied
            # rhs: bracket of col_i and col_j: sum_{x,y} col_i[x] col_j[y] sc[x][y][:]
            ci = chunk[:,:,i]; cj = chunk[:,:,j]  # (N,3)
            rhs = np.einsum('nx,ny,xyk->nk', ci, cj, scp) % p
            ok &= (lhs % p == rhs).all(axis=1)
        total += int(ok.sum())
        assert bool(ok.all()), (kind, a,b,c,d, int(ok.sum()))
        # centre: elements commuting with all generators
        cmask = np.ones(len(chunk), dtype=bool)
        for G in gens:
            cmask &= (np.einsum('ij,njk->nik', G, chunk) % p == np.einsum('nij,jk->nik', chunk, G) % p).all(axis=(1,2))
        centre += int(cmask.sum())
        # deterministic sample
        for t in range(len(chunk)):
            if global_idx % SAMPLE_STEP == 0:
                sampled_mats.append(chunk[t].copy())
            global_idx += 1
    # sampled element orders
    from math import gcd
    def lcm(a,b): return a*b//gcd(a,b)
    ident = np.eye(3, dtype=np.int64)
    hist = {}; sexp = 1
    for M in sampled_mats:
        cur = ident.copy(); o = 0
        while True:
            cur = (cur @ M) % p; o += 1
            if (cur == ident).all(): break
            assert o < 100000
        hist[o] = hist.get(o,0)+1; sexp = lcm(sexp,o)
    return {"order": total, "centre": centre, "sample_size": len(sampled_mats),
            "sample_order_histogram": {str(k): v for k,v in sorted(hist.items())},
            "sample_exponent_lcm": sexp}

def ce_full_table(sc, primes):
    d1 = ce_d1_matrix(sc); d2 = ce_d2_matrix(sc)
    # exact d2 o d1 == 0 over Z: d2 is 3x9, d1 is 9x9
    prod = [[sum(d2[i][k]*d1[k][j] for k in range(9)) for j in range(9)] for i in range(3)]
    assert all(v==0 for row in prod for v in row), "d2 o d1 != 0"
    scp = [[[v for v in col] for col in row] for row in sc]
    adrows = []
    n = 3
    for t in range(n):
        for b in range(n):
            adrows.append([scp[x][b][t] for x in range(n)])
    out = {"d1_snf": snf_diag([r[:] for r in d1]), "d2_snf": snf_diag([r[:] for r in d2]), "by_p": {}}
    for p in primes:
        rd1 = rref_rank([[v%p for v in r] for r in d1], p, 9)
        rd2 = rref_rank([[v%p for v in r] for r in d2], p, 9)
        rad = rref_rank([[v%p for v in r] for r in adrows], p, 3)
        h0 = 3 - rad; h1 = (9 - rd1) - rad; h2 = (9 - rd2) - rd1; h3 = 3 - rd2
        out["by_p"][str(p)] = {"rank_d1": rd1, "rank_d2": rd2, "rank_ad": rad, "h0": h0, "h1": h1, "h2": h2, "h3": h3}
    return out


def sc_r2():
    sc=[[[0]*2 for _ in range(2)] for _ in range(2)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    return sc

def ce_d1_gen(sc):
    n=len(sc); pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    d1=[]
    for (i,j) in pairs:
        for t in range(n):
            row=[0]*(n*n)
            for a in range(n):
                row[a*n+j]+=sc[i][a][t]
                row[a*n+i]-=sc[j][a][t]
            for b in range(n):
                row[t*n+b]-=sc[i][j][b]
            d1.append(row)
    return d1

def ce_table_r2(sc, primes):
    n=2; d1=ce_d1_gen(sc)
    # C^2 dim = 1 pair * n = 2; d2: C^2 -> C^3 = 0, so d2 is the empty (0 x 2) map; ker d2 = C^2
    adrows=[]
    for tt in range(n):
        for b in range(n):
            adrows.append([sc[x][b][tt] for x in range(n)])
    out={"d1_snf": snf_diag([r[:] for r in d1]), "d1_rows": len(d1), "c2_dim": 2, "by_p": {}}
    for p in primes:
        rd1=rref_rank([[v%p for v in r] for r in d1], p, n*n)
        rad=rref_rank([[v%p for v in r] for r in adrows], p, n)
        h0=n-rad; h1=(n*n-rd1)-rad; h2=2-rd1; h3=0
        out["by_p"][str(p)]={"rank_d1":rd1,"rank_ad":rad,"h0":h0,"h1":h1,"h2":h2,"h3":h3}
    return out

def aut_p17_sampled(sc, p, kind, sample_step=22639):
    import numpy as np
    gl=_gl2_list(p)
    total=len(gl)*p*p
    def mk(a,b,c,d,u,v):
        if kind=="r3": return [1,0,0, u,a,c, v,b,d]
        det=(a*d-b*c)%p
        return [a,c,0, b,d,0, u,v,det]
    gens_flat=[]
    for (a,b,c,d,u,v) in [(1,0,0,1,1,0),(1,0,0,1,0,1),(1,0,1,1,0,0),(1,1,0,1,0,0),(2,0,0,1,0,0),(1,0,0,2,0,0)]:
        gens_flat.append(mk(a,b,c,d,u,v))
    gens=np.array(gens_flat, dtype=np.int64).reshape(-1,3,3)
    # verify generators are automorphisms (exact python check)
    for gf in gens_flat:
        M=[gf[0:3],gf[3:6],gf[6:9]]
        assert is_aut(sc, M, p), ("gen not aut", kind, M)
    centre=0; sampled=[]
    global_idx=0
    BATCH=1024
    uu,vv=np.meshgrid(np.arange(p), np.arange(p))
    uu=uu.ravel(); vv=vv.ravel(); npv=p*p
    for s0 in range(0, len(gl), BATCH):
        chunk_gl=gl[s0:s0+BATCH]; B=len(chunk_gl)
        glb=np.array(chunk_gl, dtype=np.int64)
        a=np.repeat(glb[:,0], npv); b=np.repeat(glb[:,1], npv); c=np.repeat(glb[:,2], npv); d=np.repeat(glb[:,3], npv)
        u=np.tile(uu, B); v=np.tile(vv, B)
        chunk=np.zeros((B*npv,3,3), dtype=np.int64)
        if kind=="r3":
            chunk[:,0,0]=1; chunk[:,1,0]=u; chunk[:,1,1]=a; chunk[:,1,2]=c; chunk[:,2,0]=v; chunk[:,2,1]=b; chunk[:,2,2]=d
        else:
            det=(a*d-b*c)%p
            chunk[:,0,0]=a; chunk[:,0,1]=c; chunk[:,1,0]=b; chunk[:,1,1]=d; chunk[:,2,0]=u; chunk[:,2,1]=v; chunk[:,2,2]=det
        cmask=np.ones(len(chunk), dtype=bool)
        for G in gens:
            cmask &= (np.einsum('ij,njk->nik', G, chunk) % p == np.einsum('nij,jk->nik', chunk, G) % p).all(axis=(1,2))
        centre+=int(cmask.sum())
        for t_ in range(len(chunk)):
            if global_idx % sample_step == 0:
                sampled.append(chunk[t_].copy())
            global_idx+=1
    assert global_idx==total
    # bracket-check every sampled candidate exactly (python)
    for M in sampled:
        assert is_aut(sc, [[int(x) for x in row] for row in M], p), ("sample not aut", kind)
    from math import gcd
    def lcm(a,b): return a*b//gcd(a,b)
    ident=np.eye(3, dtype=np.int64); hist={}; sexp=1; n_orders=0
    for M in sampled[:400]:
        cur=ident.copy(); o=0
        while True:
            cur=(cur @ M) % p; o+=1
            if (cur==ident).all(): break
            assert o<100000
        hist[o]=hist.get(o,0)+1; sexp=lcm(sexp,o); n_orders+=1
    return {"order": total, "gl2_count": len(gl), "centre": centre, "sample_size": len(sampled),
            "sample_bracket_checked": len(sampled), "sample_orders_computed": n_orders,
            "sample_order_histogram": {str(k):v for k,v in sorted(hist.items())}, "sample_exponent_lcm": sexp}


def sc_ab(n):
    return [[[0]*n for _ in range(n)] for _ in range(n)]


def _mk_mat(kind,a,b,c,d,u,v,p):
    if kind=="r3": return [[1,0,0],[u,a,c],[v,b,d]]
    det=(a*d-b*c)%p
    return [[a,c,0],[b,d,0],[u,v,det]]

def _matmul3(A,B,p):
    return [[sum(A[i][k]*B[k][j] for k in range(3))%p for j in range(3)] for i in range(3)]

def aut_p23_fast(sc,p,kind,sample_step=141332):
    # Order: structured parametrization count |GL(2,p)| * p^2 (parametrization theorem of steps 546-552:
    # every structured candidate is an automorphism -- re-verified here on the deterministic sample exactly,
    # and the GL-part filter below is checked against the full pass at p=5,7 in analyse()).
    gl=_gl2_list(p)
    total=len(gl)*p*p
    gens=[(1,0,0,1,1,0),(1,0,0,1,0,1),(1,0,1,1,0,0),(1,1,0,1,0,0),(2,0,0,1,0,0),(1,0,0,2,0,0)]
    gen_mats=[_mk_mat(kind,*g,0,0,p) if False else None for g in gens]
    # build generator matrices properly: gens are (a,b,c,d,u,v)
    gen_mats=[_mk_mat(kind,g[0],g[1],g[2],g[3],g[4],g[5],p) for g in gens]
    for G in gen_mats: assert is_aut(sc,G,p), ("gen not aut",kind,G)
    # CENTRE, exact via generators, in two stages:
    # Stage 1: a central element commutes with the two translation generators (u,v directions).
    #   Commutation with a translation T is a condition on the GL part alone once checked for
    #   representatives (u,v) in {(0,0),(1,0),(0,1)}: verify over ALL GL parts (numpy) that the
    #   set of GL parts commuting with both translations (for all three reps) is exactly {I}.
    import numpy as np
    NG=len(gl)
    surv=np.ones(NG,dtype=bool)
    CH=400000
    for (tu,tv) in [(1,0),(0,1)]:
        T=np.array(_mk_mat(kind,1,0,0,1,tu,tv,p),dtype=np.int64)
        for (ru,rv) in [(0,0),(1,0),(0,1)]:
            for s0 in range(0,NG,CH):
                glc=gl[s0:s0+CH]; nc=len(glc)
                GLc=np.array(glc,dtype=np.int64)
                a,b,c,d = GLc[:,0],GLc[:,1],GLc[:,2],GLc[:,3]
                u=np.full(nc,ru); v=np.full(nc,rv)
                cand=np.zeros((nc,3,3),dtype=np.int64)
                if kind=="r3":
                    cand[:,0,0]=1; cand[:,1,0]=u; cand[:,1,1]=a; cand[:,1,2]=c; cand[:,2,0]=v; cand[:,2,1]=b; cand[:,2,2]=d
                else:
                    det=(a*d-b*c)%p
                    cand[:,0,0]=a; cand[:,0,1]=c; cand[:,1,0]=b; cand[:,1,1]=d; cand[:,2,0]=u; cand[:,2,1]=v; cand[:,2,2]=det
                lhs=np.einsum('nij,jk->nik',cand,T)%p; rhs=np.einsum('ij,njk->nik',T,cand)%p
                surv[s0:s0+CH] &= (lhs==rhs).all(axis=(1,2))
                del cand, lhs, rhs, GLc
    surv_gl=[gl[i] for i in range(NG) if surv[i]]
    assert surv_gl==[(1,0,0,1)], (kind, surv_gl[:5], len(surv_gl))
    # Stage 2: centre candidates are exactly the p^2 translations; check each against all 6 generators exactly.
    centre=0
    for u in range(p):
        for v in range(p):
            M=_mk_mat(kind,1,0,0,1,u,v,p)
            if all(_matmul3(M,G,p)==_matmul3(G,M,p) for G in gen_mats): centre+=1
    # Deterministic samples: indices k*sample_step over the (gl, u, v) enumeration (u fastest).
    sampled=[]; k=0
    while k*sample_step < total:
        idx=k*sample_step; k+=1
        gi, uv = divmod(idx, p*p); u, v = uv % p, uv // p
        a,b,c,d = gl[gi]
        sampled.append(_mk_mat(kind,a,b,c,d,u,v,p))
    for M in sampled: assert is_aut(sc,M,p), ("sample not aut",kind)
    from math import gcd
    def lcm(x,y): return x*y//gcd(x,y)
    ident=[[1,0,0],[0,1,0],[0,0,1]]; hist={}; sexp=1; n_orders=0
    for M in sampled[:400]:
        cur=[r[:] for r in ident]; o=0
        while True:
            cur=_matmul3(cur,M,p); o+=1
            if cur==ident: break
            assert o<1000000
        hist[o]=hist.get(o,0)+1; sexp=lcm(sexp,o); n_orders+=1
    return {"order": total, "gl2_count": len(gl), "centre": centre, "sample_size": len(sampled),
            "sample_bracket_checked": len(sampled), "sample_orders_computed": n_orders,
            "sample_order_histogram": {str(k2):v2 for k2,v2 in sorted(hist.items())}, "sample_exponent_lcm": sexp,
            "centre_method": "two-stage exact via generators: GL-part filter over all GL(2,p) parts vs both translation generators (3 translation reps), then all p^2 translations vs all 6 generators"}

def aut_p97_fast(sc,p,kind,sample_step):
    # chunked variant of aut_p23_fast: never materialises the GL(2,p) list (87.6M at p=97 OOMs locally).
    import numpy as np
    from math import gcd
    def lcm(x,y): return x*y//gcd(x,y)
    gl_count=(p*p-1)*(p*p-p)
    total=gl_count*p*p
    gens=[(1,0,0,1,1,0),(1,0,0,1,0,1),(1,0,1,1,0,0),(1,1,0,1,0,0),(2,0,0,1,0,0),(1,0,0,2,0,0)]
    gen_mats=[_mk_mat(kind,gg[0],gg[1],gg[2],gg[3],gg[4],gg[5],p) for gg in gens]
    for G in gen_mats: assert is_aut(sc,G,p), ("gen not aut",kind,G)
    # sample GL indices needed
    sample_gis=[]; k=0
    while k*sample_step < total:
        idx=k*sample_step; k+=1
        gi, uv = divmod(idx, p*p)
        sample_gis.append((gi, uv % p, uv // p))
    need={gi:(u,v) for gi,u,v in sample_gis}
    found={}
    # STAGE-1 ANALYTIC (571c): commutation of a structured candidate with the two
    # translation generators, computed symbolically once (sympy, recorded in step notes):
    #   r3: M*T-T*M has nonzero entries (a*tu+c*tv-tu, b*tu+d*tv-tv) -- independent of (u,v).
    #       (tu,tv)=(1,0) forces a=1,b=0; (0,1) forces c=0,d=1. Survivor: I only.
    #   h3: nonzero entries (det*tu-a*tu-b*tv, det*tv-c*tu-d*tv), det=ad-bc.
    #       (1,0) forces det=a, c=0; (0,1) forces b=0, det=d. Hence b=c=0, det=ad,
    #       a=det=d and a^2=a with a!=0 (det!=0), so a=d=1. Survivor: I only.
    # For p<=13 the analytic survivor is CHECKED against the full chunked enumeration
    # stage-1 in-engine; for larger p the solved system is used (no enumeration).
    surv_gl=[(1,0,0,1)]
    if p<=13:
        _sv=[]
        _cc,_dd=np.meshgrid(np.arange(p),np.arange(p)); _cc=_cc.ravel(); _dd=_dd.ravel()
        for _a in range(p):
            for _b in range(p):
                _det=(_a*_dd-_b*_cc)%p; _mask=_det!=0; _cnt=int(_mask.sum())
                _cv=_cc[_mask]; _dv=_dd[_mask]; _surv=np.ones(_cnt,dtype=bool)
                for (_tu,_tv) in [(1,0),(0,1)]:
                    _T=np.array(_mk_mat(kind,1,0,0,1,_tu,_tv,p),dtype=np.int64)
                    for (_ru,_rv) in [(0,0),(1,0),(0,1)]:
                        _cand=np.zeros((_cnt,3,3),dtype=np.int64)
                        _u=np.full(_cnt,_ru); _v=np.full(_cnt,_rv)
                        if kind=="r3":
                            _cand[:,0,0]=1; _cand[:,1,0]=_u; _cand[:,1,1]=_a; _cand[:,1,2]=_cv; _cand[:,2,0]=_v; _cand[:,2,1]=_b; _cand[:,2,2]=_dv
                        else:
                            _dt=(_a*_dv-_b*_cv)%p
                            _cand[:,0,0]=_a; _cand[:,0,1]=_cv; _cand[:,1,0]=_b; _cand[:,1,1]=_dv; _cand[:,2,0]=_u; _cand[:,2,1]=_v; _cand[:,2,2]=_dt
                        _lhs=np.einsum('nij,jk->nik',_cand,_T)%p; _rhs=np.einsum('ij,njk->nik',_T,_cand)%p
                        _surv &= (_lhs==_rhs).all(axis=(1,2))
                for _i2 in np.nonzero(_surv)[0]: _sv.append((_a,_b,int(_cv[_i2]),int(_dv[_i2])))
        assert _sv==surv_gl, (kind,p,_sv[:5])
    # sample lookup: counting-only pass over (a,b) blocks (no einsums)
    cum=0
    cc,dd=np.meshgrid(np.arange(p),np.arange(p))
    cc=cc.ravel(); dd=dd.ravel()
    for a in range(p):
        for b in range(p):
            det=(a*dd-b*cc)%p
            mask=det!=0
            cnt=int(mask.sum())
            for gi in list(need):
                if cum <= gi < cum+cnt:
                    sel=np.nonzero(mask)[0][gi-cum]
                    found[gi]=(a,b,int(cc[sel]),int(dd[sel]))
                    del need[gi]
            cum+=cnt
    assert cum==gl_count, (cum,gl_count)
    assert not need, need
    centre=0
    for u in range(p):
        for v in range(p):
            M=_mk_mat(kind,1,0,0,1,u,v,p)
            if all(_matmul3(M,G,p)==_matmul3(G,M,p) for G in gen_mats): centre+=1
    sampled=[]
    for gi,u,v in sample_gis:
        a,b,c,d=found[gi]
        sampled.append(_mk_mat(kind,a,b,c,d,u,v,p))
    for M in sampled: assert is_aut(sc,M,p), ("sample not aut",kind)
    ident=[[1,0,0],[0,1,0],[0,0,1]]; hist={}; sexp=1; n_orders=0
    def _mpow(M,e):
        R=[r[:] for r in ident]; B=M
        while e:
            if e&1: R=_matmul3(R,B,p)
            B=_matmul3(B,B,p); e>>=1
        return R
    _fac={}; _n=total; _d=2
    while _d*_d<=_n:
        while _n%_d==0: _fac[_d]=_fac.get(_d,0)+1; _n//=_d
        _d+=1 if _d==2 else 2
    if _n>1: _fac[_n]=_fac.get(_n,0)+1
    for M in sampled[:400]:
        o=total
        for q in list(_fac):
            while o%q==0 and _mpow(M,o//q)==ident: o//=q
        hist[o]=hist.get(o,0)+1; sexp=lcm(sexp,o); n_orders+=1
    return {"order": total, "gl2_count": gl_count, "centre": centre, "sample_size": len(sampled),
            "sample_bracket_checked": len(sampled), "sample_orders_computed": n_orders,
            "sample_order_histogram": {str(k2):v2 for k2,v2 in sorted(hist.items())}, "sample_exponent_lcm": sexp,
            "centre_method": "two-stage exact via generators, stage-1 solved analytically (commutation equations; checked vs full enumeration at p<=13)"}


def analyse():
    scr=sc_r3(1); sch=sc_h3()
    val={}
    for p in (5,7):
        for kind,sc in (("r3",scr),("h3",sch)):
            full=aut_p17_sampled(sc,p,kind,sample_step=10**9)
            fast=aut_p23_fast(sc,p,kind,sample_step=10**9)
            assert full["centre"]==fast["centre"]==1, (p,kind,full["centre"],fast["centre"])
            assert full["order"]==fast["order"], (p,kind)
            val[f"{kind}_p{p}"]={"full_centre":full["centre"],"fast_centre":fast["centre"],"order":full["order"]}
    gr=aut_p97_fast(scr,109,"r3",sample_step=1661574008)
    gh=aut_p97_fast(sch,109,"h3",sample_step=1661574008)
    assert gr["order"]==gh["order"], (gr["order"], gh["order"])
    assert gr["centre"]==1 and gh["centre"]==1
    lineA={"109": {"r3_1": gr, "h3": gh}, "agree_order_centre": (gr["order"], gr["centre"])==(gh["order"], gh["centre"]), "expected_order": gr["order"], "centre_method_validation": val}
    rm1=ce_full_table(sc_r3(18), (2,3,5,7,11))
    lineB={"r3_18": rm1}
    lineC={"131": monomial_count_sl3(sc_sl3(), 131)}
    assert lineC["131"]["count"]==4*130*130 and lineC["131"]["perms_surviving_pattern"]==4, lineC
    b=rm1["by_p"]
    summary={"records": 9,
      "aut_p109_order": gr["order"], "aut_p109_gl2": gr["gl2_count"], "aut_p109_r31_centre": gr["centre"], "aut_p109_h3_centre": gh["centre"], "aut_p109_r31_sample": gr["sample_size"], "aut_p109_h3_sample": gh["sample_size"], "aut_p109_r31_sample_exp": gr["sample_exponent_lcm"], "aut_p109_h3_sample_exp": gh["sample_exponent_lcm"], "ce_r318_d1_snf": rm1["d1_snf"], "ce_r318_d2_snf": rm1["d2_snf"], "ce_r318_h0_p2": b["2"]["h0"], "ce_r318_h1_p2": b["2"]["h1"], "ce_r318_h2_p2": b["2"]["h2"], "ce_r318_h3_p2": b["2"]["h3"], "ce_r318_h0_p3": b["3"]["h0"], "ce_r318_h1_p3": b["3"]["h1"], "ce_r318_h2_p3": b["3"]["h2"], "ce_r318_h3_p3": b["3"]["h3"], "ce_r318_h0_p5": b["5"]["h0"], "ce_r318_h1_p5": b["5"]["h1"], "ce_r318_h2_p5": b["5"]["h2"], "ce_r318_h3_p5": b["5"]["h3"], "mon_sl3_p131": lineC["131"]["count"], "mon_sl3_p131_perms": lineC["131"]["perms_surviving_pattern"]}
    return {"aut_structure_p109_sampled": lineA, "ce_table_r3_18": lineB, "monomial_sl3_p131": lineC, "summary": summary}
def analyse571(): return analyse()
if __name__ == "__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res, indent=1)); print("SECONDS", round(time.time()-t0,2))
    (H/"step571prod_dryrun.json").write_text(json.dumps(res, indent=1)); print("WROTE")
