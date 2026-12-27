import pathlib, json, time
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

# ---------- integer Smith normal form (exact, pure python) ----------
def snf_diag(Ain):
    A=[row[:] for row in Ain]
    m=len(A); n=len(A[0]) if m else 0
    diag=[]
    r0=0; c0=0
    import math
    while r0<m and c0<n:
        # find nonzero entry in submatrix with smallest abs value; iterate gcd reduction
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
            # reduce column/row by quotient steps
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
                # ensure pivot divides all remaining submatrix entries; if not, add row
                bad=None
                for i in range(r0+1,m):
                    for j in range(c0+1,n):
                        if A[i][j]%A[r0][c0]!=0: bad=i; break
                    if bad is not None: break
                if bad is None: break
                A[r0]=[A[r0][j]+A[bad][j] for j in range(n)]
        d=A[r0][c0]
        diag.append(abs(d))
        r0+=1; c0+=1
    return diag

def sc_sl2():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    # basis H,E,F: [H,E]=2E,[H,F]=-2F,[E,F]=H
    sc[0][1][1]=2; sc[1][0][1]=-2
    sc[0][2][2]=-2; sc[2][0][2]=2
    sc[1][2][0]=1; sc[2][1][0]=-1
    return sc

def sc_h3():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][2]=1; sc[1][0][2]=-1
    return sc

def sc_r3(lam):
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    sc[0][2][2]=lam; sc[2][0][2]=-lam
    return sc

def sc_sl3():
    def E(i,j):
        M=[[0]*3 for _ in range(3)]; M[i][j]=1; return M
    basis=[E(0,1),E(0,2),E(1,0),E(1,2),E(2,0),E(2,1),
           [[1,0,0],[0,-1,0],[0,0,0]],[[0,0,0],[0,1,0],[0,0,-1]]]
    def mul(A,B): return [[sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
    def sub(A,B): return [[A[i][j]-B[i][j] for j in range(3)] for i in range(3)]
    def coords(M):
        assert sum(M[i][i] for i in range(3))==0
        return [M[0][1],M[0][2],M[1][0],M[1][2],M[2][0],M[2][1],M[0][0],-M[2][2]]
    sc=[[[0]*8 for _ in range(8)] for _ in range(8)]
    for i in range(8):
        for j in range(8):
            sc[i][j]=coords(sub(mul(basis[i],basis[j]),mul(basis[j],basis[i])))
    return sc

def centroid_matrix(sc):
    n=len(sc); rows=[]
    for i in range(n):
        for j in range(n):
            for t in range(n):
                row=[0]*(n*n)
                for b in range(n): row[t*n+b]+=sc[i][j][b]
                for a in range(n): row[a*n+i]-=sc[a][j][t]
                rows.append(row)
    return rows

def centroid_dim_mod(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    rows=[]
    for i in range(n):
        for j in range(n):
            for t in range(n):
                row=[0]*(n*n)
                for b in range(n): row[t*n+b]+=scp[i][j][b]
                for a in range(n): row[a*n+i]-=scp[a][j][t]
                rows.append([v%p for v in row])
    return nullity(rows,p,n*n)

def der_dim(sc,p):
    # derivations: D([ei,ej]) = [D ei, ej] + [ei, D ej]; unknowns D (n x n), index a*n+b = D_{a,b} (image of e_b has coords D[:,b])
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    rows=[]
    for i in range(n):
        for j in range(n):
            for t in range(n):
                row=[0]*(n*n)
                # LHS: sum_b sc[i][j][b] D[t][b]
                for b in range(n): row[t*n+b]+=scp[i][j][b]
                # RHS1: [D ei, ej]_t = sum_a D[a][i] sc[a][j][t]
                for a in range(n): row[a*n+i]-=scp[a][j][t]
                # RHS2: [ei, D ej]_t = sum_a D[a][j] sc[i][a][t]
                for a in range(n): row[a*n+j]-=scp[i][a][t]
                rows.append([v%p for v in row])
    return nullity(rows,p,n*n)

def centre_dim(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    rows=[]
    for i in range(n):
        for t in range(n): rows.append([scp[a][i][t]%p for a in range(n)])
    return n-rref_rank(rows,p,n)

def h_adjoint(sc,p):
    # CE cohomology with adjoint coefficients for dim-3 algebra.
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    pairs=[(0,1),(0,2),(1,2)]; pidx={pr:k for k,pr in enumerate(pairs)}
    # C1 unknowns: f[a][b] index a*n+b (f(e_b) coords). d1 rows: for each pair (i,j), each output t:
    # (df)(ei,ej)_t = [ei, f(ej)]_t - [ej, f(ei)]_t - f([ei,ej])_t
    d1=[]
    for (i,j) in pairs:
        for t in range(n):
            row=[0]*(n*n)
            for a in range(n):
                row[a*n+j]+=scp[i][a][t]   # [ei, f(ej)]: sum_a f[a][j]*sc[i][a][t]
                row[a*n+i]-=scp[j][a][t]   # -[ej, f(ei)]
            for b in range(n):
                row[t*n+b]-=scp[i][j][b]   # -f([ei,ej])_t = -sum_b sc[i][j][b] f[t][b]
            d1.append([v%p for v in row])
    rank_d1=rref_rank(d1,p,n*n); z1=(n*n)-rank_d1
    # inner derivations = image of ad: map V -> End, x |-> ad_x ; rank:
    adrows=[]
    for t in range(n):
        for b in range(n):
            adrows.append([scp[x][b][t] for x in range(n)])  # (ad_x)_{t,b}=sc[x][b][t]; rank over x
    # rank of set of matrices ad_x: build matrix with rows indexed (t,b), cols x
    rank_ad=rref_rank(adrows,p,n)
    h1=z1-rank_ad
    # C2 unknowns: omega[(i,j)][t] index pair*3+t (9). d2: single triple (0,1,2), outputs t (3 rows):
    # dω(x,y,z)_t = [x,ω(y,z)]_t - [y,ω(x,z)]_t + [z,ω(x,y)]_t - ω([x,y],z)_t + ω([x,z],y)_t - ω([y,z],x)_t
    def om(idx_pair, val_idx):
        return pidx[idx_pair]*n+val_idx
    def om_signed(a,b,t):
        if a==b: return None,0
        if a<b: return om((a,b),t),1
        return om((b,a),t),-1
    d2=[]
    for t in range(n):
        row=[0]*(len(pairs)*n)
        terms=[(0,(1,2),1),(1,(0,2),-1),(2,(0,1),1)]
        for x,(a,b),sg in terms:
            for s in range(n):
                row[om((a,b),s)]+=sg*scp[x][s][t]
        brterms=[((0,1),2,-1),((0,2),1,1),((1,2),0,-1)]
        for (a,b),k,sg in brterms:
            for s in range(n):
                idx,s2=om_signed(s,k,t)
                if idx is not None: row[idx]+=sg*scp[a][b][s]*s2
        d2.append([v%p for v in row])
    rank_d2=rref_rank(d2,p,len(pairs)*n); z2=(len(pairs)*n)-rank_d2
    # B2 = image of d1: rank_d1 (d1 as map C1->C2 has rank rank_d1)
    h2=z2-rank_d1
    # H0 = centre; H3: Z3 = ker d2-transpose side: dim C3=3, d3=0 so H3 = 3 - rank_d2... C3 index: triples(1)*values(3); B3 = im(d2) rank rank_d2
    h3=n-rank_d2
    return {"centre":centre_dim(sc,p),"z1":z1,"der":z1,"innder":rank_ad,"h1":h1,"z2":z2,"b2":rank_d1,"h2":h2,"h3":h3}

def analyse():
    # Line A: centroid SNF certificates over Z for sl2 and h3
    lineA={}
    for name,sc in (("sl2",sc_sl2()),("h3",sc_h3())):
        M=centroid_matrix(sc)
        diag=snf_diag(M)
        rankQ=sum(1 for d in diag if d!=0); centQ=9-rankQ
        pred={}; direct={}
        for p in (2,3,5,7,11):
            rankp=sum(1 for d in diag if d%p!=0); pred[str(p)]=9-rankp
            direct[str(p)]=centroid_dim_mod(sc,p)
        assert pred==direct, (name,pred,direct)
        lineA[name]={"snf_diag":diag,"centroid_Q":centQ,"centroid_mod":pred,"snf_matches_direct":True}
    # Line B: Der(sl3) at p in {2,3,5,7}: dim Der, centre, InnDer = 8-centre... InnDer dim = n - centre
    sc3=sc_sl3(); lineB={}
    for p in (2,3,5,7):
        c=centre_dim(sc3,p); d=der_dim(sc3,p); inn=8-c
        lineB[str(p)]={"centre":c,"der":d,"innder":inn,"h1":d-inn}
    # Line C: H^*(r3(lambda), adjoint) at p=5 all lambda; p=3, p=2 selected
    lineC={}
    for lam in range(5):
        lineC[f"p5_lam{lam}"]=h_adjoint(sc_r3(lam),5)
    for lam in range(3):
        lineC[f"p3_lam{lam}"]=h_adjoint(sc_r3(lam),3)
    lineC["p2_lam0"]=h_adjoint(sc_r3(0),2); lineC["p2_lam1"]=h_adjoint(sc_r3(1),2)
    # cross-check: h1 from CE equals der_dim - innder computed directly
    for lam in range(5):
        sc=sc_r3(lam); d=der_dim(sc,5); c=centre_dim(sc,5)
        assert lineC[f"p5_lam{lam}"]["h1"]==d-(3-c), (lam,lineC[f"p5_lam{lam}"],d,c)
        assert lineC[f"p5_lam{lam}"]["der"]==d
    summary={"records":9,
      "snf_sl2_diag":lineA["sl2"]["snf_diag"],"centQ_sl2":lineA["sl2"]["centroid_Q"],
      "cent_sl2_p2":lineA["sl2"]["centroid_mod"]["2"],"cent_sl2_p3":lineA["sl2"]["centroid_mod"]["3"],"cent_sl2_p5":lineA["sl2"]["centroid_mod"]["5"],
      "snf_h3_diag":lineA["h3"]["snf_diag"],"centQ_h3":lineA["h3"]["centroid_Q"],
      "cent_h3_p2":lineA["h3"]["centroid_mod"]["2"],"cent_h3_p3":lineA["h3"]["centroid_mod"]["3"],"cent_h3_p5":lineA["h3"]["centroid_mod"]["5"],
      "der_sl3_p2":lineB["2"]["der"],"der_sl3_p3":lineB["3"]["der"],"der_sl3_p5":lineB["5"]["der"],"der_sl3_p7":lineB["7"]["der"],
      "h1_sl3_p3":lineB["3"]["h1"],"h1_sl3_p5":lineB["5"]["h1"],
      "adj_lam0_h1":lineC["p5_lam0"]["h1"],"adj_lam0_h2":lineC["p5_lam0"]["h2"],
      "adj_lam1_h1":lineC["p5_lam1"]["h1"],"adj_lam1_h2":lineC["p5_lam1"]["h2"],
      "adj_lam2_h1":lineC["p5_lam2"]["h1"],"adj_lam2_h2":lineC["p5_lam2"]["h2"],
      "adj_lam4_h1":lineC["p5_lam4"]["h1"],"adj_lam4_h2":lineC["p5_lam4"]["h2"],
      "adj_p3_lam1_h2":lineC["p3_lam1"]["h2"],"adj_p2_lam1_h2":lineC["p2_lam1"]["h2"]}
    return {"centroid_snf":lineA,"der_sl3":lineB,"h_adjoint_r3":lineC,"summary":summary}
def analyse541(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,2))
    (H/"step541prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
