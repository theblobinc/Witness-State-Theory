"""Exact convex spatial exclusion for cyclotomic witness layouts.

Signs are certified at the largest real cyclotomic trace root by rational
interval refinement. No floating-point tolerance or implied new seam.
"""
from itertools import combinations
from functools import cmp_to_key
import sympy as s
from .weighted_cyclotomic_geometry import realize
from .wst_scalar import unpack

MAX_SIGN_BITS=256

class Field:
    def __init__(self,m):
        self.m=m;self.t=s.Symbol("t");self.u=s.Symbol("u")
        t,u=self.t,self.u
        self.phi=s.Poly(s.cyclotomic_poly(m,t),t,domain=s.QQ)
        d=self.phi.degree()//2
        # Reciprocal cyclotomic polynomial: Phi(t)/t^d = H(t+1/t).
        C=[s.Poly(2,u,domain=s.QQ),s.Poly(u,u,domain=s.QQ)]
        for _ in range(2,d+1):C.append(C[1]*C[-1]-C[-2])
        self.trace=s.Poly(self.phi.nth(d),u,domain=s.QQ)
        for j in range(1,d+1):self.trace+=self.phi.nth(d+j)*C[j]
        if self.trace.degree()!=d:raise ArithmeticError("trace polynomial degree")
        # sin(theta*k)/sin(theta) = U_(k-1)(cos(theta)).
        self.sin=[s.Poly(0,u,domain=s.QQ),s.Poly(1,u,domain=s.QQ)]
        for _ in range(2,2*d+1):self.sin.append(s.Poly(u,u,domain=s.QQ)*self.sin[-1]-self.sin[-2])
        self.cos=C;self.cache={};self.interval=None
    def element(self,v):
        return s.Poly(sum(unpack(x,"Z")*self.t**j for j,x in enumerate(v)),self.t,domain=s.QQ).rem(self.phi)
    def conj(self,p):
        return s.Poly(sum(c*self.t**((-k[0])%self.m) for k,c in p.terms()),self.t,domain=s.QQ).rem(self.phi)
    def sign(self,p):
        p=p.rem(self.trace)
        if p.is_zero:return 0
        key=tuple(p.all_coeffs())
        if key in self.cache:return self.cache[key]
        # Largest real root of H is 2*cos(2*pi/m). For nonzero p
        # irreducibility guarantees nonzero evaluation at this root.
        for bits in (8,16,32,64,128,256):
            if self.interval is None or self.interval[1]-self.interval[0]>s.Rational(1,2**bits):
                self.interval=self.trace.intervals(eps=s.Rational(1,2**bits))[-1][0]
            a,b=self.interval;lo=hi=s.S.Zero
            for c in p.all_coeffs():
                vals=(lo*a,lo*b,hi*a,hi*b)
                lo=min(vals)+c;hi=max(vals)+c
            if lo>0 or hi<0:
                ans=1 if lo>0 else -1
                self.cache[key]=ans;return ans
        raise ValueError("exact sign refinement budget exhausted")
    def cross(self,a,b):
        p=(self.conj(a)*b).rem(self.phi)
        q=s.Poly(0,self.u,domain=s.QQ)
        for (k,),c in p.terms():q+=c*self.sin[k]
        return self.sign(q)
    def dot(self,a,b):
        p=(self.conj(a)*b).rem(self.phi)
        # Compute twice the real part using the trace recurrence.
        q=s.Poly(0,self.u,domain=s.QQ)
        C0=s.Poly(2,self.u,domain=s.QQ);C1=s.Poly(self.u,self.u,domain=s.QQ)
        cs=[C0,C1]
        for k in range(2,p.degree()+1 if not p.is_zero else 2):
            cs.append(C1*cs[-1]-cs[-2])
        for (k,),c in p.terms():q+=c*cs[k]
        return self.sign(q)

def classify(F,A,B):
    """SAT with exact projection ordering, on full-dimensional convex polygons."""
    if {tuple(p.all_coeffs()) for p in A}=={tuple(p.all_coeffs()) for p in B}:
        return "coincident"
    touching=[]
    for P in (A,B):
        for i,a in enumerate(P):
            e=P[(i+1)%len(P)]-a
            cmp=lambda p,q:F.cross(e,p-q)
            aa=sorted(A,key=cmp_to_key(cmp));bb=sorted(B,key=cmp_to_key(cmp))
            left,right=cmp(aa[-1],bb[0]),cmp(bb[-1],aa[0])
            if left<0 or right<0:return "disjoint"
            if left==0:touching.append((e,[p for p in aa if cmp(p,aa[-1])==0],[p for p in bb if cmp(p,bb[0])==0]))
            if right==0:touching.append((e,[p for p in aa if cmp(p,aa[0])==0],[p for p in bb if cmp(p,bb[-1])==0]))
    if not touching:return "interior-overlap"
    e,aa,bb=touching[0]
    if len(aa)==1 or len(bb)==1:return "point-contact"
    cmp=lambda p,q:F.dot(e,p-q)
    aa=sorted(aa,key=cmp_to_key(cmp));bb=sorted(bb,key=cmp_to_key(cmp))
    lo=max((aa[0],bb[0]),key=cmp_to_key(cmp));hi=min((aa[-1],bb[-1]),key=cmp_to_key(cmp))
    r=cmp(hi,lo)
    if r<0:raise ArithmeticError("inconsistent separating axes")
    if r==0:return "point-contact"
    return "shared-edge" if aa==bb else "partial-edge-contact"

def _audit_layout(r):
    if not r["all_seams_consistent"]:raise ValueError("consistent layout required")
    F=Field(unpack(r["order"],"Z"))
    data={f["id"]:(f["component"],[F.element(v["coordinate"]) for v in f["vertices"]]) for f in r["faces"]}
    attached={tuple(sorted((e["source"],e["target"]))) for e in r["edges"]}
    rows=[];skipped=0
    for a,b in combinations(sorted(data),2):
        ca,A=data[a];cb,B=data[b]
        if ca!=cb:skipped+=1;continue
        kind=classify(F,A,B)
        declared=(a,b) in attached
        if declared and kind!="shared-edge":raise ArithmeticError("declared seam not a full common edge")
        rows.append({"faces":[a,b],"kind":kind,"declared_seam":declared})
    return {"profile":"wsqit-exact-convex-spatial-audit/v1","network_signature":r["network_signature"],
            "pairs":rows,"independent_frame_pairs_not_compared":skipped,
            "all_interiors_disjoint":all(p["kind"] not in ("coincident","interior-overlap") for p in rows),
            "unattached_boundary_contacts":[p for p in rows if not p["declared_seam"] and p["kind"] not in ("disjoint","coincident","interior-overlap")]}

def spatial_audit(net):return _audit_layout(realize(net))
