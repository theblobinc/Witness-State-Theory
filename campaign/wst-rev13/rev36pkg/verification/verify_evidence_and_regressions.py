"""Finite rational proof interface and targeted mathematical regression tests.

The evidence checker only accepts closed rational equalities in its grammar.
Neither a passing check nor the scope metadata proves a continuum theorem.
"""
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import product
import sympy as s

@dataclass(frozen=True)
class Claim:
    carrier: str
    kind: str
    scope: str
    left: tuple
    right: tuple

@dataclass(frozen=True)
class Evidence:
    claim: Claim
    method: str
    left_values: tuple
    right_values: tuple

OPS = {'+': lambda a,b:a+b, '-':lambda a,b:a-b,
       '*':lambda a,b:a*b, '/':lambda a,b:a/b}
METHOD='rational-postorder-v1'

def leaf(x): return ('q', F(x))

def evaluate(expr, values=None):
    """If values supplied, check every literal and operation, not just root."""
    trace=[]
    def go(t):
        if not isinstance(t,tuple) or not t: raise ValueError('syntax')
        if t[0]=='q' and len(t)==2 and type(t[1]) is F:
            a=t[1]
        elif len(t)==3 and t[0] in OPS:
            a=OPS[t[0]](go(t[1]),go(t[2]))
        else: raise ValueError('syntax')
        if values is not None:
            if len(trace)>=len(values) or type(values[len(trace)]) is not F or values[len(trace)]!=a:
                raise ValueError('invalid node')
        trace.append(a)
        return a
    r=go(expr)
    if values is not None and len(values)!=len(trace): raise ValueError('extra nodes')
    return r,tuple(trace)

def issue(c):
    return Evidence(c,METHOD,evaluate(c.left)[1],evaluate(c.right)[1])

def check(c,e):
    if e is None: return 'unknown'
    if not isinstance(c,Claim) or not isinstance(e,Evidence) or e.claim!=c: return 'rejected'
    if e.method!=METHOD: return 'unknown'
    if c.carrier!='Q' or c.kind!='closed-equality' or not c.scope: return 'unknown'
    try:
        a=evaluate(c.left,e.left_values)[0]; b=evaluate(c.right,e.right_values)[0]
        return 'accepted' if a==b else 'rejected'
    except (ValueError,ZeroDivisionError,TypeError,RecursionError): return 'rejected'

def accepted_set(c,es): return frozenset(e for e in es if check(c,e)=='accepted')

count=0
vals=[F(i,j) for i in range(-3,4) for j in (1,2,3)]
for a,b in product(vals,repeat=2):
    for op in OPS:
        if op=='/' and b==0: continue
        c=Claim('Q','closed-equality','instance', (op,leaf(a),leaf(b)),leaf(OPS[op](a,b)))
        e=issue(c); assert check(c,e)=='accepted'
        bad=Evidence(c,METHOD,e.left_values[:-1]+(e.left_values[-1]+1,),e.right_values)
        assert check(c,bad)=='rejected'
        count+=1
print(f'PASS {count} rational certificate instances and {count} altered-root rejections')
c=Claim('Q','closed-equality','instance',('+',leaf(2),leaf(3)),leaf(5)); e=issue(c)
assert check(c,None)=='unknown'
assert check(c,Evidence(c,'unregistered',e.left_values,e.right_values))=='unknown'
assert check(c,Evidence(c,METHOD,(F(3),F(2),F(5)),e.right_values))=='rejected' # correct root, invalid leaves
assert check(c,Evidence(c,METHOD,e.left_values+(F(5),),e.right_values))=='rejected'
assert check(c,Evidence(c,METHOD,e.left_values[:-1],e.right_values))=='rejected'
assert check(Claim('Q','closed-equality','other scope',c.left,c.right),e)=='rejected'
assert check(Claim('R','closed-equality','instance',c.left,c.right),e)=='rejected'
assert check(Claim('Q','universal','instance',c.left,c.right),e)=='rejected'
zero=Claim('Q','closed-equality','instance',('/',leaf(1),leaf(0)),leaf(0))
assert check(zero,Evidence(zero,METHOD,(F(1),F(0),F(0)),(F(0),)))=='rejected'
assert accepted_set(c,[e])==accepted_set(c,[e]*100)
print('PASS undefined operation, wrong leaves, extra or missing nodes, scope and kind mismatch, duplicate evidence, unknown status')
# Quotient witness exact rational matrix identities.
Q0=s.Matrix([[1],[1],[0]]); Q1=s.Matrix([[1,-1,0]])
x=s.Matrix([2,2,3]); y=s.Matrix([0,0,3]); a=s.Matrix([2]); bad=s.Matrix([1])
assert Q1*Q0==s.zeros(1,1) and Q1*x==Q1*y==s.zeros(1,1)
assert x-y==Q0*a and x-y!=Q0*bad
# dual functional annihilates boundaries and separates x from z
z=s.Matrix([0,0,4]); ell=s.Matrix([[0,0,1]])
assert Q1*z==s.zeros(1,1) and ell*Q0==s.zeros(1,1) and ell*(x-z)!=s.zeros(1,1)
print('PASS finite quotient primitive and separating functional')
# Exact modular matrix phase, Jacobian and metric signs.
S=s.Matrix([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])/2
T0=s.diag(1,-1,-1,-1)
assert S.T==S and S**2==s.eye(4) and (S*T0)**3==-s.eye(4) and S*T0!=S
J=s.Matrix([[s.Rational(1,2),s.Rational(1,2)],[s.Rational(1,2),-s.Rational(1,2)]])
assert J.det()==-s.Rational(1,2)
pt,m2,p2=s.symbols('pt m2 p2',real=True)
assert s.diff((-pt**2+p2+m2)/2,pt)==-pt
alpha=s.symbols('alpha',positive=True); Y=s.pi*s.sqrt(2*alpha)
assert s.simplify(Y**2/(4*s.pi**2*alpha**2)-1/(2*alpha))==0
for n,w in product(range(-1,2),repeat=2):
    if n*n+w*w==1:
        assert n*w==0 and (4-n*n-w*w)%2==1
print('PASS phase-aware modular relation, Jacobian, energy sign, critical separation, self-dual exclusions')
# Regulated lapse quotient: exact determinant and inverse for 1..24 steps.
for n in range(1,25):
    T=s.Symbol('T'); eps=[0]+list(s.symbols('e1:'+str(n)))+[0]
    ls=s.Matrix([T/n+eps[i]-eps[i-1] for i in range(1,n+1)])
    mat=ls.jacobian([T]+eps[1:-1])
    assert abs(mat.det())==1 and s.simplify(sum(ls)-T)==0
    for j in range(1,n): assert s.simplify(sum(ls[:j])-j*T/n-eps[j])==0
print('PASS 24 exact regulated lapse coordinate Jacobians and inverses')
# Independent lattice root counting (integer pair roots and shifted E8 roots).
for n in (8,16):
    integer_roots=4*n*(n-1)//2
    shifted=sum(1 for v in product((-1,1),repeat=n) if v.count(-1)%2==0 and n==8)
    assert integer_roots+shifted==(240 if n==8 else 480)
print('PASS D8+ and D16+ norm-two root counts')
rho,chi,mu,k=s.symbols('rho chi mu k',real=True,positive=True)
# Use canonical radion coordinate rather than dimensionless radius.
v=s.Symbol('v',real=True); V=mu**2/(8*k**2)*s.sinh(2*k*v)**2
H=s.hessian(V,(v,chi)).subs(v,0)
assert H==s.diag(mu**2,0)
assert s.diff(V,v,4).subs(v,0)==16*mu**2*k**2
print('PASS radion/dilaton Hessian, quartic coefficient')
