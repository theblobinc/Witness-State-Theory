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

def analyse():
    scr=sc_r3(1); sch=sc_h3()
    lineA={}
    for p in (2,3):
        gr=group_structure(aut_mats_r3(scr,p),p)
        gh=group_structure(aut_mats_h3(sch,p),p)
        lineA[str(p)]={"r3_1":gr,"h3":gh}
    # Line B: CE d2 SNF for h3 + d2 o d1 = 0 + H2 dims
    d1=ce_d1_matrix(sch); d2=ce_d2_matrix(sch)
    comp=[[sum(d2[i][k]*d1[k][j] for k in range(len(d1))) for j in range(len(d1[0]))] for i in range(len(d2))]
    assert all(v==0 for row in comp for v in row), "d2 o d1 != 0"
    diag2=snf_diag([r[:] for r in d2])
    rankQ2=sum(1 for d in diag2 if d!=0)
    rank_d1_Q=sum(1 for d in snf_diag([r[:] for r in d1]) if d!=0)
    h2={}
    for p in (2,3,5,7,11):
        d1p=[[v%p for v in r] for r in d1]; d2p=[[v%p for v in r] for r in d2]
        rd1=rref_rank(d1p,p,9); rd2=rref_rank(d2p,p,9)
        h2[str(p)]={"rank_d1":rd1,"rank_d2":rd2,"z2":9-rd2,"h2":(9-rd2)-rd1}
    lineB={"d2_shape":[len(d2),len(d2[0])],"d2_o_d1_zero":True,"snf_diag_d2":diag2,"rank_d2_Q":rankQ2,"rank_d1_Q":rank_d1_Q,"h2_by_p":h2}
    # Line C: monomial sl3 at p=13
    lineC={"13":monomial_count_sl3(sc_sl3(),13)}
    assert lineC["13"]["count"]==4*12*12 and lineC["13"]["perms_surviving_pattern"]==4, lineC
    sA2=lineA["2"]; sA3=lineA["3"]
    summary={"records":9,
      "autstruct_r31_p2_order":sA2["r3_1"]["order"],"autstruct_r31_p2_centre":sA2["r3_1"]["centre"],"autstruct_r31_p2_exp":sA2["r3_1"]["exponent"],"autstruct_r31_p2_classes":sA2["r3_1"]["conjugacy_classes"],
      "autstruct_h3_p2_order":sA2["h3"]["order"],"autstruct_h3_p2_centre":sA2["h3"]["centre"],"autstruct_h3_p2_exp":sA2["h3"]["exponent"],"autstruct_h3_p2_classes":sA2["h3"]["conjugacy_classes"],
      "autstruct_r31_p3_order":sA3["r3_1"]["order"],"autstruct_r31_p3_centre":sA3["r3_1"]["centre"],"autstruct_r31_p3_exp":sA3["r3_1"]["exponent"],"autstruct_r31_p3_classes":sA3["r3_1"]["conjugacy_classes"],
      "autstruct_h3_p3_order":sA3["h3"]["order"],"autstruct_h3_p3_centre":sA3["h3"]["centre"],"autstruct_h3_p3_exp":sA3["h3"]["exponent"],"autstruct_h3_p3_classes":sA3["h3"]["conjugacy_classes"],
      "ced2_snf_h3":diag2,"ced2_rankQ_h3":rankQ2,"ced2_h2_p2":h2["2"]["h2"],"ced2_h2_p3":h2["3"]["h2"],"ced2_h2_p5":h2["5"]["h2"],
      "mon_sl3_p13":lineC["13"]["count"],"mon_sl3_p13_perms":lineC["13"]["perms_surviving_pattern"]}
    return {"aut_structure_r31_vs_h3":lineA,"ce_d2_snf_h3":lineB,"monomial_sl3_p13":lineC,"summary":summary}
def analyse546(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,2))
    (H/"step546prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
