"""Exact all-order Hurwitz bounds and formal Riccati synthesis.
Classical analytic enclosure proved in docs/ANALYTIC_WITNESS_ENGINE.md.
No special-function evaluator or floating point is used.
"""
from fractions import Fraction as Q
from math import factorial


def hurwitz_bounds(m, a, terms=512, bits=100):
    """Bounds for sum_{k>=0} (a+k)^(-m-1); m is positive integer."""
    if type(m) is not int or type(terms) is not int or type(bits) is not int:
        raise TypeError("m, terms, bits must be integers")
    a = Q(a)
    if m < 1 or a <= 0 or terms < 0 or bits < 1:
        raise ValueError("invalid summability or precision parameter")
    scale = 1 << bits
    p, q = a.numerator, a.denominator
    numerator = scale * q**(m+1)
    floors = sum(numerator // (p+q*k)**(m+1) for k in range(terms))
    y = a + terms
    upper = 1/(m*y**m) + 1/(2*y**(m+1)) + Q(m+1,12)/y**(m+2)
    width = Q((m+1)*(m+2)*(m+3),720)/y**(m+4)
    return Q(floors,scale)+max(Q(0),upper-width), Q(floors+terms,scale)+upper


def dyadic_certificate(m,a,cell_bits=44,max_terms=65536):
    """Return a strict dyadic cell and the exact interval, or fail closed."""
    if type(cell_bits) is not int or cell_bits < 0 or max_terms < 1:
        raise ValueError("invalid budget")
    terms=1
    while True:
        lo,hi=hurwitz_bounds(m,a,terms,cell_bits+max_terms.bit_length()+40)
        scale=1 << cell_bits
        n=(lo*scale).__floor__()
        if Q(n,scale)<lo<=hi<Q(n+1,scale):
            return n,terms,lo,hi
        if terms == max_terms:
            raise ArithmeticError("no strict cell certified within budget")
        terms=min(2*terms,max_terms)


def poly_mul(a,b,n):
    return [sum((a[i]*b[k-i] for i in range(k+1)
                if i<len(a) and k-i<len(b)), Q(0)) for k in range(n+1)]


def poly_compose(a,b,n):
    """Finite substitution, requiring zero constant of the inner germ."""
    if not b or b[0]!=0:
        raise ValueError("inner germ must have zero constant")
    out=[Q(0)]*(n+1)
    for c in reversed(a[:n+1]):
        out=poly_mul(out,b,n)
        out[0]+=c
    return out


def poly_div(a,b,n):
    if not b or b[0]==0:
        raise ValueError("denominator is not a unit")
    out=[]
    for k in range(n+1):
        out.append(( (a[k] if k<len(a) else Q(0))-
                     sum((b[i]*out[k-i] for i in range(1,min(k+1,len(b)))),Q(0)) )/b[0])
    return out


def germs(n):
    """Independent outer-series construction, no use of Riccati recurrence."""
    sin=[Q((-1)**((k-1)//2),factorial(k)) if k%2 else Q(0) for k in range(n+1)]
    cos=[Q((-1)**(k//2),factorial(k)) if k%2==0 else Q(0) for k in range(n+1)]
    exp=[Q(1,factorial(k)) for k in range(n+1)]
    sinh=[Q(1,factorial(k)) if k%2 else Q(0) for k in range(n+1)]
    cosh=[Q(1,factorial(k)) if not k%2 else Q(0) for k in range(n+1)]
    em=[(-1)**k*x for k,x in enumerate(exp)]
    em[0]+=1
    logistic=poly_div([Q(1)],em,n)
    return cos, {name:poly_compose(f,sin,n) for name,f in
                 (("tan_sin",poly_div(sin,cos,n)),
                  ("tanh_sin",poly_div(sinh,cosh,n)),
                  ("logistic_sin",logistic),("exp_sin",exp))}


def riccati_rows(f,g,n):
    if len(f)<n+2 or len(g)<n+1:
        raise ValueError("insufficient coefficients")
    gf=poly_mul(g,f,n)
    gf2=poly_mul(g,poly_mul(f,f,n),n)
    return [[Q(g[k]),gf[k],gf2[k],(k+1)*f[k+1]] for k in range(n+1)]


def solve_unique(rows):
    """Small exact elimination; reject inconsistent or underdetermined fits."""
    rows=[[Q(x) for x in row] for row in rows]
    r=0
    pivots=[]
    for c in range(3):
        i=next((i for i in range(r,len(rows)) if rows[i][c]),None)
        if i is None:
            continue
        rows[i],rows[r]=rows[r],rows[i]
        p=rows[r][c]
        rows[r]=[x/p for x in rows[r]]
        for j in range(len(rows)):
            if j!=r:
                q=rows[j][c]
                rows[j]=[x-q*y for x,y in zip(rows[j],rows[r])]
        pivots.append(c)
        r+=1
    if any(not any(row[:3]) and row[3] for row in rows):
        raise ArithmeticError("inconsistent fit")
    if len(pivots)!=3:
        raise ArithmeticError("nonunique fit")
    return tuple(rows[i][3] for i in range(3))


def recover_riccati(f,g,train=6):
    """Fit first train+1 rows and independently validate all remaining rows."""
    n=min(len(f)-2,len(g)-1)
    if not 2<=train<n:
        raise ValueError("must reserve a nonempty holdout")
    rows=riccati_rows(f,g,n)
    abc=solve_unique(rows[:train+1])
    residuals=[sum((a*x for a,x in zip(abc,row[:3])),Q(0))-row[3]
               for row in rows[train+1:]]
    if any(residuals):
        raise ArithmeticError("holdout failed")
    return abc,len(residuals)


def riccati_recurrence(g,abc,f0,n):
    """Construct the unique formal solution coefficient by coefficient."""
    A,B,C=map(Q,abc)
    f=[Q(f0)]
    for k in range(n):
        square=poly_mul(f,f,k)
        rhs=sum((g[j]*((A if k==j else 0)+B*f[k-j]+C*square[k-j])
                 for j in range(k+1)),Q(0))
        f.append(rhs/(k+1))
    return f


def carleman(f,n):
    if not f or f[0]!=0:
        raise ValueError("finite truncation requires a pointed germ")
    rows=[[Q(1)]+[Q(0)]*n]
    for _ in range(n):
        rows.append(poly_mul(rows[-1],f,n))
    return rows


def matrix_mul(a,b):
    return [[sum((x*y for x,y in zip(row,col)),Q(0)) for col in zip(*b)]
            for row in a]


if __name__=="__main__":
    for m in range(1,5):
        certs=[dyadic_certificate(m,Q(k,6)) for k in range(1,6)]
        print("order",m,"cells",[c[0] for c in certs],"terms",[c[1] for c in certs])
    g,fs=germs(33)
    for name,f in fs.items():
        abc,holdout=recover_riccati(f,g)
        assert riccati_recurrence(g,abc,f[0],33)==f
        print(name,abc,"holdout",holdout)
