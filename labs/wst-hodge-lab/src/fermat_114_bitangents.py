"""Exact bitangent elimination for the 114 A-model's generic branch quartic.

Certificates use polynomials over Q[q], checked at the good q=1
specialization for generic squarefreeness and nonvanishing.
The geometric contraction of seven exceptional curves is separate.
"""
import json
import sympy as S

def run():
    l,m,q=S.symbols('l m q')
    a,b=q**-5,q**4
    p=(a*m+b*m**3)/2
    r=(a*l+3*b*l*m**2-p**2)/2
    f=S.together(2*p*r-(1+3*b*l**2*m)).as_numer_denom()[0]
    g=S.together(r**2-b*l**3).as_numer_denom()[0]
    subs=S.subresultants(g,f,l)
    assert [S.degree(x,l) for x in subs]==[3,2,1,0]
    R=S.cancel(subs[-1]/(512*q**48)); assert S.Poly(R,m,q)
    L=S.Poly(subs[-2],l)
    h1,h0=L.nth(1),L.nth(0)
    R1=R.subs(q,1); H1=h1.subs(q,1)
    assert S.degree(R,m)==S.degree(R1,m)==27
    assert S.degree(h1,m)==S.degree(H1,m)
    assert S.gcd(R1,S.diff(R1,m))==1 and S.gcd(R1,H1)==1
    assert S.expand(R.subs(m,0))==-4096*q**45
    # The specialization shows nonzero discriminant and resultant,
    # so generically all 27 roots are distinct and h1 does not vanish.
    # For each root, f,g have a common l and the subresultant
    # forces l=-h0/h1. Nonzero m and q prevent degree loss.
    assert S.degree(f,l)==2 and S.degree(g,l)==3
    assert S.expand(S.Poly(f,l).LC())==-24*m*q**19 and S.expand(S.Poly(g,l).LC())==-64*q**24
    # No other excluded bitangent: lines v-coefficient zero are
    # u=0 or w=c*u. The latter meet the hyperflex point simply.
    return dict(schema="wst-fermat-114-bitangent-elimination/v1",
        branch="q^-5*u*v*w^2 + q^4*u*v^3 + u^3*w + w^4",
        chart="v=l*u+m*w",square="(w^2+p*u*w+r*u^2)^2",
        p=str(p),r=str(r),equations=[str(S.expand(f)),str(S.expand(g))],
        resultant=str(S.expand(R)),
        l_formula=str(S.factor(-h0/h1)),
        degrees=[S.degree(R,m).__int__(),S.degree(h1,m).__int__()],
        specialization_resultant=str(R1),
        specialization_squarefree=True,specialization_linear_subresultant_coprime=True,
        generic_bitangents=28,exceptional_curves=56,
        scope="Exact elimination; geometric identification uses smooth degree-two del Pezzo theory. No explicit seven-curve selection or contraction computed.")

if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))
