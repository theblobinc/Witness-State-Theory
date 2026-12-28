"""Finite determinant certificate for Gauss-Manin connection of Kalmár pencil.

Use z=t/M, Q=1-zP, D_x=x d/dx. For pole level r, numerators
supported on [-2r,2r]^2 represent N/Q^(r+1/2). Exact torus
divergences have numerators 2Q D_x A-(2r-1) A D_x Q at support
A in [-2(r-1),2(r-1)]^2 (and y analogue). Matrices below have
integer affine-polynomial entries. A nonzero determinant modulo a
prime at one specialization proves invertibility over Q(z).
No floating point ranks or fitted recurrence are used.
"""
import argparse,json
from pathlib import Path
from kalmar_conductor_surface_family import table

def grid(r):
    return [(x,y) for x in range(-2*r,2*r+1) for y in range(-2*r,2*r+1)]
def polys(tab):
    P={(i-2,j-2):tab[i][j] for i in range(5) for j in range(5)}
    return P
def divergence(r,P,axis,a):
    # (constant coefficient, coefficient of z)
    d={a:[2*a[axis],0]}
    for b,c in P.items():
        k=(a[0]+b[0],a[1]+b[1])
        d.setdefault(k,[0,0])[1]+=((2*r-1)*b[axis]-2*a[axis])*c
    return d
def multiply_Q(P,a):
    d={a:[1,0]}
    for b,c in P.items():
        k=(a[0]+b[0],a[1]+b[1]);d.setdefault(k,[0,0])[1]-=c
    return d
def columns(r,P):
    return [(axis,a,divergence(r,P,axis,a)) for axis in (0,1) for a in grid(r-1)]
def evaluated(col,rows,z,p):
    return [(col.get(a,(0,0))[0]+z*col.get(a,(0,0))[1])%p for a in rows]
class Rank:
    def __init__(self,p):self.p=p;self.basis={};self.det=1
    def append(self,v):
        p=self.p;v=[x%p for x in v]
        for k,b in sorted(self.basis.items()):
            c=v[k]
            if c:v=[(x-c*y)%p for x,y in zip(v,b)]
        k=next((i for i,x in enumerate(v) if x),None)
        if k is None:return False
        x=v[k];self.det=self.det*x%p
        self.basis[k]=[(y*pow(x,-1,p))%p for y in v]
        return True
def build(p0,q0,r=2,z=17,prime=65521):
    P=polys(table(p0,q0));rows=grid(r);R=Rank(prime);chosen=[]
    for axis,a,col in columns(r,P):
        if R.append(evaluated(col,rows,z,prime)):chosen.append([axis,list(a)])
    d=len(chosen);B=[]
    for i,a in enumerate(rows):
        v=[0]*len(rows);v[i]=1
        if R.append(v):B.append(a)
    assert len(B)+d==len(rows)
    rows3=grid(r+1);S=Rank(prime);chosen3=[]
    # First choose Q*B, then independent divergence columns.
    for a in B:
        if not S.append(evaluated(multiply_Q(P,a),rows3,z,prime)):
            raise ArithmeticError('pole raise not injective on chosen basis')
    for axis,a,col in columns(r+1,P):
        if S.append(evaluated(col,rows3,z,prime)):chosen3.append([axis,list(a)])
    if len(S.basis)!=len(rows3):raise ArithmeticError(f'next pole incomplete: {len(S.basis)}/{len(rows3)}')
    # Record pivot products (nonzero, equals det up to permutation).
    return {'primes':[p0,q0],'pole_level':r,'specialization':z,'modulus':prime,
            'basis_monomials':B,'lower_divergences':chosen,
            'upper_divergences':chosen3,'lower_size':len(rows),'upper_size':len(rows3),
            'lower_pivot_product_mod_p':R.det,'upper_pivot_product_mod_p':S.det,
            'dimension':len(B)}
def verify(c):
    p,q=c['primes'];P=polys(table(p,q));r=c['pole_level'];z=c['specialization'];prime=c['modulus'];B=[tuple(a) for a in c['basis_monomials']]
    for level,labels,expected in [(r,c['lower_divergences'],c['lower_pivot_product_mod_p']),(r+1,c['upper_divergences'],c['upper_pivot_product_mod_p'])]:
        rows=grid(level);R=Rank(prime)
        if level==r:
            for axis,a in labels:assert R.append(evaluated(divergence(level,P,axis,tuple(a)),rows,z,prime))
            for a in B:assert R.append(evaluated({a:[1,0]},rows,z,prime))
        else:
            for a in B:assert R.append(evaluated(multiply_Q(P,a),rows,z,prime))
            for axis,a in labels:assert R.append(evaluated(divergence(level,P,axis,tuple(a)),rows,z,prime))
        assert len(R.basis)==len(rows) and R.det==expected!=0
def main():
    p=argparse.ArgumentParser();p.add_argument('--pairs',default='2,3');p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    out=[]
    for pair in a.pairs.split(';'):
        pp,qq=map(int,pair.split(','));c=build(pp,qq);verify(c);out.append(c);print(pp,qq,'basis',c['dimension'],'matrices',c['lower_size'],c['upper_size'],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-gauss-manin-determinant/v1','certificates':out,'scope':'Exact finite rational connection by invertible polynomial matrix minors; scalar minimal operator not yet eliminated'},sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
