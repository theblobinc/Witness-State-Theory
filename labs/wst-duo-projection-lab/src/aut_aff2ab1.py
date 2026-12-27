import pathlib, json, itertools
H = pathlib.Path(__file__).parent
# Step 528 gen: Aut of L = aff2 (+) abelian1: basis X,Y,Z, [X,Y]=Y, Z central.
# Derived = span Y (1-dim), centre = span Z (1-dim), derived != centre.
# Aut must preserve both lines: phi(Y)=bY (b!=0), phi(Z)=fZ (f!=0);
# phi(X)=aX+dY+eZ with [phiX,phiY]=abY=phi(Y) forcing a=1.
# Hence |Aut(L,F_p)| = (p-1)^2 * p^2. Brute over ALL p^9 maps at p=2,3,
# with a structural check on every automorphism (0 violations expected).

def bracket(sc, x, y, p):
    out=[0]*len(x)
    for i in range(len(x)):
        for j in range(len(y)):
            if x[i] and y[j]:
                for k in range(len(out)):
                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return tuple(out)

def brute(sc,p,dim):
    cnt=0; viol=0
    for flat in itertools.product(range(p), repeat=dim*dim):
        img=[tuple(flat[dim*k:dim*k+dim]) for k in range(dim)]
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
        if ok:
            cnt+=1
            if not (img[0][0]==1 and img[1][0]==0 and img[1][2]==0 and img[2][0]==0 and img[2][1]==0):
                viol+=1
    return cnt, viol

def sc_L(p):
    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]
    sc[0][1]=(0,1%p,0); sc[1][0]=(0,(-1)%p,0)
    return sc
def f_L(p): return (p-1)**2 * p * p

def analyse():
    res={}
    for p in (2,3):
        b,v=brute(sc_L(p),p,3)
        res[p]={"p":p,"brute":b,"violations":v,"formula":f_L(p)}
    forms={p:{"p":p,"formula":f_L(p)} for p in (2,3,5,7,11,13)}
    summary={"records":6,
      "brute_p2":res[2]["brute"],"brute_p3":res[3]["brute"],
      "viol_p2":res[2]["violations"],"viol_p3":res[3]["violations"],
      "formula_p5":f_L(5),"formula_p7":f_L(7),"formula_p11":f_L(11),"formula_p13":f_L(13)}
    return {"brute":{str(k):v for k,v in res.items()},"formula":{str(k):v for k,v in forms.items()},"summary":summary}
def analyse528(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step528prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
