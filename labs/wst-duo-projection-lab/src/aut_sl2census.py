import pathlib, json, itertools, time
H = pathlib.Path(__file__).parent
# Step 531 gen: TWO parallel B.8 lines (Hugh Dec 24 ~5:14 AM: parallel lines,
# no serial headlines).
# LINE A: Aut(sl2, F_p) census. Basis H,E,F: [H,E]=2E, [H,F]=-2F, [E,F]=H.
#  Conjugation by GL(2,p) gives |PGL(2,p)| = p(p^2-1) distinct automorphisms
#  (verified by enumerating all GL(2,p) and collecting distinct adjoint maps).
#  Brute force over ALL maps: p=3: 24 = |PGL(2,3)| (conjugation exhausts Aut);
#  p=2: 24, NOT 6 -- the char-2 exception: sl2@2 is Heisenberg@2, whose Aut
#  order is 24 (step 526); 18 of the 24 automorphisms are non-conjugation.
# LINE B: iso torsor sl2@2 -> h3@2. h3 basis X,Y,Z, [X,Y]=Z. Brute over all
#  invertible maps F_2^3: exactly 24 algebra isomorphisms sl2@2 -> h3@2
#  (= |Aut(h3@2)|, torsor under Aut). Explicit iso phi: H->Z, E->X, F->Y
#  verified directly ([E,F]=H maps to [X,Y]=Z; [H,E]=2E=0 maps to [Z,X]=0).

def bracket(sc, x, y, p):
    out=[0]*3
    for i in range(3):
        for j in range(3):
            if x[i] and y[j]:
                for k in range(3):
                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p
    return tuple(out)

def det_ok(img,p):
    m=[[img[j][i] for j in range(3)] for i in range(3)]
    det=1; A=[row[:] for row in m]
    for c in range(3):
        piv=None
        for r in range(c,3):
            if A[r][c]%p: piv=r; break
        if piv is None: return False
        if piv!=c: A[c],A[piv]=A[piv],A[c]; det=-det
        det=det*A[c][c]; inv=pow(A[c][c],-1,p)
        for r in range(3):
            if r!=c and A[r][c]:
                f=A[r][c]*inv%p
                for cc in range(3): A[r][cc]=(A[r][cc]-f*A[c][cc])%p
    return det%p!=0

def is_aut(sc, img, p):
    for i in range(3):
        for j in range(3):
            if bracket(sc,img[i],img[j],p)!=tuple(sum(sc[i][j][k]*img[k][t] for k in range(3))%p for t in range(3)):
                return False
    return True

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

def brute_aut(sc,p):
    cnt=0
    for flat in itertools.product(range(p), repeat=9):
        img=[tuple(flat[3*k:3*k+3]) for k in range(3)]
        if det_ok(img,p) and is_aut(sc,img,p): cnt+=1
    return cnt

def conj_count(p):
    def mm(A,B): return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2))%p for j in range(2)) for i in range(2))
    def inv2(A):
        d=(A[0][0]*A[1][1]-A[0][1]*A[1][0])%p; di=pow(d,-1,p)
        return ((A[1][1]*di%p, (-A[0][1])*di%p), ((-A[1][0])*di%p, A[0][0]*di%p))
    basis=[((1,0),(0,p-1)), ((0,1),(0,0)), ((0,0),(1,0))]
    seen=set()
    for a,b,c,d in itertools.product(range(p),repeat=4):
        if (a*d-b*c)%p==0: continue
        A=((a,b),(c,d)); Ai=inv2(A); img=[]
        for X in basis:
            Y=mm(mm(A,X),Ai)
            img.append((Y[0][0], Y[0][1], Y[1][0]))
        seen.add(tuple(img))
    return len(seen)

def is_iso(scA, scB, img, p):
    # img[k] = image of k-th basis vector of A, in B coordinates
    for i in range(3):
        for j in range(3):
            lhs=bracket(scB,img[i],img[j],p)
            rhs=tuple(sum(scA[i][j][k]*img[k][t] for k in range(3))%p for t in range(3))
            if lhs!=rhs: return False
    return True

def brute_iso_count(p):
    scA=sc_sl2(p); scB=sc_h3(p); cnt=0
    for flat in itertools.product(range(p), repeat=9):
        img=[tuple(flat[3*k:3*k+3]) for k in range(3)]
        if det_ok(img,p) and is_iso(scA,scB,img,p): cnt+=1
    return cnt

def explicit_iso_ok():
    # phi: H->Z=(0,0,1), E->X=(1,0,0), F->Y=(0,1,0) at p=2
    img=[(0,0,1),(1,0,0),(0,1,0)]
    return is_iso(sc_sl2(2), sc_h3(2), img, 2) and det_ok(img,2)

def analyse():
    brute={p: brute_aut(sc_sl2(p),p) for p in (2,3)}
    conj={p: conj_count(p) for p in (2,3,5,7)}
    iso=brute_iso_count(2)
    expl=explicit_iso_ok()
    summary={"records":7,
      "brute_p2":brute[2],"brute_p3":brute[3],
      "conj_p2":conj[2],"conj_p3":conj[3],"conj_p5":conj[5],"conj_p7":conj[7],
      "extra_p2":brute[2]-conj[2],
      "iso_maps_p2":iso,"explicit_iso_ok":1 if expl else 0}
    return {"brute":{str(k):v for k,v in brute.items()},"conj":{str(k):v for k,v in conj.items()},
            "iso_maps_p2":iso,"explicit_iso_ok":expl,"summary":summary}
def analyse531(): return analyse()
if __name__=="__main__":
    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))
    (H/"step531prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")
