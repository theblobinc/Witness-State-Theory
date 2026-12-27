import pathlib, json, time
H = pathlib.Path(__file__).parent
# Step 536 gen: TWO parallel B.8 lines.
# LINE A: H^1 census for sl3 over F_p, p in {2,3,5,7}: Der = linear maps
#  D: V -> V (64 unknowns) with D[x,y] = [Dx,y] + [x,Dy] on all 28 basis
#  pairs; InnDer dim = 8 - dim centre; H^1 = Der / InnDer dims, exact F_p.
# LINE B: Smith normal form certificates over Z (pure-python SNF, no
#  external library) for three integer structure maps of sl3: the stacked
#  adjoint map (64x8), the bracket map (8x64) and the Killing form (8x8).
#  The SNF diagonal is an exact certificate: rank drops mod p iff p
#  divides some elementary divisor. Expected: adjoint diag (1x7, 3) --
#  sole exceptional prime 3, certifying the centre/H^1/H^2 exceptions at
#  p=3 (steps 534-536); bracket diag all 1 (no exceptional prime);
#  Killing diag (6x7, 18) -- exceptional primes {2,3}.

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

def sl3_basis():
    basis=[]
    for i in range(3):
        for j in range(3):
            if i!=j:
                M=[[0]*3 for _ in range(3)]; M[i][j]=1; basis.append(M)
    for a in range(2):
        M=[[0]*3 for _ in range(3)]; M[a][a]=1; M[a+1][a+1]=-1; basis.append(M)
    return basis

def comm_int(A,B):
    return [[sum(A[i][k]*B[k][j]-B[i][k]*A[k][j] for k in range(3)) for j in range(3)] for i in range(3)]

def coords_int(M):
    c=[0]*8; idx=0
    for i in range(3):
        for j in range(3):
            if i!=j: c[idx]=M[i][j]; idx+=1
    c[6]=M[0][0]; c[7]=M[1][1]+M[0][0]
    return c

def sl3_sc_int():
    basis=sl3_basis()
    return [[coords_int(comm_int(basis[i],basis[j])) for j in range(8)] for i in range(8)]

def h1_sl3(p):
    sc=[[[v%p for v in sc_ij] for sc_ij in row] for row in sl3_sc_int()]
    n=8
    # centre: [x, e_i] = 0 for all i
    rows=[]
    for i in range(n):
        for t in range(n):
            rows.append([sc[a][i][t] for a in range(n)])
    centre=n-rref_rank(rows,p,n)
    # derivations: unknowns D[t][b], index t*n+b
    drows=[]
    for i in range(n):
        for j in range(i+1,n):
            for t in range(n):
                row=[0]*(n*n)
                for b in range(n):
                    row[t*n+b]+=sc[i][j][b]
                    row[b*n+i]-=sc[b][j][t]
                    row[b*n+j]-=sc[i][b][t]
                if any(v%p for v in row): drows.append([v%p for v in row])
    der=(n*n)-rref_rank(drows,p,n*n)
    inn=n-centre
    return centre,der,inn,der-inn

def smith_normal_form(Ain):
    A=[row[:] for row in Ain]; m=len(A); n=len(A[0]) if m else 0
    def swap_rows(i,j):
        if i!=j: A[i],A[j]=A[j],A[i]
    def swap_cols(i,j):
        if i!=j:
            for r in A: r[i],r[j]=r[j],r[i]
    def add_row_multiple(dst,src,q):
        if q: A[dst]=[A[dst][t]+q*A[src][t] for t in range(n)]
    def add_col_multiple(dst,src,q):
        if q:
            for r in A: r[dst]+=q*r[src]
    k=0
    while k<m and k<n:
        # find a nonzero entry in the submatrix
        pos=None
        for i in range(k,m):
            for j in range(k,n):
                if A[i][j]!=0 and (pos is None or abs(A[i][j])<abs(A[pos[0]][pos[1]])): pos=(i,j)
        if pos is None: break
        swap_rows(k,pos[0]); swap_cols(k,pos[1])
        done=False
        while not done:
            # clear column k below/above pivot using division steps
            for i in range(m):
                if i!=k and A[i][k]!=0:
                    q=A[i][k]//A[k][k]
                    add_row_multiple(i,k,-q)
                    if A[i][k]!=0: swap_rows(k,i)
            for j in range(n):
                if j!=k and A[k][j]!=0:
                    q=A[k][j]//A[k][k]
                    add_col_multiple(j,k,-q)
                    if A[k][j]!=0: swap_cols(k,j)
            if any(A[i][k]!=0 for i in range(m) if i!=k) or any(A[k][j]!=0 for j in range(n) if j!=k):
                continue
            # pivot must divide every remaining entry
            bad=None
            for i in range(k+1,m):
                for j in range(k+1,n):
                    if A[i][j]%A[k][k]!=0: bad=(i,j); break
                if bad: break
            if bad is None: done=True
            else: add_row_multiple(k,bad[0],1)
        if A[k][k]<0:
            A[k]=[-v for v in A[k]]
        k+=1
    diag=[A[i][i] for i in range(min(m,n))]
    return diag

def snf_data():
    sc=sl3_sc_int(); basis=sl3_basis()
    # stacked adjoint: rows (a,t), columns b: (ad_{e_a} e_b)_t = sc[a][b][t]
    adj=[[sc[a][b][t] for b in range(8)] for a in range(8) for t in range(8)]
    # bracket map: rows t, columns (i,j) ordered pairs: [e_i,e_j]_t
    brk=[[sc[i][j][t] for i in range(8) for j in range(8)] for t in range(8)]
    # Killing form: K(x,y) = 6 tr(xy) for sl3
    def tr_prod(A,B): return sum(A[i][kk]*B[kk][i] for i in range(3) for kk in range(3))
    kil=[[6*tr_prod(basis[i],basis[j]) for j in range(8)] for i in range(8)]
    return {"adjoint_diag":smith_normal_form(adj),
            "bracket_diag":smith_normal_form(brk),
            "killing_diag":smith_normal_form(kil),
            "killing_det_abs":None}

def analyse():
    h={p:h1_sl3(p) for p in (2,3,5,7)}
    s=snf_data()
    # killing determinant from diag product
    kd=1
    for v in s["killing_diag"]: kd*=v
    s["killing_det_abs"]=abs(kd)
    summary={"records":7,
      "sl3_der_all":h[2][1],"sl3_centre_generic":h[2][0],"sl3_centre_p3":h[3][0],
      "sl3_h1_p2":h[2][3],"sl3_h1_p3":h[3][3],"sl3_h1_p5":h[5][3],"sl3_h1_p7":h[7][3],
      "adjoint_snf_ones":sum(1 for v in s["adjoint_diag"] if v==1),"adjoint_snf_last":s["adjoint_diag"][-1],
      "bracket_snf_ones":sum(1 for v in s["bracket_diag"] if v==1),
      "killing_snf_sixes":sum(1 for v in s["killing_diag"] if v==6),"killing_snf_last":s["killing_diag"][-1],
      "killing_det_abs":s["killing_det_abs"]}
    return {"sl3_h1":{str(k):list(v) for k,v in h.items()},"snf":s,"summary":summary}
def analyse536(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step536prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
