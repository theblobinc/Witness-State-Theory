"""Read-only comparison of current and candidate exact Q(i) normalization.
Run from project root: python3 -m benchmarks.gaussian_rational_normalization
Candidate is not installed in the witness runtime by this benchmark.
"""
import random,time
import sympy as s
from wsqit.multivariate_witness import canonical_germ,parameters,MAX_TOTAL_DEGREE

def candidate(e,xs,p):
    e=s.sympify(e)
    if e.free_symbols-set(xs) or e.has(s.Float,s.nan,s.zoo,s.oo,-s.oo):raise ValueError("not exact")
    try:
        a,b=(s.Poly(q,*xs,domain=s.QQ_I) for q in s.fraction(s.cancel(e,*xs,domain=s.QQ_I)))
    except (s.PolynomialError,s.CoercionFailed) as ex:raise ValueError("not Q(i)") from ex
    if b.is_zero or b.eval(dict(zip(xs,p)))==0 or any(not q.is_zero and q.total_degree()>MAX_TOTAL_DEGREE for q in (a,b)):
        raise ValueError("invalid")
    return a.mul_ground(1/b.LC()),b.monic()

def main():
    rng=random.Random(713);old=fast=0.;count=edges=0
    for n in (2,3,4):
        xs=parameters(n);p=tuple(s.Rational(j,3) for j in range(n))
        for i in range(12):
            u=sum(s.Rational(rng.randint(-3,3),rng.randint(1,4))*x for x in xs)
            v=sum((rng.randint(-2,2)+s.I*rng.randint(-2,2))*x for x in xs)
            e=(u*u+v+s.I)/(1+(u-u.subs(dict(zip(xs,p))))**2)
            t=time.perf_counter();a,b=canonical_germ(e,xs,p);old+=time.perf_counter()-t
            t=time.perf_counter();c,d=candidate(e,xs,p);fast+=time.perf_counter()-t
            assert a.as_expr()==c.as_expr() and b.as_expr()==d.as_expr(),(n,i)
            count+=1
        for e in (s.S.Zero,s.I,1/(xs[0]-p[0]),s.Float(.5)*xs[0],s.sqrt(2)*xs[0],xs[0]**(MAX_TOTAL_DEGREE+1)):
            verdict=[]
            for f in (canonical_germ,candidate):
                try:
                    a,b=f(e,xs,p);verdict.append((a.as_expr(),b.as_expr()))
                except ValueError:verdict.append("rejected")
            assert verdict[0]==verdict[1],(e,verdict)
            edges+=1
    print("exact canonical coefficient matches",count,"edge cases",edges,"baseline seconds",round(old,4),"candidate seconds",round(fast,4),"ratio",round(old/fast,2))

if __name__=="__main__":main()
