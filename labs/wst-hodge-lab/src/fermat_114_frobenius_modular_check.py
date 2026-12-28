#!/usr/bin/env python3
"""Independent modular cyclic-convolution check of normalized Jacobi sums."""
import json
from math import gcd
import numpy as np
import sympy as S
m=114;p=229;g=6; root=pow(g,(p-1)//m,p)
words={'beta':(39,80,109,5,108,1,43,103,82,25,32,57),
'carrier':(39,57,63,80,103,1,25,43,57,102),
'seed1':(1,7,78,79,86,91),'seed2':(1,13,43,72,103,110),'seed3':(1,13,43,80,102,103),
'rho':(23,41,64,66,71,77)}
expected={'beta':85,'carrier':61,'seed1':7,'seed2':31,'seed3':43,'rho':41}

def run():
    assert S.isprime(p) and p%m==1
    x=S.Symbol('x');phi=S.Poly(S.cyclotomic_poly(m,x),x)
    logs={pow(g,i,p):i for i in range(p-1)};assert len(logs)==p-1
    out={}
    for n,w in words.items():
        assert all(sum(u*a%m for a in w)==m*len(w)//2 for u in range(1,m) if gcd(u,m)==1)
        r=(len(w)-2)//2;mod=p**(r+1)
        assert 2*mod<2**63
        a=np.zeros((p,m),dtype=np.int64);a[0,0]=1
        for e in w[:-1]:
            b=np.zeros_like(a)
            for t,j in logs.items():
                b=(b+np.roll(a,(t,e*j%m),(0,1)))%mod
            a=b
        # t_last=1, remaining nonzero coordinates sum to -1.
        # Remainder and division determine the normalized sum modulo p.
        R=S.Poly.from_dict({(i,):int(c) for i,c in enumerate(a[p-1])},x,domain=S.ZZ).rem(phi)
        assert all(int(v)%p**r==0 for v in R.all_coeffs())
        q=S.Poly.from_dict({i:int(c)//p**r for i,c in R.terms()},x,modulus=p)
        val=int(q.eval(root))%p
        exp=next(i for i in range(m) if pow(root,i,p)==val)
        assert exp==expected[n] and gcd(exp,m)==1
        assert q==S.Poly(x**exp,x,modulus=p).rem(S.Poly(phi,x,modulus=p))
        out[n]=dict(word=w,tate_twist=r,exponent=exp,order=m,normalized_polynomial_mod_p=[int(q.nth(i))%p for i in range(phi.degree())])
    return dict(schema='wst-fermat-114-frobenius-modular/v1',degree=m,prime=p,primitive_root=g,zeta_reduction=root,checks=out,
      scope='Independent exact finite modular computation; order over number field uses normalized Jacobi-sum finite-order theorem and Fermat character realization.')
if __name__=='__main__':print(json.dumps(run(),indent=2,sort_keys=True))
