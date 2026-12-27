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

def sc_h3():
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][2]=1; sc[1][0][2]=-1
    return sc

def sc_r3(lam):
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][1]=1; sc[1][0][1]=-1
    sc[0][2][2]=lam; sc[2][0][2]=-lam
    return sc

def der_matrix(sc):
    n=len(sc); rows=[]
    for i in range(n):
        for j in range(n):
            for t in range(n):
                row=[0]*(n*n)
                for b in range(n): row[t*n+b]+=sc[i][j][b]
                for a in range(n): row[a*n+i]-=sc[a][j][t]
                for a in range(n): row[a*n+j]-=sc[i][a][t]
                rows.append(row)
    return rows

def der_dim(sc,p):
    rows=[[v%p for v in r] for r in der_matrix(sc)]
    return nullity(rows,p,9)

def centre_dim(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    rows=[]
    for i in range(n):
        for t in range(n): rows.append([scp[a][i][t]%p for a in range(n)])
    return n-rref_rank(rows,p,n)

def h_adjoint(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    pairs=[(0,1),(0,2),(1,2)]; pidx={pr:k for k,pr in enumerate(pairs)}
    d1=[]
    for (i,j) in pairs:
        for t in range(n):
            row=[0]*(n*n)
            for a in range(n):
                row[a*n+j]+=scp[i][a][t]
                row[a*n+i]-=scp[j][a][t]
            for b in range(n):
                row[t*n+b]-=scp[i][j][b]
            d1.append([v%p for v in row])
    rank_d1=rref_rank(d1,p,n*n); z1=(n*n)-rank_d1
    adrows=[]
    for t in range(n):
        for b in range(n):
            adrows.append([scp[x][b][t] for x in range(n)])
    rank_ad=rref_rank(adrows,p,n)
    h1=z1-rank_ad
    def om(pr,vi): return pidx[pr]*n+vi
    def om_signed(a,b,t):
        if a==b: return None,0
        if a<b: return om((a,b),t),1
        return om((b,a),t),-1
    d2=[]
    for t in range(n):
        row=[0]*(len(pairs)*n)
        for x,(a,b),sg in [(0,(1,2),1),(1,(0,2),-1),(2,(0,1),1)]:
            for s in range(n): row[om((a,b),s)]+=sg*scp[x][s][t]
        for (a,b),k,sg in [((0,1),2,-1),((0,2),1,1),((1,2),0,-1)]:
            for s in range(n):
                idx,s2=om_signed(s,k,t)
                if idx is not None: row[idx]+=sg*scp[a][b][s]*s2
        d2.append([v%p for v in row])
    rank_d2=rref_rank(d2,p,len(pairs)*n); z2=(len(pairs)*n)-rank_d2
    return {"centre":centre_dim(sc,p),"z1":z1,"der":z1,"innder":rank_ad,"h1":h1,"z2":z2,"b2":rank_d1,"h2":z2-rank_d1,"h3":n-rank_d2}

def monomial_aut_count(sc,p):
    n=len(sc); scp=[[[v%p for v in col] for col in row] for row in sc]
    count=0
    for perm in itertools.permutations(range(n)):
        for scales in itertools.product(range(1,p), repeat=n):
            ok=True
            # phi(e_i)=scales[i]*e_{perm[i]}; check phi([ei,ej])=[phi ei, phi ej]
            for i in range(n):
                for j in range(n):
                    # LHS coords: sum_b sc[i][j][b] * phi(e_b) -> only component perm[b] with coeff sc*scales[b]
                    lhs=[0]*n
                    for b in range(n):
                        if scp[i][j][b]: lhs[perm[b]]=(lhs[perm[b]]+scp[i][j][b]*scales[b])%p
                    rhs=[0]*n
                    # [s_i e_{perm i}, s_j e_{perm j}] = s_i s_j sum_t sc[perm i][perm j][t] e_t
                    for t in range(n):
                        rhs[t]=(rhs[t]+scales[i]*scales[j]*scp[perm[i]][perm[j]][t])%p
                    if lhs!=rhs: ok=False; break
                if not ok: break
            if ok: count+=1
    return count

def analyse():
    lineA={}
    for name,sc in (("sl2",sc_sl2()),("h3",sc_h3()),("r3_1",sc_r3(1))):
        diag=snf_diag(der_matrix(sc))
        rankQ=sum(1 for d in diag if d!=0); derQ=9-rankQ
        pred={}; direct={}
        for p in (2,3,5,7,11):
            rankp=sum(1 for d in diag if d%p!=0); pred[str(p)]=9-rankp
            direct[str(p)]=der_dim(sc,p)
        assert pred==direct,(name,pred,direct)
        lineA[name]={"snf_diag":diag,"der_Q":derQ,"der_mod":pred,"snf_matches_direct":True}
    lineB={}
    for name,sc in (("sl2",sc_sl2()),("h3",sc_h3())):
        d={}
        for p in (2,3,5,7):
            h=h_adjoint(sc,p); d[str(p)]=h
            assert h["h1"]==der_dim(sc,p)-(3-centre_dim(sc,p)),(name,p,h)
        lineB[name]=d
    lineC={}
    for name,sc in (("sl2",sc_sl2()),("h3",sc_h3()),("r3_1",sc_r3(1))):
        d={}
        for p in (2,3,5):
            d[str(p)]=monomial_aut_count(sc,p)
        lineC[name]=d
    summary={"records":9,
      "der_snf_sl2":lineA["sl2"]["snf_diag"],"derQ_sl2":lineA["sl2"]["der_Q"],
      "der_sl2_p2":lineA["sl2"]["der_mod"]["2"],"der_sl2_p3":lineA["sl2"]["der_mod"]["3"],"der_sl2_p5":lineA["sl2"]["der_mod"]["5"],
      "der_snf_h3":lineA["h3"]["snf_diag"],"derQ_h3":lineA["h3"]["der_Q"],
      "der_h3_p2":lineA["h3"]["der_mod"]["2"],"der_h3_p5":lineA["h3"]["der_mod"]["5"],
      "der_snf_r31":lineA["r3_1"]["snf_diag"],"derQ_r31":lineA["r3_1"]["der_Q"],
      "der_r31_p2":lineA["r3_1"]["der_mod"]["2"],"der_r31_p5":lineA["r3_1"]["der_mod"]["5"],
      "sl2adj_p2_h1":lineB["sl2"]["2"]["h1"],"sl2adj_p2_h2":lineB["sl2"]["2"]["h2"],
      "sl2adj_p3_h1":lineB["sl2"]["3"]["h1"],"sl2adj_p3_h2":lineB["sl2"]["3"]["h2"],
      "sl2adj_p5_h1":lineB["sl2"]["5"]["h1"],"sl2adj_p5_h2":lineB["sl2"]["5"]["h2"],
      "sl2adj_p7_h2":lineB["sl2"]["7"]["h2"],
      "h3adj_p2_h1":lineB["h3"]["2"]["h1"],"h3adj_p2_h2":lineB["h3"]["2"]["h2"],
      "h3adj_p5_h1":lineB["h3"]["5"]["h1"],"h3adj_p5_h2":lineB["h3"]["5"]["h2"],
      "mon_sl2_p2":lineC["sl2"]["2"],"mon_sl2_p3":lineC["sl2"]["3"],"mon_sl2_p5":lineC["sl2"]["5"],
      "mon_h3_p2":lineC["h3"]["2"],"mon_h3_p3":lineC["h3"]["3"],"mon_h3_p5":lineC["h3"]["5"],
      "mon_r31_p2":lineC["r3_1"]["2"],"mon_r31_p3":lineC["r3_1"]["3"],"mon_r31_p5":lineC["r3_1"]["5"]}
    return {"der_snf":lineA,"h_adjoint_sl2_h3":lineB,"monomial_aut":lineC,"summary":summary}
def analyse542(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,2))
    (H/"step542prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
