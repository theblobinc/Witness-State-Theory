"""Exact algebraic-closure exclusion for monomial graph families.

For y=c+lambda*x^d and y=c+lambda/x^d (c selected rational integers),
derive square equations as univariate polynomials in lambda. Exclude
lambda=0, which is the constant graph already ruled out geometrically.
"""
import argparse,json
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
x,L=s.symbols('x lambda')

def analyze(T,d,c,recip):
    # Use x->1/x in the reciprocal case; the reversed x table still
    # defines the same double cover after multiplying F by x^4.
    if recip:T=T[::-1]
    # Instead of expanding F directly, use exact y-translation table.
    from math import comb
    U=[[sum(T[i][k]*comb(k,j)*c**(k-j) for k in range(j,5)) for j in range(5)] for i in range(5)]
    a=[s.Poly(0,L,domain=s.QQ) for _ in range(5+4*d)]
    for i in range(5):
        for j in range(5):
            a[i+d*j]+=s.Poly(U[i][j]*L**j,L,domain=s.QQ)
    # Constant coefficient at x=0 is rational and independent of lambda.
    # If it vanishes these charts need another expansion point.
    if a[0].is_zero:return {'status':'inconclusive_zero_constant'}
    den=a[0].nth(0);assert den
    # Division by rational scalar using Poly.mul_ground to preserve domain.
    f=[v.mul_ground(1/den) for v in a]
    h=[s.Poly(1,L,domain=s.QQ)];n=2+2*d
    for j in range(1,n+1):
        h.append((f[j]-sum((h[k]*h[j-k] for k in range(1,j)),s.Poly(0,L,domain=s.QQ))).mul_ground(s.Rational(1,2)))
    g=s.Poly(0,L,domain=s.QQ);num=0
    for j in range(n+1,2*n+1):
        r=f[j]-sum((h[k]*h[j-k] for k in range(max(0,j-n),min(n,j)+1)),s.Poly(0,L,domain=s.QQ))
        if not r.is_zero:num+=1;g=s.gcd(g,r)
    # Nonzero lambda roots of g are the only possible geometric splitting graphs.
    if g.is_zero:return {'status':'identically_square_family','tail_equations':num}
    while g.degree()>0 and g.TC()==0:g=g.exquo(s.Poly(L,L,domain=s.QQ))
    return {'status':'excluded_over_Qbar' if g.degree()==0 else 'candidate_nonzero_parameter_polynomial',
            'tail_equations':num,'nonzero_parameter_gcd_coefficients_high_to_low':[str(v) for v in g.monic().all_coeffs()]}

def run():
    rows=[]
    for P,Q in [(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11)]:
        T=table(P,Q);checks=[]
        for flip in (0,1):
            A=[list(v) for v in zip(*T)] if flip else T
            for d in range(1,5):
                for c in (-2,-1,0,1,2):
                    for recip in (False,True):
                        r=analyze(A,d,c,recip);r.update({'direction':'y_to_x' if flip else 'x_to_y','degree':d,'translation':c,'reciprocal':recip});checks.append(r)
        print(P,Q,len(checks),sum(c['status']=='excluded_over_Qbar' for c in checks),flush=True)
        rows.append({'primes':[P,Q],'checks':checks})
    return {'schema':'wst-kalmar-geometric-monomial-graphs/v1','rows':rows,'scope':'Algebraic-closure exclusion for stated one-parameter monomial graph families only, not arbitrary geometric rational graphs or other divisor classes.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();a.json_out.write_text(json.dumps(run(),sort_keys=True,separators=(',',':'))+'\n')
