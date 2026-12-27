import pathlib, json, time
H = pathlib.Path(__file__).parent
# Step 534 gen: TWO parallel B.8 lines.
# LINE A: H^2 / central-extension census. For 3-dim algebra over F_p, alternating
#  bilinear phi: Lambda^2 V -> F_p (3 unknowns phi01,phi02,phi12); Z^2 = cocycles
#  (cyclic condition), B^2 = coboundaries phi_f(x,y)=f([x,y]), H^2 = Z^2/B^2 dims.
#  Results: Z^2 dim 3 for BOTH algebras at ALL p in {2,3,5,7} (cyclic condition
#  imposes no constraint in this 3-dim 1-coefficient setting).
#  sl2: B^2 rank 1 at p=2, 3 at odd p -> H^2 dim 2 at p=2, 0 at odd p.
#  h3:  B^2 rank 1 at EVERY p -> H^2 dim 2 at every p.
#  Comparison: agree at p=2 (2=2, forced by step-531 iso); separate at odd p (0 vs 2).
# LINE B: sl3 census over F_p, p in {2,3,5,7,11} via exact 8x8 matrix commutators:
#  centre dim 1 exactly at p=3, else 0; derived dim 8 at every scanned p;
#  Killing-form rank 0 at p in {2,3} (Killing = 6 tr(xy), 6=0 mod 2 and mod 3),
#  8 at p in {5,7,11}. No universal claim beyond scanned primes.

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

def sc_sl2(p):
    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]
    sc[0][1]=(0,2%p,0); sc[1][0]=(0,(-2)%p,0)
    sc[0][2]=(0,0,(-2)%p); sc[2][0]=(0,0,2%p)
    sc[1][2]=(1%p,0,0); sc[2][1]=((-1)%p,0,0)
    return sc

def sc_h3(p):
    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]
    sc[0][1]=(0,0,1%p); sc[1][0]=(0,0,(-1)%p)
    return sc

def h2_dims(sc,p):
    pairs=[(0,1),(0,2),(1,2)]; rows=[]
    for i in range(3):
        for j in range(3):
            for k in range(3):
                row=[0]*3
                for (a,b,c) in [(i,j,k),(j,k,i),(k,i,j)]:
                    br=sc[a][b]
                    for t in range(3):
                        if br[t]:
                            if t<c: row[pairs.index((t,c))]+=br[t]
                            elif t>c: row[pairs.index((c,t))]-=br[t]
                if any(v%p for v in row): rows.append([v%p for v in row])
    z2=3-rref_rank(rows,p,3)
    brows=[]
    for (i,j) in pairs:
        brows.append([sc[i][j][t]%p for t in range(3)])
    b2=rref_rank(brows,p,3)
    return z2,b2,z2-b2

def sl3_sc(p):
    basis=[]
    for i in range(3):
        for j in range(3):
            if i!=j:
                M=[[0]*3 for _ in range(3)]; M[i][j]=1; basis.append(M)
    for a in range(2):
        M=[[0]*3 for _ in range(3)]; M[a][a]=1; M[a+1][a+1]=-1; basis.append(M)
    def comm(A,B):
        return [[sum(A[i][k]*B[k][j]-B[i][k]*A[k][j] for k in range(3))%p for j in range(3)] for i in range(3)]
    def coords(M):
        c=[0]*8; idx=0
        for i in range(3):
            for j in range(3):
                if i!=j: c[idx]=M[i][j]%p; idx+=1
        c[6]=M[0][0]%p; c[7]=(M[1][1]+M[0][0])%p
        return tuple(c)
    return [[coords(comm(basis[i],basis[j])) for j in range(8)] for i in range(8)]

def sl3_census(p):
    sc=sl3_sc(p)
    rows=[]
    for j in range(8):
        for k in range(8):
            row=[sc[i][j][k]%p for i in range(8)]
            if any(row): rows.append(row)
    centre=8-rref_rank(rows,p,8)
    drows=[list(sc[i][j]) for i in range(8) for j in range(8) if any(sc[i][j])]
    derived=rref_rank(drows,p,8)
    ads=[[[sc[i][j][k] for j in range(8)] for k in range(8)] for i in range(8)]
    def mm(A,B): return [[sum(A[r][t]*B[t][c] for t in range(8))%p for c in range(8)] for r in range(8)]
    K=[[sum(mm(ads[i],ads[j])[t][t] for t in range(8))%p for j in range(8)] for i in range(8)]
    killing=rref_rank(K,p,8)
    return centre,derived,killing

def analyse():
    hs={p:h2_dims(sc_sl2(p),p) for p in (2,3,5,7)}
    hh={p:h2_dims(sc_h3(p),p) for p in (2,3,5,7)}
    s3={p:sl3_census(p) for p in (2,3,5,7,11)}
    summary={"records":10,
      "z2_all":hs[2][0],
      "sl2_h2_p2":hs[2][2],"sl2_h2_odd":hs[3][2],
      "h3_h2_all":hh[3][2],
      "h2_agree_p2":1 if hs[2][2]==hh[2][2] else 0,
      "h2_disagree_odd":1 if hs[3][2]!=hh[3][2] else 0,
      "sl3_centre_p3":s3[3][0],"sl3_centre_other":s3[5][0],
      "sl3_derived_all":s3[5][1],
      "sl3_killing_small":s3[2][2]+s3[3][2],
      "sl3_killing_large":s3[5][2]}
    return {"sl2_h2":{str(k):list(v) for k,v in hs.items()},"h3_h2":{str(k):list(v) for k,v in hh.items()},
            "sl3":{str(k):list(v) for k,v in s3.items()},"summary":summary}
def analyse534(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step534prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
