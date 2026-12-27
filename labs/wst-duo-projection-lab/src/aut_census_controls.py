import pathlib, json, itertools
H = pathlib.Path(__file__).parent
# Step 527 gen: Aut census controls.
# aff2: basis X,Y, [X,Y]=Y. Aut: phi(Y)=bY (b!=0) since derived=span Y;
# phi(X)=X+cY (the X-coefficient is forced to 1 by [phiX,phiY]=phiY).
# Hence |Aut(aff2,F_p)| = p(p-1). Brute over ALL p^4 maps, det!=0.
# abelian3: every invertible linear map is an automorphism, so
# |Aut| = |GL(3,p)| = (p^3-1)(p^3-p)(p^3-p^2). Brute at p=2 over 512 maps.

def bracket(sc, x, y, p):
    out=[0]*len(x)
    for i in range(len(x)):
        for j in range(len(y)):
            if x[i] and y[j]:
                for k in range(len(out)):
                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return tuple(out)

def brute(sc,p,dim):
    cnt=0
    for flat in itertools.product(range(p), repeat=dim*dim):
        img=[tuple(flat[dim*k:dim*k+dim]) for k in range(dim)]
        # det via generic elimination mod p
        m=[[img[j][i] for j in range(dim)] for i in range(dim)]
        det=1; A=[row[:] for row in m]; okd=True
        for c in range(dim):
            piv=None
            for r in range(c,dim):
                if A[r][c]%p: piv=r; break
            if piv is None: okd=False; break
            if piv!=c: A[c],A[piv]=A[piv],A[c]; det=-det
            det=det*A[c][c]
            inv=pow(A[c][c],-1,p)
            for r in range(dim):
                if r!=c and A[r][c]:
                    f=A[r][c]*inv%p
                    for cc in range(dim): A[r][cc]=(A[r][cc]-f*A[c][cc])%p
        if not okd or det%p==0: continue
        ok=True
        for i in range(dim):
            for j in range(dim):
                if bracket(sc,img[i],img[j],p)!=tuple(sum(sc[i][j][k]*img[k][t] for k in range(dim))%p for t in range(dim)):
                    ok=False; break
            if not ok: break
        if ok: cnt+=1
    return cnt

def sc_aff2(p):
    Z=(0,0); sc=[[Z]*2 for _ in range(2)]
    sc[0][1]=(0,1%p); sc[1][0]=(0,(-1)%p)
    return sc
def sc_ab3(p):
    Z=(0,0,0); return [[Z]*3 for _ in range(3)]
def f_aff(p): return p*(p-1)
def f_ab(p): return (p**3-1)*(p**3-p)*(p**3-p**2)

def analyse():
    aff={}; 
    for p in (2,3,5,7):
        aff[p]={"p":p,"brute":brute(sc_aff2(p),p,2),"formula":f_aff(p)}
    ab={2:{"p":2,"brute":brute(sc_ab3(2),2,3),"formula":f_ab(2)}}
    forms={p:{"p":p,"aff_formula":f_aff(p),"ab_formula":f_ab(p)} for p in (2,3,5,7,11,13)}
    summary={"records":6,
      "aff_brute_p2":aff[2]["brute"],"aff_brute_p3":aff[3]["brute"],"aff_brute_p5":aff[5]["brute"],"aff_brute_p7":aff[7]["brute"],
      "aff_formula_p11":f_aff(11),"aff_formula_p13":f_aff(13),
      "ab_brute_p2":ab[2]["brute"],"ab_formula_p3":f_ab(3),"ab_formula_p5":f_ab(5),"ab_formula_p7":f_ab(7),"ab_formula_p11":f_ab(11),"ab_formula_p13":f_ab(13)}
    return {"aff_brute":{str(k):v for k,v in aff.items()},"ab_brute":{str(k):v for k,v in ab.items()},"formula":{str(k):v for k,v in forms.items()},"summary":summary}
def analyse527(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step527prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
