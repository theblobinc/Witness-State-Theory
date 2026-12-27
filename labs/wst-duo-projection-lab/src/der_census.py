import pathlib, json, itertools, time
H = pathlib.Path(__file__).parent
# Step 532 gen: TWO parallel B.8 lines.
# LINE A: Der(sl2, F_p) census. Derivations D (9 unknowns over F_p) solving
#  D[x,y]=[Dx,y]+[x,Dy] for all basis pairs, exact linear algebra mod p.
#  sl2: p=2: dim Der=6, inner (ad span) dim=2, outer=4 -- char-2 exception
#  (H^1 nonzero). Odd p in {3,5,7}: dim Der=3, inner=3, outer=0 (all
#  derivations inner, as for semisimple algebras in char 0 / good char).
# LINE B: Der(h3, F_p) census, same machinery: dim Der=6, inner=2, outer=4
#  at EVERY p in {2,3,5,7}. Comparison: at p=2 the two censuses agree
#  exactly (6/2/4), as the sl2@2 ~= h3@2 iso (step 532) forces; at odd p
#  they disagree (3/3/0 vs 6/2/4), so Der data separates sl2 from h3 at
#  odd p but not at p=2. Plus: an explicit outer derivation of sl2@2 is
#  extracted from the nullspace and verified directly, and checked NOT
#  to lie in the inner (adjoint) span.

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

def der_system(sc,p):
    rows=[]
    for i in range(3):
        for j in range(3):
            for k in range(3):
                row=[0]*9
                for t in range(3): row[k+3*t]=(row[k+3*t]+sc[i][j][t])%p
                for a in range(3): row[a+3*i]=(row[a+3*i]-sc[a][j][k])%p
                for a in range(3): row[a+3*j]=(row[a+3*j]-sc[i][a][k])%p
                if any(v%p for v in row): rows.append([v%p for v in row])
    return rows

def der_dim(sc,p):
    _,piv=rref(der_system(sc,p),p,9)
    return 9-len(piv)

def inner_vecs(sc):
    vecs=[]
    for i in range(3):
        v=[0]*9
        for j in range(3):
            for a in range(3): v[a+3*j]=sc[i][j][a]
        vecs.append(v)
    return vecs

def rank_of(vecs,p):
    _,piv=rref(vecs,p,9); return len(piv)

def is_derivation(sc,D,p):
    # D[a+3*b] = a-th coord of D(e_b)
    def Dv(x):
        return tuple(sum(D[a+3*b]*x[b] for b in range(3))%p for a in range(3))
    def bracket(x,y):
        out=[0]*3
        for i in range(3):
            for j in range(3):
                for k in range(3): out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
        return tuple(out)
    E=[(1,0,0),(0,1,0),(0,0,1)]
    for i in range(3):
        for j in range(3):
            lhs=Dv(bracket(E[i],E[j]))
            bi=bracket(Dv(E[i]),E[j]); bj=bracket(E[i],Dv(E[j]))
            rhs=tuple((bi[k]+bj[k])%p for k in range(3))
            if lhs!=rhs: return False
    return True

def find_outer_sl2_p2():
    p=2; sc=sc_sl2(p)
    A,piv=rref(der_system(sc,p),p,9)
    free=[c for c in range(9) if c not in piv]
    basis=[]
    for f in free:
        v=[0]*9; v[f]=1
        for row_idx,c in enumerate(piv): v[c]=(-A[row_idx][f])%p
        basis.append(v)
    inn=inner_vecs(sc); inn_rank=rank_of(inn,p)
    # search basis vectors then pairwise sums for an outer derivation
    cands=basis+[ [(x+y)%p for x,y in zip(basis[i],basis[j])] for i in range(len(basis)) for j in range(i+1,len(basis))]
    for v in cands:
        if rank_of(inn+[v],p)>inn_rank and is_derivation(sc,v,p):
            return v
    return None

def census(scf):
    der={}; inn={}
    for p in (2,3,5,7):
        sc=scf(p); der[p]=der_dim(sc,p); inn[p]=rank_of(inner_vecs(sc),p)
    return der,inn

def analyse():
    dS,iS=census(sc_sl2); dH,iH=census(sc_h3)
    outer=find_outer_sl2_p2()
    outer_ok = outer is not None and is_derivation(sc_sl2(2),outer,2)
    summary={"records":9,
      "sl2_der_p2":dS[2],"sl2_der_p3":dS[3],"sl2_der_p5":dS[5],"sl2_der_p7":dS[7],
      "sl2_inner_p2":iS[2],"sl2_outer_p2":dS[2]-iS[2],"sl2_outer_odd":0,
      "h3_der_all":dH[2],"h3_inner_all":iH[2],"h3_outer_all":dH[2]-iH[2],
      "agree_p2":1 if (dS[2],iS[2])==(dH[2],iH[2]) else 0,
      "outer_explicit_ok":1 if outer_ok else 0,
      "outer_flat": outer if outer else []}
    return {"sl2_der":{str(k):v for k,v in dS.items()},"sl2_inner":{str(k):v for k,v in iS.items()},
            "h3_der":{str(k):v for k,v in dH.items()},"h3_inner":{str(k):v for k,v in iH.items()},
            "outer_flat":outer,"summary":summary}
def analyse532(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step532prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
