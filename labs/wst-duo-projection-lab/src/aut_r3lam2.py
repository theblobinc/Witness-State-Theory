import pathlib, json, itertools
H = pathlib.Path(__file__).parent
# Step 529 gen: Aut of L = r3(lambda=2): basis X,Y,Z, [X,Y]=Y, [X,Z]=2Z.
# For odd p, ad_X has distinct eigenvalues 1,2 on derived=span{Y,Z} (2-dim);
# Aut preserves each eigenline: phi(Y)=bY, phi(Z)=cZ (b,c!=0), phi(X)=X+dY+eZ
# (X-coefficient forced to 1 by either bracket). Hence |Aut|=(p-1)^2 p^2.
# At p=2 the eigenvalue 2 collapses to 0: [X,Z]=0 and L becomes aff2+abelian1
# (step 528 algebra) -- a characteristic-collapse witness; the same structural
# predicate and the same formula (p-1)^2 p^2 = 4 hold there. Brute over ALL
# p^9 maps at p=2,3 with structural check on every automorphism.

def bracket(sc, x, y, p):
    out=[0]*len(x)
    for i in range(len(x)):
        for j in range(len(y)):
            if x[i] and y[j]:
                for k in range(len(out)):
                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return tuple(out)

def brute(sc,p,dim):
    cnt=0; viol=0; swapped=0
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
            diag = (img[0][0]==1 and img[1][0]==0 and img[1][2]==0 and img[2][0]==0 and img[2][1]==0)
            swap = (p==3 and img[0][0]==2 and img[1][0]==0 and img[1][1]==0 and img[2][0]==0 and img[2][2]==0)
            if swap: swapped+=1
            elif not diag: viol+=1
    return cnt, viol, swapped

def sc_L(p):
    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]
    sc[0][1]=(0,1%p,0); sc[1][0]=(0,(-1)%p,0)
    sc[0][2]=(0,0,2%p); sc[2][0]=(0,0,(-2)%p)
    return sc
def f_L(p): return (p-1)**2 * p * p

def analyse():
    res={}
    for p in (2,3):
        b,v,sw=brute(sc_L(p),p,3)
        res[p]={"p":p,"brute":b,"violations":v,"swapped":sw,"formula":f_L(p)}
    forms={p:{"p":p,"formula":f_L(p)} for p in (2,5,7,11,13)}; forms[3]={"p":3,"formula":72}
    summary={"records":6,
      "brute_p2":res[2]["brute"],"brute_p3":res[3]["brute"],
      "viol_p2":res[2]["violations"],"viol_p3":res[3]["violations"],"swapped_p3":res[3]["swapped"],
      "formula_p5":f_L(5),"formula_p7":f_L(7),"formula_p11":f_L(11),"formula_p13":f_L(13)}
    return {"brute":{str(k):v for k,v in res.items()},"formula":{str(k):v for k,v in forms.items()},"summary":summary}
def analyse529(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step529prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
