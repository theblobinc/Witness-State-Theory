import pathlib, json, itertools, time
H = pathlib.Path(__file__).parent
# Step 533 gen: TWO parallel B.8 lines.
# LINE A: Centroid census. Centroid Gamma = {T : T[x,y] = [Tx,y] for all x,y},
#  solved exactly as a 9-unknown linear system over F_p.
#  sl2: p=2: dim 3; odd p in {3,5,7}: dim 1 (scalars only).
#  h3: dim 3 at EVERY p in {2,3,5,7}.
#  Comparison: agree at p=2 (3=3, forced by step-531 iso); disagree at odd p
#  (1 vs 3) -- centroid separates sl2 from h3 at odd p but not at p=2.
# LINE B: |Aut(h3, F_p)| by brute force over ALL linear maps at p=2,3:
#  p=2: 24, p=3: 432. Both equal p^2 * |GL(2,p)| = p^2 (p^2-1)(p^2-p):
#  p=2: 4*6=24; p=3: 9*48=432 (formula checked at these two primes only).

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

def rref(rows,p,ncols):
    A=[r[:] for r in rows]; piv=[]; r=0
    for c in range(ncols):
        pivrow=None
        for i in range(r,len(A)):
            if A[i][c]%p: pivrow=i; break
        if pivrow is None: continue
        A[r],A[pivrow]=A[pivrow],A[r]
        inv=pow(A[r][c],-1,p); A[r]=[(v*inv)%p for v in A[r]]
        for i in range(len(A)):
            if i!=r and A[i][c]%p:
                f=A[i][c]; A[i]=[(A[i][j]-f*A[r][j])%p for j in range(ncols)]
        piv.append(c); r+=1
        if r==len(A): break
    return A,piv

def centroid_dim(sc,p):
    rows=[]
    for i in range(3):
        for j in range(3):
            for k in range(3):
                row=[0]*9
                for t in range(3): row[k+3*t]=(row[k+3*t]+sc[i][j][t])%p
                for a in range(3): row[a+3*i]=(row[a+3*i]-sc[a][j][k])%p
                if any(v%p for v in row): rows.append([v%p for v in row])
    _,piv=rref(rows,p,9)
    return 9-len(piv)

def bracket_h3(x,y,p):
    return (0,0,(x[0]*y[1]-x[1]*y[0])%p)

def aut_h3_count(p):
    vecs=list(itertools.product(range(p),repeat=3)); cnt=0
    for X in vecs:
        for Y in vecs:
            Zneed=bracket_h3(X,Y,p)
            if Zneed==(0,0,0): continue
            for Z in vecs:
                if Z!=Zneed: continue
                if bracket_h3(X,Z,p)!=(0,0,0): continue
                if bracket_h3(Y,Z,p)!=(0,0,0): continue
                det=(X[0]*(Y[1]*Z[2]-Y[2]*Z[1])-X[1]*(Y[0]*Z[2]-Y[2]*Z[0])+X[2]*(Y[0]*Z[1]-Y[1]*Z[0]))%p
                if det!=0: cnt+=1
    return cnt

def analyse():
    cS={p:centroid_dim(sc_sl2(p),p) for p in (2,3,5,7)}
    cH={p:centroid_dim(sc_h3(p),p) for p in (2,3,5,7)}
    a2=aut_h3_count(2); a3=aut_h3_count(3)
    formula2=4*6; formula3=9*48
    summary={"records":9,
      "sl2_cent_p2":cS[2],"sl2_cent_odd":cS[3],
      "h3_cent_all":cH[2],
      "agree_p2":1 if cS[2]==cH[2] else 0,
      "disagree_odd":1 if cS[3]!=cH[3] else 0,
      "aut_h3_p2":a2,"aut_h3_p3":a3,
      "formula_p2_ok":1 if a2==formula2 else 0,
      "formula_p3_ok":1 if a3==formula3 else 0}
    return {"sl2_cent":{str(k):v for k,v in cS.items()},"h3_cent":{str(k):v for k,v in cH.items()},
            "aut_h3":{"2":a2,"3":a3},"summary":summary}
def analyse533(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step533prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
