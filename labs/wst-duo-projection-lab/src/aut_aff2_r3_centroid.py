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

def sc_aff2():
    sc=[[[0]*2 for _ in range(2)] for _ in range(2)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    return sc
def sc_sl2():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    def setb(i,j,vec):
        for t,v in enumerate(vec): sc[i][j][t]=v; sc[j][i][t]=-v
    setb(2,0,[2,0,0]); setb(2,1,[0,-2,0]); setb(0,1,[0,0,1])
    return sc
def sc_h3():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][2]=1; sc[1][0][2]=-1
    return sc
def sc_r3(lam):
    # [e1,e2]=e2, [e1,e3]=lam*e3, [e2,e3]=0  (indices 0,1,2)
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    sc[0][2][2]=lam; sc[2][0][2]=-lam
    return sc

def bracket(sc,x,y,p):
    n=len(x); out=[0]*n
    for i in range(n):
        for j in range(n):
            if x[i]%p and y[j]%p:
                for t in range(n): out[t]=(out[t]+x[i]*y[j]*sc[i][j][t])%p
    return out

def aut_aff2_count(p):
    # Brute over GL(2,p): phi given by images (columns) u=phi(e), v=phi(f);
    # need [u,v]=phi([e,f])=v and det!=0.
    sc=[[[v%p for v in col] for col in row] for row in sc_aff2()]
    vecs=list(itertools.product(range(p),repeat=2))
    cnt=0
    for u in vecs:
        for v in vecs:
            det=(u[0]*v[1]-u[1]*v[0])%p
            if det==0: continue
            if bracket(sc,u,v,p)==list(v): cnt+=1
    return cnt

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
    z2=len(pairs)-(rref_rank(rows,p,len(pairs)) if rows else 0)
    brows=[]
    for (i,j) in pairs: brows.append([(-sc[i][j][t])%p for t in range(n)])
    b2=rref_rank(brows,p,n) if brows else 0
    return z2,b2,z2-b2

def centroid_dim(sc_int,p):
    # phi (n x n, entries phi[t][a] = t-component of phi(e_a)) s.t.
    # phi([e_i,e_j]) = [phi(e_i),e_j] for all i,j. Linear equations in n^2 unknowns.
    n=len(sc_int); sc=[[[v%p for v in col] for col in row] for row in sc_int]
    rows=[]
    for i in range(n):
        for j in range(n):
            for t in range(n):
                row=[0]*(n*n)
                # phi([ei,ej])_t = sum_b sc[i][j][b] * phi[t][b]  -> var index t*n+b
                for b in range(n): row[t*n+b]+=sc[i][j][b]
                # [phi(ei), ej]_t = sum_a phi[a][i] * sc[a][j][t] -> var a*n+i
                for a in range(n): row[a*n+i]-=sc[a][j][t]
                rows.append([v%p for v in row])
    return nullity(rows,p,n*n)

def analyse():
    primes=(2,3,5,7,11,13)
    aut={p:aut_aff2_count(p) for p in primes}
    formula={p:p*(p-1) for p in primes}
    assert aut==formula, (aut,formula)
    # r3(lambda) census: p=5 all lambda; lambda=1 at p in 2,3,7; lambda=0 at p=3
    r3={}
    for lam in range(5):
        sc=sc_r3(lam)
        r3[f"p5_lam{lam}"]={"h1":list(centre_der_h1_general(sc,5)),"h2":list(h2_trivial_general(sc,5))}
    for p in (2,3,7):
        sc=sc_r3(1)
        r3[f"p{p}_lam1"]={"h1":list(centre_der_h1_general(sc,p)),"h2":list(h2_trivial_general(sc,p))}
    sc0=sc_r3(0)
    r3["p3_lam0"]={"h1":list(centre_der_h1_general(sc0,3)),"h2":list(h2_trivial_general(sc0,3))}
    cent={}
    for name,sc in (("sl2",sc_sl2()),("h3",sc_h3()),("aff2",sc_aff2()),("r3_1",sc_r3(1))):
        cent[name]={str(p):centroid_dim(sc,p) for p in (2,3,5,7)}
    summary={"records":9,
      "aut_aff2_p5":aut[5],"aut_aff2_p7":aut[7],"aut_aff2_p11":aut[11],"aut_aff2_p13":aut[13],
      "formula_p13":formula[13],
      "r3_p5_lam0_centre":r3["p5_lam0"]["h1"][0],"r3_p5_lam0_h1":r3["p5_lam0"]["h1"][3],"r3_p5_lam0_h2":r3["p5_lam0"]["h2"][2],
      "r3_p5_lam1_centre":r3["p5_lam1"]["h1"][0],"r3_p5_lam1_h1":r3["p5_lam1"]["h1"][3],"r3_p5_lam1_h2":r3["p5_lam1"]["h2"][2],
      "r3_p5_lam2_h1":r3["p5_lam2"]["h1"][3],"r3_p5_lam2_h2":r3["p5_lam2"]["h2"][2],
      "r3_p2_lam1_h1":r3["p2_lam1"]["h1"][3],"r3_p2_lam1_h2":r3["p2_lam1"]["h2"][2],
      "cent_sl2_p2":cent["sl2"]["2"],"cent_sl2_p5":cent["sl2"]["5"],
      "cent_h3_p5":cent["h3"]["5"],"cent_aff2_p5":cent["aff2"]["5"],"cent_r31_p5":cent["r3_1"]["5"]}
    return {"aut_aff2":{str(k):v for k,v in aut.items()},"r3":r3,"centroid":cent,"summary":summary}
def analyse539(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,2))
    (H/"step539prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
