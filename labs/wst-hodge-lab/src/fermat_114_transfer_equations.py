"""Explicit incidence correspondences; geometric nonzero proof separate."""
import json
from itertools import combinations
import sympy as S
M=114
def incidence(a,b):
    x=[f'x{i}'for i in range(a+2)]
    y=[f'y{i}'for i in range(b+2)]
    z=[f'z{i}'for i in range(a+b+4)]
    def minors(v,w):
        return [f'{v[i]}*{w[j]}-{v[j]}*{w[i]}' for i,j in combinations(range(len(v)),2)]
    def fermat(v):return '+'.join(f'{s}^{M}' for s in v)
    return dict(a=a,b=b,target_dimension=a+b+2,ambient_dimension=2*(a+b)+2,
        incidence_dimension=a+b+1,codimension=a+b+1,X=fermat(x),Y=fermat(y),Z=fermat(z),
        minors=minors(x,z[:a+2])+minors(y,z[a+2:]),field='Q',
        action='J=f_*j_*p^*, cohomological degree +2')
def deletion(a):
    data=incidence(a,0);n=a+2
    data['minors']=data['minors'][:-1]+[f'z{n}-eta*z{n+1}'];data.pop('Y')
    data['field']='Q(eta), eta=primitive 228th root, eta^114=-1'
    data['action']='-(1/114)*(restricted J)^transpose; inverse exceptional trace before point restriction'
    return data
def run():
    A,B=S.symbols('A B')
    assert S.Poly(A**M-B**M,A,B)==S.Poly((A-B)*sum(A**(M-1-j)*B**j for j in range(M)),A,B)
    U,V,eta=S.symbols('U V eta');left=S.symbols('x0:3');right=S.symbols('y0:3')
    for i,j in combinations(range(3),2):
        assert S.expand(left[i]*V*left[j]-left[j]*V*left[i])==0
        assert S.expand(right[i]*eta*U*right[j]-right[j]*eta*U*right[i])==0
    joins=[(1,1),(4,1),(7,1),(10,2),(14,2),(18,2)]
    deletes=list(range(4,22,2))
    assert 4==1+1+2 and 7==4+1+2 and 10==7+1+2
    assert 14==10+2+2 and 18==14+2+2 and 22==18+2+2
    assert 14-2*3==8 and 18-2*7==4 and 22-2*9==4
    return dict(schema='wst-fermat-114-transfer-equations/v1',degree=M,
         blowup_affine_equation='xl*V-yl*U',sk_target='[V*x; eta*U*y]',
         sk_target_fermat_reduction='(U*yl)^114-(V*xl)^114',
         exceptional_incidence=[incidence(a,b)for a,b in joins],
         cancellation_incidence=[deletion(a)for a in deletes],
         dimensions={'four_curve_join':[1,4,7,10],'with_surface':[10,14,18,22],'carrier_cancel':[14,12,10,8]},
         scope='Explicit correspondence supports and local polynomial identities; trace/nonzero action invokes classical geometry. Input beta cycle and supplemental non-linear surface divisor equations not supplied.')
if __name__=='__main__':print(json.dumps(run(),sort_keys=True,indent=2))
