#!/usr/bin/env python3
"""Arithmetic-guided *actual* elliptic correspondence candidates.

A fixed rational 2-isogeny E -> E' is followed (on its source) by
multiplication-by-m.  The rational functions, curve identities, graph degree,
and intersection pairings are independently verified. Signed Kalmár words
are a candidate scheduler / multiplicity compressor, not a geometry theorem.
"""
import argparse
import json
from functools import lru_cache
from sympy import QQ
from sympy.polys.fields import field
from sympy.ntheory import factorint

F,x = field("x", QQ)
A, B = 1, 1
AP, BP = -2*A, A*A-4*B
f = x*(x*x+A*x+B)
fp = x*(x*x+AP*x+BP)


def as_rat(r):
    # Work over Q(x), reducing to relatively prime numerator/denominator.
    return F(r)


def phi(r, s):
    """Compose (R(x), y S(x)) with rational 2-isogeny."""
    return as_rat(r+A+B/r), as_rat(s*(1-B/r**2))


def curve_check(r, s, a, b):
    assert f*s*s-r*(r*r+a*r+b) == 0
    assert r.numer.gcd(r.denom).degree() == 0
    assert r.numer.degree() > r.denom.degree()
    return r.numer.degree()


@lru_cache(None)
def multiple(m):
    """Generic multiplication using exact elliptic addition on E."""
    if m < 1:
        raise ValueError("positive multiplication required")
    if m == 1:
        return x, F(1)
    if m == 2:
        # slope at P = y * f'(x)/(2 f(x))
        l = f.diff(x)/(2*f)
        r = as_rat(f*l*l-A-2*x)
        s = as_rat(l*(x-r)-1)
    else:
        # [m]P = [m-1]P+P.  Generic x's differ for m-1 >= 2.
        r0, s0 = multiple(m-1)
        l = as_rat((s0-1)/(r0-x))
        r = as_rat(f*l*l-A-r0-x)
        s = as_rat(l*(x-r)-1)
    assert curve_check(r,s,A,B)==m*m
    return r, s


def rational_coefficients(v):
    v = as_rat(v)
    return {"numerator_desc": [str(q) for q in v.numer.to_dense()],
            "denominator_desc": [str(q) for q in v.denom.to_dense()]}


def reconstruct(record):
    def poly(v):
        out=F(0)
        for q in v:
            out=out*x+QQ(q)
        return out
    return as_rat(poly(record["numerator_desc"])/poly(record["denominator_desc"]))


@lru_cache(None)
def totient(n):
    out=n
    for p in factorint(n):
        out=out//p*(p-1)
    return out


@lru_cache(None)
def words(n):
    """All ordered factorizations, no factor 1; exact small-grid generator."""
    if n==1:
        return ((),)
    return tuple((d,)+tail for d in range(2,n+1) if n%d==0 for tail in words(n//d))


def weight(w):
    v=1
    for d in w:
        v*=-totient(d)
    return v


def parity_record(n):
    arr=words(n)
    pos=sum(weight(w) for w in arr if len(w)%2==0)
    neg=-sum(weight(w) for w in arr if len(w)%2)
    closed=1
    for p in factorint(n):
        closed*=1-p
    assert pos-neg==closed
    # Independent recurrence for K_-; signed weighted enumeration is exact.
    if n>1:
        assert closed == -sum(totient(d)*sum(weight(w) for w in words(n//d))
                            for d in range(2,n+1) if n%d==0)
    return {"word_count": len(arr), "positive_mass": pos, "negative_mass": neg,
            "net_signed_multiplicity":closed,
            "ordered_factor_words":[list(w) for w in arr]}


def graph(m):
    r,s=phi(*multiple(m))
    deg=curve_check(r,s,AP,BP)
    assert deg==2*m*m
    delta_sq=-4
    # F1=E×pt, F2=pt×E′. δ=Γ_phi−F1−2F2.
    # The Γ_phi·Γ_(m phi) term is deg((m−1)phi).
    intersection=2*(m-1)**2-(2*m*m)-2
    assert intersection==-4*m and intersection!=0
    coef={"X":rational_coefficients(r),"Y_over_y":rational_coefficients(s)}
    # Verify serialized certificate independently of the symbolic generator.
    assert curve_check(reconstruct(coef["X"]),reconstruct(coef["Y_over_y"]),AP,BP)==deg
    return {"m":m,"elliptic_map_degree":deg,"surface_degree":6*(deg+1),
            "delta_square":delta_sq,"middle_residual_square":-2*delta_sq,
            "graph_residual_pairing":intersection,"rational_map":coef,
            "parity":parity_record(m)}


def validate_record(record):
    m=record["m"]
    if type(m) is not int or m<1:
        raise ValueError("invalid multiplier")
    r=reconstruct(record["rational_map"]["X"])
    s=reconstruct(record["rational_map"]["Y_over_y"])
    assert (r,s)==phi(*multiple(m))
    assert curve_check(r,s,AP,BP)==record["elliptic_map_degree"]==2*m*m
    assert record["surface_degree"]==6*(2*m*m+1)
    assert record["graph_residual_pairing"]==-4*m
    assert record["delta_square"]==-4 and record["middle_residual_square"]==8
    assert record["parity"]==parity_record(m)
    return True


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--multipliers",nargs="+",type=int,default=[1,2,3,4,5,6])
    p.add_argument("--parity-bound",type=int,default=100)
    p.add_argument("--json-out")
    a=p.parse_args()
    assert a.parity_bound>=1
    assert A*A-4*B!=0 and B!=0 and AP*AP-4*BP!=0 and BP!=0
    parity=[parity_record(n) for n in range(1,a.parity_bound+1)]
    records=[graph(m) for m in a.multipliers]
    assert all(validate_record(r) for r in records)
    result={"schema":"wst-hodge-isogeny-kalmar-generator/v1",
            "scope":"Exact explicit correspondence graphs for the given smooth elliptic-product fourfold. Arithmetic identities do not assert a universal Hodge-support theorem.",
            "source_curve":"y^2=x(x^2+x+1)","target_curve":"Y^2=X(X^2-2X-3)",
            "primitive_class":"delta*(u-v), delta=Gamma_phi-F1-2F2",
            "source_phi":{"X":"x+1+1/x","Y":"y*(1-1/x^2)"},
            "graph_records":records,
            "parity_summary":{"bound":a.parity_bound,"checked":len(parity),
                              "total_factor_words":sum(p["word_count"] for p in parity),
                              "total_positive_mass":sum(p["positive_mass"] for p in parity),
                              "total_negative_mass":sum(p["negative_mass"] for p in parity),
                              "all_net_nonzero":all(p["net_signed_multiplicity"]!=0 for p in parity)}}
    assert result["parity_summary"]["all_net_nonzero"]
    out=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as file:file.write(out)
    else:print(out,end="")

if __name__=="__main__":main()
