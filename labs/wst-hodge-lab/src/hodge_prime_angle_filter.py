"""Exact prime-factor spectral projector and Fermat plane pairing replay."""
from fractions import Fraction as Q
from math import gcd
from functools import reduce
import json, argparse, hashlib

def factors(n):
    out={}
    p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1
            n//=p
        p+=1
    if n>1: out[n]=1
    return out

def ramanujan(d,k):
    # c_d(k) = product of local prime-power sums
    result=1
    for p,e in factors(d).items():
        pe=p**e
        if k%pe==0: result*=pe-pe//p
        elif k%(pe//p)==0: result*=-pe//p
        else: return 0
    return result

def conv(a,b):
    d=len(a)
    c=[0]*d
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[(i+j)%d]+=x*y
    return c

def prime_filter(d,q=Q(0)):
    # Polynomial heat endpoint: q=e^-t, average over order-p subgroup.
    v=[Q(1)]+[Q(0)]*(d-1)
    for p in factors(d):
        w=[Q(0)]*d
        w[0]=1
        for j in range(p): w[j*d//p]+=(q-1)/p
        v=conv(v,w)
    return v

def heat_equation_check(d,q):
    v=[Q(1)]+[Q(0)]*(d-1)
    derivative=[Q(0)]*d
    generator=derivative[:]
    for p in factors(d):
        a=[Q(0)]*d
        for j in range(p): a[j*d//p]=Q(1,p)
        w=[(q-1)*x for x in a]
        w[0]+=1
        derivative=[x+y for x,y in zip(conv(derivative,w),conv(v,a))]
        v=conv(v,w)
        generator=[x+y for x,y in zip(generator,a)]
    assert [q*x for x in derivative]==conv(generator,v)
    assert v==prime_filter(d,q)

def pairings(xs):
    if not xs:
        yield []
    else:
        for j in range(1,len(xs)):
            rest=xs[1:j]+xs[j+1:]
            for tail in pairings(rest):
                yield [(xs[0],xs[j])]+tail

def plane_projection(m,alpha,pairs):
    # G=(Z/m)^6 / diagonal on a Fermat fourfold.
    # If character nontrivial on stabilizer, averaging kills [L].
    if any((alpha[i]+alpha[j])%m for i,j in pairs):
        return Q(0)
    g=reduce(gcd,alpha,m); d=m//g
    plain=[1]+[0]*(d-1)
    weighted=plain[:]
    for i,j in pairs:
        a=alpha[i]//g
        u=[0]*d
        w=[0]*d
        for delta in range(m):
            u[a*delta%d]+=1
            w[a*delta%d]+=1-m if delta==0 else 1
        plain=conv(plain,u)
        weighted=conv(weighted,w)
    # L intersects translate in dimension number_of_equal_pairs-1.
    # Intersection = (1-(1-m)^number_of_equal_pairs)/m.
    return Q(sum(ramanujan(d,k)*(plain[k]-weighted[k]) for k in range(d)),m**4)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--json-out")
    a=p.parse_args()
    rows=[]
    for d in range(2,301):
        f=prime_filter(d)
        exact=[Q(ramanujan(d,k),d) for k in range(d)]
        assert f==exact
        # integer numerator convolution avoids slow Fraction convolution
        num=[ramanujan(d,k) for k in range(d)]
        assert conv(num,num)==[d*x for x in num]
        assert sum(num)==0
        # Rational heat/graft member at q=1/2; its limit q=0 is exact.
        half=prime_filter(d,Q(1,2))
        assert conv(half,f)==f
        rows.append({"order":d,"primes":list(factors(d)),"support":sum(x!=0 for x in num),
                     "projector_trace":num[0]})
    planes=[]
    for m in [6,25,49,70,110,114,140,168,300]:
        alpha=[1,m-1,1,m-1,1,m-1]
        matches=list(pairings(list(range(6))))
        vals=[plane_projection(m,alpha,pairs) for pairs in matches]
        expected=Q(ramanujan(m,0),m)
        assert all(v==expected if all((alpha[i]+alpha[j])%m==0 for i,j in pairs) else v==0
                   for pairs,v in zip(matches,vals))
        planes.append({"degree":m,"alpha":alpha,"matching_count":len(matches),
                       "nonzero":sum(v!=0 for v in vals),"nonzero_pairing":str(expected)})
    seeds=[[1,7,78,79,86,91],[1,13,43,72,103,110],[1,13,43,80,102,103]]
    seed_checks=[]
    for alpha in seeds:
        vals=[plane_projection(114,alpha,pairs) for pairs in pairings(list(range(6)))]
        assert all(v==0 for v in vals)
        seed_checks.append({"alpha":alpha,"pairings_checked":len(vals),"nonzero":0})
    heat_orders=[6,25,49,114,300]
    for d in heat_orders:
        heat_equation_check(d,Q(1,2))
    digest=hashlib.sha256(json.dumps(rows,sort_keys=True,separators=(",",":")).encode()).hexdigest()
    result={"schema":"wst-hodge-prime-angle-filter/v1",
            "scope":"Exact finite group algebra and classical linear-plane intersection formula; no novel nonpaired cycle.",
            "projector_checks":len(rows),"orders":[2,300],"all_rows_sha256":digest,
            "selected_projectors":[r for r in rows if r["order"] in heat_orders],
            "rational_heat_equation_orders":heat_orders,"paired_geometric_controls":planes,"degree114_negative_controls":seed_checks}
    s=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:f.write(s)
    else:print(s,end="")
if __name__=="__main__":main()
