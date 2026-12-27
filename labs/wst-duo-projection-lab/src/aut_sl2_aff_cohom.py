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

def sc_sl2():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    def setb(i,j,vec):
        for t,v in enumerate(vec): sc[i][j][t]=v; sc[j][i][t]=-v
    setb(2,0,[2,0,0]); setb(2,1,[0,-2,0]); setb(0,1,[0,0,1])
    return sc
def sc_aff2():
    # basis e,f; [e,f]=f  (n=2)
    sc=[[[0]*2 for _ in range(2)] for _ in range(2)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    return sc

def bracket(sc,x,y,p):
    n=len(x); out=[0]*n
    for i in range(n):
        for j in range(n):
            if x[i]%p and y[j]%p:
                for t in range(n): out[t]=(out[t]+x[i]*y[j]*sc[i][j][t])%p
    return out

def aut_sl2_structured(p):
    # Count automorphisms of sl2 over F_p (p odd) by structured search:
    # w=image(H) must satisfy: exists u,v with [w,u]=2u,[w,v]=-2v,[u,v]=w, det!=0.
    # Enumerate w (p^3), then u in 2-eigenspace of ad_w, v in -2-eigenspace, check [u,v]=w and indep.
    sc=[[[v%p for v in col] for col in row] for row in sc_sl2()]
    vecs=list(itertools.product(range(p),repeat=3))
    count=0; conj_count=None
    for w in vecs:
        if all(v==0 for v in w): continue
        # ad_w matrix columns bracket(w, e_j)
        # eigenspaces: solve (ad_w - lam I) x =0 via brute over vecs (p^3 each, total p^6=15625 at p=5 fine)
        E2=[u for u in vecs if bracket(sc,w,u,p)==[(2*ui)%p for ui in u]]
        E_2=[v for v in vecs if bracket(sc,w,v,p)==[(-2*vi)%p for vi in v]]
        if len(E2)<p or len(E_2)<p: continue
        for u in E2:
            if all(x==0 for x in u): continue
            for v in E_2:
                if all(x==0 for x in v): continue
                if bracket(sc,u,v,p)!=list(w): continue
                # independence: det of [u v w] !=0
                det=(u[0]*(v[1]*w[2]-v[2]*w[1])-u[1]*(v[0]*w[2]-v[2]*w[0])+u[2]*(v[0]*w[1]-v[1]*w[0]))%p
                if det!=0: count+=1
    return count

def centre_der_h1_general(sc_int,p):
    n=len(sc_int); sc=[[[v%p for v in col] for col in row] for row in sc_int]
    rows=[]
    for i in range(n):
        for t in range(n): rows.append([sc[a][i][t] for a in range(n)])
    centre=n-rref_rank(rows,p,n)
    drows=[]
    for i in range(n):
        for j in range(i+1,n):
            for t in range(n):
                row=[0]*(n*n)
                for b in range(n):
                    row[t*n+b]+=sc[i][j][b]; row[b*n+i]-=sc[b][j][t]; row[b*n+j]-=sc[i][b][t]
                drows.append([v%p for v in row])
    der=(n*n)-rref_rank(drows,p,n*n); inn=n-centre
    return centre,der,inn,der-inn

def h2_trivial_general(sc_int,p):
    n=len(sc_int); sc=[[[v%p for v in col] for col in row] for row in sc_int]
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]; pidx={pr:k for k,pr in enumerate(pairs)}
    def sgn(i,j):
        if i==j: return None,0
        if i<j: return pidx[(i,j)],1
        return pidx[(j,i)],-1
    rows=[]
    for i in range(n):
        for j in range(i+1,n):
            for k in range(j+1,n):
                row=[0]*len(pairs)
                for (a,b),kk,sg in [((i,j),k,-1),((i,k),j,1),((j,k),i,-1)]:
                    for t in range(n):
                        if sc[a][b][t]%p==0: continue
                        idx,s2=sgn(t,kk)
                        if idx is not None: row[idx]=(row[idx]+sg*sc[a][b][t]*s2)%p
                rows.append(row)
    z2=len(pairs)- (rref_rank(rows,p,len(pairs)) if rows else 0)
    brows=[]
    for (i,j) in pairs: brows.append([(-sc[i][j][t])%p for t in range(n)])
    b2=rref_rank(brows,p,n) if brows else 0
    return z2,b2,z2-b2

def analyse():
    aut5=aut_sl2_structured(5)
    aut3=aut_sl2_structured(3)
    aut7=aut_sl2_structured(7)
    aff=sc_aff2()
    h1={p:centre_der_h1_general(aff,p) for p in (2,3,5,7)}
    h2={p:h2_trivial_general(aff,p) for p in (2,3,5,7)}
    # PGL(2,p) order = p(p^2-1)/(p-1)=p(p+1) for? |GL|=(p^2-1)(p^2-p); centre p-1 => p(p^2-1)/(?) compute: |PGL|=p(p-1)(p+1)
    def pgl(p): return p*(p-1)*(p+1)
    summary={"records":8,
      "aut_sl2_p3":aut3,"aut_sl2_p5":aut5,"aut_sl2_p7":aut7,
      "pgl2_p3":pgl(3),"pgl2_p5":pgl(5),"pgl2_p7":pgl(7),
      "aff_centre":h1[2][0],"aff_der":h1[2][1],"aff_inn":h1[2][2],"aff_h1":h1[2][3],
      "aff_h1_p3":h1[3][3],"aff_h2_z2":h2[2][0],"aff_h2_b2":h2[2][1],"aff_h2":h2[2][2],"aff_h2_p3":h2[3][2]}
    return {"aut_sl2":{"3":aut3,"5":aut5,"7":aut7},"aff_h1":{str(k):list(v) for k,v in h1.items()},"aff_h2":{str(k):list(v) for k,v in h2.items()},"summary":summary}
def analyse538(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,2))
    (H/"step538prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
