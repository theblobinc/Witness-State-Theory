import pathlib, json, itertools, time
H = pathlib.Path(__file__).parent
# Step 530 gen: exceptional-prime census in lambda for r3(lambda):
# L_lam: basis X,Y,Z, [X,Y]=Y, [X,Z]=lam*Z, lam in F_p^*.
# ad_X eigenvalues on derived span{Y,Z} are 1 and lam. An automorphism scales
# X by a and must send the eigenvalue multiset {1,lam} to {a, a*lam} = {1,lam}.
#  - lam = 1: ad_X = id on derived; any GL(2,p) on derived, a=1:
#    |Aut| = p^2 * |GL(2,p)| = p^2 (p^2-1)(p^2-p).
#  - lam = -1 (p odd): a=1 diagonal forms PLUS a=-1 swap forms:
#    |Aut| = 2 (p-1)^2 p^2. (Step 530's p=3 exception is exactly this case:
#    lam=2 = -1 mod 3.)
#  - generic lam not in {0,1,-1}: a=1 diagonal only: |Aut| = (p-1)^2 p^2.
#  - lam = 0: aff2+abelian1 (step 528): (p-1)^2 p^2.
# Brute over ALL p^9 maps at p=2 (lam=1) and p=3 (lam=1,2) with a structural
# form check on every automorphism; structured candidate enumeration at p=5
# (lam=4 swap case, lam=2 generic) verifying every candidate is an automorphism.

def bracket(sc, x, y, p):
    out=[0]*len(x)
    for i in range(len(x)):
        for j in range(len(y)):
            if x[i] and y[j]:
                for k in range(len(out)):
                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return tuple(out)

def is_aut(sc, img, p, dim=3):
    for i in range(dim):
        for j in range(dim):
            if bracket(sc,img[i],img[j],p)!=tuple(sum(sc[i][j][k]*img[k][t] for k in range(dim))%p for t in range(dim)):
                return False
    return True

def det_ok(img,p,dim=3):
    m=[[img[j][i] for j in range(dim)] for i in range(dim)]
    det=1; A=[row[:] for row in m]
    for c in range(dim):
        piv=None
        for r in range(c,dim):
            if A[r][c]%p: piv=r; break
        if piv is None: return False
        if piv!=c: A[c],A[piv]=A[piv],A[c]; det=-det
        det=det*A[c][c]
        inv=pow(A[c][c],-1,p)
        for r in range(dim):
            if r!=c and A[r][c]:
                f=A[r][c]*inv%p
                for cc in range(dim): A[r][cc]=(A[r][cc]-f*A[c][cc])%p
    return det%p!=0

def form_ok(img,p,lam):
    # img[k] = image of k-th basis vector, as coordinate tuple
    if img[0][1:] != (0,0) and False: return False
    a=img[0][0]
    # derived images must lie in derived span{Y,Z}: first coordinate 0
    if img[1][0]!=0 or img[2][0]!=0: return False
    if lam==1:
        return a==1  # any GL(2) block on derived, checked invertible separately
    diag = (a==1 and img[1][2]==0 and img[2][1]==0)
    if diag: return True
    if lam==p-1:  # lam = -1: swap form with a=-1
        return (a==p-1 and img[1][1]==0 and img[2][2]==0)
    return False

def brute(sc,p,lam):
    cnt=0; viol=0
    for flat in itertools.product(range(p), repeat=9):
        img=[tuple(flat[3*k:3*k+3]) for k in range(3)]
        if not det_ok(img,p): continue
        if is_aut(sc,img,p):
            cnt+=1
            if not form_ok(img,p,lam): viol+=1
    return cnt, viol

def structured(p,lam):
    # enumerate all candidate forms, verify each is an automorphism
    sc=sc_L(p,lam); cnt=0; bad=0
    forms=[]
    if lam==1:
        blocks=[(b,c,d,e) for b in range(p) for c in range(p) for d in range(p) for e in range(p) if (b*e-c*d)%p!=0]
        for (b,c,d,e) in blocks:
            for u in range(p):
                for v in range(p):
                    forms.append(((1,u,v),(0,b,c),(0,d,e)))
    else:
        for b in range(1,p):
            for c in range(1,p):
                for u in range(p):
                    for v in range(p):
                        forms.append(((1,u,v),(0,b,0),(0,0,c)))
        if lam==p-1:
            for b in range(1,p):
                for c in range(1,p):
                    for u in range(p):
                        for v in range(p):
                            forms.append(((p-1,u,v),(0,0,b),(0,c,0)))
    for img in forms:
        if det_ok(img,p) and is_aut(sc,img,p): cnt+=1
        else: bad+=1
    return cnt, bad, len(forms)

def sc_L(p,lam):
    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]
    sc[0][1]=(0,1%p,0); sc[1][0]=(0,(-1)%p,0)
    sc[0][2]=(0,0,lam%p); sc[2][0]=(0,0,(-lam)%p)
    return sc

def f_census(p,lam):
    lam%=p
    if lam==1: return p*p*(p*p-1)*(p*p-p)
    if lam==p-1 and p>2: return 2*(p-1)**2*p*p
    return (p-1)**2*p*p

def analyse():
    brute_res={}
    for (p,lam) in ((2,1),(3,1),(3,2)):
        b,v=brute(sc_L(p,lam),p,lam)
        brute_res[f"{p},{lam}"]={"p":p,"lam":lam,"brute":b,"violations":v,"formula":f_census(p,lam)}
    struct_res={}
    for (p,lam) in ((5,4),(5,2),(5,1)):
        c,bad,n=structured(p,lam)
        struct_res[f"{p},{lam}"]={"p":p,"lam":lam,"structured":c,"bad":bad,"candidates":n,"formula":f_census(p,lam)}
    table={}
    for p in (3,5,7):
        for lam in range(1,p):
            table[f"{p},{lam}"]=f_census(p,lam)
    summary={"records":3+3,
      "brute_p2_l1":brute_res["2,1"]["brute"],"brute_p3_l1":brute_res["3,1"]["brute"],"brute_p3_l2":brute_res["3,2"]["brute"],
      "viol_total":sum(r["violations"] for r in brute_res.values()),
      "struct_p5_l4":struct_res["5,4"]["structured"],"struct_p5_l2":struct_res["5,2"]["structured"],"struct_p5_l1":struct_res["5,1"]["structured"],
      "struct_bad_total":sum(r["bad"] for r in struct_res.values()),
      "table_p7_l6":table["7,6"],"table_p7_l2":table["7,2"],"table_p5_l3":table["5,3"]}
    return {"brute":brute_res,"structured":struct_res,"table":table,"summary":summary}
def analyse530(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step530prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
