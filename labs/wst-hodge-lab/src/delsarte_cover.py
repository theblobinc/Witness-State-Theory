"""Exact torus-cover certificates for homogeneous Delsarte equations.

Rows of A are the monomials. No smoothness or Hodge claim is made by this
integer checker. The source and target torus equations have coefficients 1.
"""
from fractions import Fraction
from math import lcm

def inverse(a):
    n = len(a)
    rows = [[Fraction(x) for x in row] + [Fraction(i == j) for j in range(n)]
            for i, row in enumerate(a)]
    for j in range(n):
        pivot = next((i for i in range(j, n) if rows[i][j]), None)
        if pivot is None:
            raise ValueError("singular exponent matrix")
        rows[j], rows[pivot] = rows[pivot], rows[j]
        q = rows[j][j]
        rows[j] = [x/q for x in rows[j]]
        for i in range(n):
            if i != j:
                q = rows[i][j]
                rows[i] = [x-q*y for x,y in zip(rows[i],rows[j])]
    return [row[n:] for row in rows]

def determinant(a):
    rows = [[Fraction(x) for x in row] for row in a]
    out = Fraction(1)
    for j in range(len(rows)):
        i = next((i for i in range(j,len(rows)) if rows[i][j]),None)
        if i is None: return 0
        if i != j:
            rows[i],rows[j] = rows[j],rows[i]
            out = -out
        q = rows[j][j]
        out *= q
        for i in range(j+1,len(rows)):
            c = rows[i][j]/q
            rows[i] = [x-c*y for x,y in zip(rows[i],rows[j])]
    assert out.denominator == 1
    return int(out)

def multiply(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]

def certificate(a):
    n = len(a)
    if n < 3 or any(len(row)!=n for row in a):
        raise ValueError("square exponent matrix of size >=3 required")
    if any(type(x) is not int or x<0 for row in a for x in row):
        raise ValueError("nonnegative integer exponents required")
    d = sum(a[0])
    if d<2 or any(sum(row)!=d for row in a):
        raise ValueError("common homogeneous degree >=2 required")
    inv = inverse(a)
    # Minimal m making m*A^-1 integral; not necessarily the smallest
    # source degree among all possible projective Fermat covers.
    m = lcm(*(x.denominator for row in inv for x in row))
    b = [[int(m*x) for x in row] for row in inv]
    assert multiply(a,b) == [[m*int(i==j) for j in range(n)] for i in range(n)]
    assert len({sum(row) for row in b}) == 1
    # Projective torus coordinates y_j/y_{n-1}.
    quotient = [[b[i][j]-b[-1][j] for j in range(n-1)] for i in range(n-1)]
    degree = abs(determinant(quotient))
    assert degree > 0
    # Clear Laurent exponents by a common monomial; identity holds on torus.
    shift = [-min(0,*(row[j] for row in b)) for j in range(n)]
    c = [[x+y for x,y in zip(row,shift)] for row in b]
    assert multiply(a,c) == [[m*int(i==j)+d*shift[j] for j in range(n)] for i in range(n)]
    return {"dimension":n-2,"target_degree":d,"fermat_degree":m,
            "torus_degree":degree,"A":a,"B":b,"projective_torus_matrix":quotient,
            "nonnegative_exponents":c,"common_shift":shift}

def chain(d,n=6):
    a = [[d*int(i==j) for j in range(n)] for i in range(n)]
    a[0][0],a[0][1] = d-1,1
    return a

def loop(d,n=6):
    return [[(d-1)*int(i==j)+int((i+1)%n==j) for j in range(n)] for i in range(n)]

if __name__=="__main__":
    import json
    print(json.dumps({f"chain-{d}":certificate(chain(d)) for d in range(3,7)},indent=2))
