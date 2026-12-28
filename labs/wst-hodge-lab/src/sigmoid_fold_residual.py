"""Exact beta=1 two-fold certificate for the collaborator sigmoid model.

The scalar residual is H(t)=t^2 exp(-t-1)+2t^2-8t+4, t=x-1.
The analytic proof of global completeness and transcendence is in the
companion note. All numerical decisions here are rational; no PSLQ,
floating inverse Jacobian, or arbitrary precision library is required.
"""
from fractions import Fraction as Q
import argparse,json
from pathlib import Path

class I:
    def __init__(self,a,b=None):
        self.a=Q(a);self.b=Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,o):
        return I(self.a+o.a,self.b+o.b)
    def __neg__(self):
        return I(-self.b,-self.a)
    def __sub__(self,o):
        return self+-o
    def __mul__(self,o):
        s=[x*y for x in (self.a,self.b) for y in (o.a,o.b)]
        return I(min(s),max(s))
    def __truediv__(self,o):
        assert o.a*o.b>0
        return self*I(1/o.b,1/o.a)
    def sign(self):
        return 1 if self.a>0 else -1 if self.b<0 else 0

def exp_point(x,N=105):
    assert abs(x)<N+2
    s=term=Q(1)
    for j in range(1,N+1):
        term*=x/j
        s+=term
    err=abs(term*x/(N+1))/(1-abs(x)/(N+2))
    return I(s-err,s+err)

def exp_neg(t):
    return I(exp_point(-t.b-1).a,exp_point(-t.a-1).b)

def H_point(t):
    return I(t*t)*exp_point(-t-1)+I(2*t*t-8*t+4)

def isolate(a,b,steps=100):
    a,b=Q(a),Q(b)
    sa,sb=H_point(a).sign(),H_point(b).sign()
    assert sa*sb==-1
    for _ in range(steps):
        m=(a+b)/2
        sm=H_point(m).sign()
        assert sm, 'Taylor bound inconclusive, increase N'
        if sm==sa:a=m
        else:b=m
    assert H_point(a).sign()==sa and H_point(b).sign()==sb
    return I(a,b),[sa,sb]

def decimal_scaled(n,d):
    sign='-' if n<0 else ''
    n=abs(n);q,r=divmod(n,10**d)
    return f'{sign}{q}.{r:0{d}d}'

def bounds(iv,d=30):
    scale=10**d
    lo=iv.a*scale;hi=iv.b*scale
    return [decimal_scaled(lo.numerator//lo.denominator,d),
            decimal_scaled(-(-hi.numerator//hi.denominator),d)]

def operator_check():
    # Pair of degree <=2 polynomials: H=A+exp(-t-1)*B.
    def d(p):return tuple((i+1)*p[i+1] if i+1<len(p) else 0 for i in range(len(p)))
    def plus(p,q):return tuple(a+b for a,b in zip(p,q))
    A,B=(4,-8,2),(0,0,1)
    for _ in range(3):A,B=plus(d(A),A),d(B) # (D+1)
    for _ in range(3):A,B=d(A),plus(d(B),tuple(-x for x in B)) # D
    assert A==B==(0,0,0)
    return [0,0,0,1,3,3,1]

def run():
    rows=[]
    for label,a,b in [('lower',Q('0.5986532072'),Q('0.5986532073')),
                      ('upper',Q('3.3887797297'),Q('3.3887797298'))]:
        t,signs=isolate(a,b)
        x=t+I(1)
        w=exp_neg(t)
        # Exact fold relation w=N/t^2; independently bounded by exponent.
        N=I(-2)*t*t+I(8)*t-I(4)
        w_rat=N/(t*t)
        assert max(w.a,w_rat.a)<=min(w.b,w_rat.b)
        gamma=t*t*(t-I(2))*(t-I(2))/(N*N)
        assert t.a>0 and t.b<4 and gamma.a>0 and w.a>0
        # At a fold, G2_x = H'(t)/4, since gamma'(x)=0.
        Hprime=w*(I(2)*t-t*t)+I(4)*t-I(8)
        G2x=Hprime/I(4);G1g=t*t*w*w/I(4)
        assert G2x.sign()==(-1 if label=='lower' else 1)
        assert G1g.sign()==1
        rows.append(dict(fold=label,x=bounds(x),w=bounds(w),
                         gamma=bounds(gamma),G2_x=bounds(G2x),
                         G1_gamma=bounds(G1g),endpoint_signs=signs,
                         exact_t_interval=[str(t.a),str(t.b)]))
    return dict(schema='wst-sigmoid-fold-residual/v1',beta=1,
                residual='t^2*exp(-t-1)+2*t^2-8*t+4',
                global_proof='strict convexity on t>0; signs at 0,2,4',
                constant_coefficient_annihilator_low_to_high=operator_check(),
                bisection_steps=100,taylor_order=105,decimal_places=30,
                rows=rows,scope='Numerical enclosures are exact rational; global completeness and transcendence use the written analytic proof. No algebraic-cycle realization follows.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out',type=Path);a=p.parse_args()
    data=json.dumps(run(),indent=2,sort_keys=True)+'\n'
    if a.json_out:a.json_out.write_text(data)
    else:print(data,end='')
