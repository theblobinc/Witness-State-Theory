import pathlib, json, time
H = pathlib.Path(__file__).parent
# Step 537: Line A H1+H2(trivial coeff) for h3; Line B SNF for sl2 and h3.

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

def sc_h3():
    # basis X,Y,Z; [X,Y]=Z
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    sc[0][1][2]=1; sc[1][0][2]=-1
    return sc
def sc_sl2():
    # basis E,F,H idx 0,1,2; [H,E]=2E,[H,F]=-2F,[E,F]=H
    sc=[[[0]*3 for _ in range(3)] for _ in range(3)]
    def setb(i,j,vec):
        for t,v in enumerate(vec): sc[i][j][t]=v; sc[j][i][t]=-v
    setb(2,0,[2,0,0]); setb(2,1,[0,-2,0]); setb(0,1,[0,0,1])
    return sc

def centre_der_h1(sc_int,p):
    sc=[[[v%p for v in col] for col in row] for row in sc_int]; n=3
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
                if any(v%p for v in row): drows.append([v%p for v in row])
    der=(n*n)-rref_rank(drows,p,n*n); inn=n-centre
    return centre,der,inn,der-inn

def h2_trivial(sc_int,p):
    sc=[[[v%p for v in col] for col in row] for row in sc_int]; n=3
    pairs=[(0,1),(0,2),(1,2)]; pidx={pr:k for k,pr in enumerate(pairs)}
    def psi_val_sign(i,j):
        if i==j: return None,0
        if i<j: return pidx[(i,j)],1
        return pidx[(j,i)],-1
    # cocycle: for triple (0,1,2): -psi([x,y],z)+psi([x,z],y)-psi([y,z],x)=0 (scalar)
    # build row over 3 psi vars
    row=[0]*3
    terms=[((0,1),2,-1),((0,2),1,1),((1,2),0,-1)]
    for (i,j),k,sgn in terms:
        # psi([ei,ej], ek): [ei,ej]=sum_t sc[i][j][t] et; psi(et,ek)
        for t in range(n):
            if sc[i][j][t]%p==0: continue
            idx,s2=psi_val_sign(t,k)
            if idx is not None: row[idx]=(row[idx]+sgn*sc[i][j][t]*s2)%p
    z2=3-rref_rank([row],p,3) if any(row) else 3
    # B2: dphi(ei,ej) = -phi([ei,ej]); phi vars 3, image rows per pair
    brows=[]
    for (i,j) in pairs:
        brows.append([(-sc[i][j][t])%p for t in range(n)])
    b2=rref_rank(brows,p,3)
    return z2,b2,z2-b2

def smith(Ain):
    A=[row[:] for row in Ain]; m=len(A); n=len(A[0]) if m else 0
    def sr(i,j):
        if i!=j: A[i],A[j]=A[j],A[i]
    def scl(i,j):
        if i!=j:
            for r in A: r[i],r[j]=r[j],r[i]
    def arm(d,s,q):
        if q: A[d]=[A[d][t]+q*A[s][t] for t in range(n)]
    def acm(d,s,q):
        if q:
            for r in A: r[d]+=q*r[s]
    k=0
    while k<m and k<n:
        pos=None
        for i in range(k,m):
            for j in range(k,n):
                if A[i][j]!=0 and (pos is None or abs(A[i][j])<abs(A[pos[0]][pos[1]])): pos=(i,j)
        if pos is None: break
        sr(k,pos[0]); scl(k,pos[1]); done=False
        while not done:
            for i in range(m):
                if i!=k and A[i][k]!=0:
                    q=A[i][k]//A[k][k]; arm(i,k,-q)
                    if A[i][k]!=0: sr(k,i)
            for j in range(n):
                if j!=k and A[k][j]!=0:
                    q=A[k][j]//A[k][k]; acm(j,k,-q)
                    if A[k][j]!=0: scl(k,j)
            if any(A[i][k]!=0 for i in range(m) if i!=k) or any(A[k][j]!=0 for j in range(n) if j!=k): continue
            bad=None
            for i in range(k+1,m):
                for j in range(k+1,n):
                    if A[i][j]%A[k][k]!=0: bad=(i,j); break
                if bad: break
            if bad is None: done=True
            else: arm(k,bad[0],1)
        if A[k][k]<0: A[k]=[-v for v in A[k]]
        k+=1
    return [A[i][i] for i in range(min(m,n))]

def snf_for(sc):
    n=3
    adj=[[sc[a][b][t] for b in range(n)] for a in range(n) for t in range(n)]
    brk=[[sc[i][j][t] for i in range(n) for j in range(n)] for t in range(n)]
    kil=[[sum(sc[i][k][l]*sc[j][l][k] for k in range(n) for l in range(n)) for j in range(n)] for i in range(n)]
    return {"adjoint_diag":smith(adj),"bracket_diag":smith(brk),"killing_diag":smith(kil),"killing_matrix":kil}

def analyse():
    h3=sc_h3(); sl2=sc_sl2()
    h1={p:centre_der_h1(h3,p) for p in (2,3,5,7)}
    h2={p:h2_trivial(h3,p) for p in (2,3,5,7)}
    s_sl2=snf_for(sl2); s_h3=snf_for(h3)
    summary={"records":7,
      "h3_centre":h1[2][0],"h3_der":h1[2][1],"h3_inn":h1[2][2],"h3_h1_all":h1[2][3],
      "h3_h1_p3":h1[3][3],"h3_h2_z2":h2[2][0],"h3_h2_b2":h2[2][1],"h3_h2_all":h2[2][2],"h3_h2_p3":h2[3][2],
      "sl2_adj_diag_last":s_sl2["adjoint_diag"][-1],"sl2_adj_ones":sum(1 for v in s_sl2["adjoint_diag"] if v==1),
      "sl2_brk_ones":sum(1 for v in s_sl2["bracket_diag"] if v==1),
      "sl2_kil_diag_first":s_sl2["killing_diag"][0],"sl2_kil_diag_last":s_sl2["killing_diag"][-1],
      "h3_adj_nonzero":sum(1 for v in s_h3["adjoint_diag"] if v!=0),"h3_brk_nonzero":sum(1 for v in s_h3["bracket_diag"] if v!=0),
      "h3_kil_allzero":1 if all(v==0 for v in s_h3["killing_diag"]) else 0}
    return {"h3_h1":{str(k):list(v) for k,v in h1.items()},"h3_h2":{str(k):list(v) for k,v in h2.items()},"snf_sl2":s_sl2,"snf_h3":s_h3,"summary":summary}
def analyse537(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step537prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
