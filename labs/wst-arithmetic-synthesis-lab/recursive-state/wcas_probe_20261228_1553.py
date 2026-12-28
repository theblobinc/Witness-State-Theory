
import json
out={}
# Collatz first-drop: for odd n, steps of odd-map T(n)=(3n+1)/2^{v2(3n+1)} until value < n; record per odd-step-count k the minimal n
best={}
N=200001
for n in range(3,N,2):
    x=n; k=0
    while True:
        m=3*x+1; v=(m & -m).bit_length()-1; x=m>>v; k+=1
        if x<n: break
        if k>200: break
    if k not in best or n<best[k]: best[k]=n
out["collatz_firstdrop_argmin"]={str(k):best[k] for k in sorted(best)[:25]}
out["collatz_range"]="odd 3..200001"
# Projection SNF predictions: A45 -> Z/46 ; D46 -> Z/2 x Z/2
try:
    import sympy
    from sympy.matrices.normalforms import smith_normal_form
    from sympy import ZZ
    def cartan_A(n):
        M=sympy.zeros(n,n)
        for i in range(n):
            M[i,i]=2
            if i+1<n: M[i,i+1]=-1; M[i+1,i]=-1
        return M
    def cartan_D(n):
        M=cartan_A(n)
        M[n-2,n-1]=0; M[n-1,n-2]=0; M[n-3,n-1]=-1; M[n-1,n-3]=-1
        return M
    res={}
    for name,M in [("A45",cartan_A(45)),("D46",cartan_D(46))]:
        S=smith_normal_form(M,domain=ZZ)
        diag=[abs(S[i,i]) for i in range(min(S.shape))]
        tail=[d for d in diag if d!=1]
        res[name]={"det":int(abs(M.det())),"snf_nonunit_tail":tail}
    out["snf"]=res
except Exception as e:
    out["snf_error"]=str(e)[:200]
print("WCAS1553_RESULT", json.dumps(out))
