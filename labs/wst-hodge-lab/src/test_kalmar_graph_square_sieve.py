"""Independent exact brute-force control against C++ enumeration."""
import argparse,itertools,random,subprocess
from pathlib import Path
import sympy as s
x,y=s.symbols('x y')
def brute(T,p,d):
    out=set()
    for c in itertools.product(range(p),repeat=2*d+2):
        if next((v for v in c if v),0)!=1:continue
        A=sum(v*x**i for i,v in enumerate(c[:d+1]));B=sum(v*x**i for i,v in enumerate(c[d+1:]))
        F=s.Poly(sum(T[i][j]*x**i*A**j*B**(4-j) for i in range(5) for j in range(5)),x,modulus=p)
        if F.is_zero or all(e%2==0 for _,e in s.factor_list(F)[1]):out.add(c)
    return out
def run(exe):
    rng=random.Random(181)
    cases=[(p,1,[[rng.randrange(p) for _ in range(5)] for _ in range(5)]) for p in (3,5)]
    for expr in [2*(x+y+1)**2,y*(y-1)*(x+1),s.Integer(0),2*(x+y+1)**2+3*10**12*x**4*y**4]:
        f=s.Poly(expr,x,y)
        cases.append((3,1,[[int(f.coeff_monomial(x**i*y**j)) for j in range(5)] for i in range(5)]))
    for p,d,T in cases:
        inp=f'{p} {d}\n'+'\n'.join(' '.join(str(v%p) for v in r) for r in T)+'\n'
        rows=subprocess.check_output([str(exe)],input=inp,text=True).splitlines()
        got={tuple(map(int,l.split())) for l in rows[1:]}
        want=brute(T,p,d);assert got==want
        print('independent exact brute-force control passed',p,d,len(want),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exe',type=Path,required=True);a=p.parse_args();run(a.exe)
