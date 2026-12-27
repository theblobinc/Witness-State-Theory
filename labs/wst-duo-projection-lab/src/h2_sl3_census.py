import pathlib, json, time, itertools
H = pathlib.Path(__file__).parent
# Step 535 gen: TWO parallel B.8 lines.
# LINE A: H^2 for sl3 over F_p, p in {2,3,5,7}: alternating bilinear phi:
#  Lambda^2 V -> F_p (C(8,2)=28 unknowns); Z^2 = cocycles (cyclic/Jacobi
#  condition on all C(8,3)=56 basis triples), B^2 = coboundaries f([x,y]),
#  H^2 = Z^2/B^2 dims, exact over F_p.
# LINE B: restricted p-power closure census: for matrix algebras sl2 (2x2
#  trace-zero), h3 (3x3 strictly upper triangular), sl3 (3x3 trace-zero) at
#  p in {2,3}, enumerate EVERY element x (p^dim elements), compute the matrix
#  power x^p exactly over F_p and check membership in the algebra. Plus the
#  Jacobson witness at h3@2: (X+Y)^[2] = Z != X^[2]+Y^[2] = 0, so the p-map
#  is not additive. Scanned primes / full finite enumeration only.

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

def h2_sl3(p):
    sc=sl3_sc(p); n=8
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]; pidx={pr:k for k,pr in enumerate(pairs)}
    def phi_coord(a,b):
        # returns (pair_index, sign) for phi(e_a, e_b) with a!=b
        if a<b: return pidx[(a,b)],1
        return pidx[(b,a)],-1
    rows=[]
    for (i,j,k) in itertools.combinations(range(n),3):
        row=[0]*len(pairs)
        for (a,b,c) in [(i,j,k),(j,k,i),(k,i,j)]:
            br=sc[a][b]
            for t in range(n):
                if br[t] and t!=c:
                    idx,sn=phi_coord(t,c); row[idx]+=sn*br[t]
        if any(v%p for v in row): rows.append([v%p for v in row])
    z2=len(pairs)-rref_rank(rows,p,len(pairs))
    brows=[]
    for f in range(n):
        row=[0]*len(pairs)
        for (i,j) in pairs: row[pidx[(i,j)]]=sc[i][j][f]%p
        brows.append(row)
    b2=rref_rank(brows,p,len(pairs))
    return z2,b2,z2-b2

def mm(A,B,p):
    n=len(A); return [[sum(A[i][k]*B[k][j] for k in range(n))%p for j in range(n)] for i in range(n)]
def mpow(A,e,p):
    n=len(A); R=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    for _ in range(e): R=mm(R,A,p)
    return R

def census_sl2(p):
    fails=0; total=0
    for a in range(p):
        for b in range(p):
            for c in range(p):
                X=[[a,b],[c,(-a)%p]]; total+=1
                Y=mpow(X,p,p)
                if (Y[0][0]+Y[1][1])%p!=0: fails+=1
    return total,fails

def census_h3(p):
    fails=0; total=0
    for a in range(p):
        for b in range(p):
            for c in range(p):
                X=[[0,a,c],[0,0,b],[0,0,0]]; total+=1
                Y=mpow(X,p,p)
                # membership: strictly upper triangular (all entries on/below diagonal vanish)
                if any(Y[i][j]%p for i in range(3) for j in range(3) if i>=j): fails+=1
    return total,fails

def census_sl3(p):
    basis=[]
    for i in range(3):
        for j in range(3):
            if i!=j:
                M=[[0]*3 for _ in range(3)]; M[i][j]=1; basis.append(M)
    for a in range(2):
        M=[[0]*3 for _ in range(3)]; M[a][a]=1; M[a+1][a+1]=-1; basis.append(M)
    fails=0; total=0
    for coeffs in itertools.product(range(p),repeat=8):
        X=[[sum(coeffs[t]*basis[t][i][j] for t in range(8))%p for j in range(3)] for i in range(3)]
        total+=1
        Y=mpow(X,p,p)
        if (Y[0][0]+Y[1][1]+Y[2][2])%p!=0: fails+=1
    return total,fails

def jacobson_witness():
    p=2
    X=[[0,1,0],[0,0,0],[0,0,0]]; Y=[[0,0,0],[0,0,1],[0,0,0]]
    S=[[ (X[i][j]+Y[i][j])%p for j in range(3)] for i in range(3)]
    return 1 if mpow(S,2,p)[0][2]==1 and mpow(X,2,p)==[[0]*3 for _ in range(3)] and mpow(Y,2,p)==[[0]*3 for _ in range(3)] else 0

def analyse():
    h={p:h2_sl3(p) for p in (2,3,5,7)}
    r={}
    for name,fn in (("sl2",census_sl2),("h3",census_h3),("sl3",census_sl3)):
        for p in (2,3): r[f"{name}@{p}"]=list(fn(p))
    jac=jacobson_witness()
    summary={"records":10,
      "sl3_z2_p2":h[2][0],"sl3_b2_all":h[2][1],
      "sl3_h2_p2":h[2][2],"sl3_h2_p3":h[3][2],"sl3_h2_p5":h[5][2],"sl3_h2_p7":h[7][2],
      "restricted_total":sum(v[0] for v in r.values()),
      "restricted_failures":sum(v[1] for v in r.values()),
      "jacobson_witness":jac}
    return {"sl3_h2":{str(k):list(v) for k,v in h.items()},"restricted":{k:v for k,v in r.items()},"summary":summary}
def analyse535(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step535prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
