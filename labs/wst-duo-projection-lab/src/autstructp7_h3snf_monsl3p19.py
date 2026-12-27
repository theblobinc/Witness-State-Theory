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

def analyse():
    scr = sc_r3(1); sch = sc_h3(); sc2 = sc_sl2()
    # Line A: Aut group structure at p=7 (order 98784)
    gr = aut_structure_p7(scr, 7, aut_mats_r3)
    gh = aut_structure_p7(sch, 7, aut_mats_h3)
    assert gr["order"] == 98784 and gh["order"] == 98784, (gr["order"], gh["order"])
    lineA = {"7": {"r3_1": gr, "h3": gh}, "agree_all": gr == gh,
             "agree_centre_exp_classes": (gr["centre"], gr["exponent"], gr["conjugacy_classes"]) == (gh["centre"], gh["exponent"], gh["conjugacy_classes"])}
    # Line B: H^3 SNF certificates sl2 vs h3: H^3 = C^3 / im d2, dim = 3 - rank_p(d2), certified by integral SNF of d2
    def h3_block(sc):
        d2 = ce_d2_matrix(sc)
        diag2 = snf_diag([r[:] for r in d2])
        byp = {}
        for p in (2,3,5,7,11,13,17,19):
            d2p = [[v % p for v in r] for r in d2]
            rd2 = rref_rank(d2p, p, 9)
            byp[str(p)] = {"rank_d2": rd2, "h3": 3 - rd2}
        return {"d2_snf": diag2, "h3_by_p": byp}
    hb_sl2 = h3_block(sc2); hb_h3 = h3_block(sch)
    lineB = {"sl2": hb_sl2, "h3": hb_h3}
    # Line C: monomial sl3 at p=19
    lineC = {"19": monomial_count_sl3(sc_sl3(), 19)}
    assert lineC["19"]["count"] == 4*18*18 and lineC["19"]["perms_surviving_pattern"] == 4, lineC
    summary = {"records": 9,
      "autstruct_p7_r31_order": gr["order"], "autstruct_p7_r31_centre": gr["centre"], "autstruct_p7_r31_exp": gr["exponent"], "autstruct_p7_r31_classes": gr["conjugacy_classes"],
      "autstruct_p7_h3_order": gh["order"], "autstruct_p7_h3_centre": gh["centre"], "autstruct_p7_h3_exp": gh["exponent"], "autstruct_p7_h3_classes": gh["conjugacy_classes"],
      "autstruct_p7_agree_all": gr == gh,
      "h3_sl2_d2_snf": hb_sl2["d2_snf"], "h3_h3_d2_snf": hb_h3["d2_snf"],
      "h3_sl2_p2": hb_sl2["h3_by_p"]["2"]["h3"], "h3_sl2_p3": hb_sl2["h3_by_p"]["3"]["h3"], "h3_sl2_p19": hb_sl2["h3_by_p"]["19"]["h3"],
      "h3_h3_p2": hb_h3["h3_by_p"]["2"]["h3"], "h3_h3_p3": hb_h3["h3_by_p"]["3"]["h3"], "h3_h3_p19": hb_h3["h3_by_p"]["19"]["h3"],
      "mon_sl3_p19": lineC["19"]["count"], "mon_sl3_p19_perms": lineC["19"]["perms_surviving_pattern"]}
    return {"aut_structure_p7": lineA, "h3_snf_certificates": lineB, "monomial_sl3_p19": lineC, "summary": summary}
def analyse548(): return analyse()
if __name__ == "__main__":
    t0 = time.time(); res = analyse(); print(json.dumps(res, indent=1)); print("SECONDS", round(time.time()-t0, 2))
    (H/"step548prod_dryrun.json").write_text(json.dumps(res, indent=1)); print("WROTE")
