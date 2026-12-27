"""Independent exact-rational reproduction for the QCR response white paper.

Python 3, standard library only. All certificate comparisons use fractions;
decimal formatting is for human-readable reporting only. This is not Lean
kernel verification. The mathematical justification of the Bernoulli envelope
and reconstruction identities is in the accompanying paper.
"""
from fractions import Fraction as F
from decimal import Decimal, localcontext
import json

BITS = 44
Q = 1 << BITS
B = (F(1,6), F(-1,30), F(1,42), F(-1,30), F(5,66), F(-691,2730))
EXPECTED = (656514225221589, 177603622859984, 86813958404375,
            53900266218349, 37997442013414)


def add(x,y):
    return x[0]+y[0], x[1]+y[1]


def scale(c,x):
    a,b = c*x[0], c*x[1]
    return min(a,b),max(a,b)


def floor(x):
    return x.numerator // x.denominator


def cell(x):
    """Return n only if both rational endpoints occupy the same 2^-44 cell."""
    n = floor(Q*x[0])
    assert F(n,Q) <= x[0] <= x[1] < F(n+1,Q)
    return n


def old(a,K=8192):
    """Reimplementation from the note, not its unavailable original script."""
    S = 1 << 220
    lo = sum(floor(S/(a+j)**2) for j in range(K))
    x = a+K
    upper_tail = 1/x+1/(2*x*x)+1/(6*x**3)
    return (F(lo,S)+upper_tail-1/(30*x**5),
            F(lo+K,S)+upper_tail)


def new(a,K=16):
    x = a+K
    partial = sum((1/(a+j)**2 for j in range(K)), F(0))
    base = partial+1/x+1/(2*x*x)
    upper = base+sum((b/x**(2*j+3) for j,b in enumerate(B[:5])), F(0))
    lower = upper+B[5]/x**13
    return lower,upper


def atan_interval(z,N=32):
    """Alternating Taylor bounds, 0 < z < 1."""
    s = sum(((-1)**j*z**(2*j+1)/F(2*j+1) for j in range(N)), F(0))
    t = s+(-1)**N*z**(2*N+1)/F(2*N+1)
    return min(s,t),max(s,t)


def pi_squared():
    """Machin identity: pi=16 atan(1/5)-4 atan(1/239)."""
    l,u = add(scale(16,atan_interval(F(1,5))),
              scale(-4,atan_interval(F(1,239))))
    assert 0 < l < u
    return l*l,u*u


def reconstructed(a,p):
    """a encloses H_2(1/3), p encloses pi^2."""
    return (add(scale(5,a),scale(F(-4,3),p)), a, scale(F(1,2),p),
            add(scale(F(4,3),p),scale(-1,a)),
            add(scale(F(16,3),p),scale(-5,a)))


def dec(x):
    with localcontext() as ctx:
        ctx.prec=8
        return str(Decimal(x.numerator)/Decimal(x.denominator))


def main():
    old_cells = [old(F(k,6)) for k in range(1,6)]
    new_cells = [new(F(k,6)) for k in range(1,6)]
    p = pi_squared()
    rec_cells = reconstructed(new_cells[1],p)
    for family in (old_cells,new_cells,rec_cells):
        assert tuple(map(cell,family)) == EXPECTED
    # Sign margins from the published outer-rounded dyadic cells.
    l = [F(n,Q) for n in EXPECTED]
    u = [F(n+1,Q) for n in EXPECTED]
    d15 = l[0]-u[4]
    d24 = l[1]-u[3]
    assert d15 == F(309258391604087,8796093022208) > 0
    assert d24 == F(61851678320817,8796093022208) > 0
    # Independent pi^2 bracket, then residual over dyadic cells.
    npi = cell(p)
    residual = (sum(l)-F(35,6)*F(npi+1,Q),
                sum(u)-F(35,6)*F(npi,Q))
    assert max(map(abs,residual)) < F(1,2**36)
    # The cells are reported using exact integer arithmetic.
    print(json.dumps({
        "dyadic_bits":BITS,
        "anchor_numerators":list(EXPECTED),
        "baseline_terms_per_anchor":8192,
        "short_terms_per_anchor":16,
        "reconstructed_direct_ladder_terms_total":16,
        "separate_pi_atan_terms_total":64,
        "baseline_max_rational_width":dec(max(u-l for l,u in old_cells)),
        "short_max_rational_width":dec(max(u-l for l,u in new_cells)),
        "reconstructed_max_rational_width":dec(max(u-l for l,u in rec_cells)),
        "pi_squared_cell_numerator":npi,
        "delta15_lower":str(d15),
        "delta24_lower":str(d24),
        "outer_cell_orbit_residual_lower":str(residual[0]),
        "outer_cell_orbit_residual_upper":str(residual[1]),
        "all_three_anchor_families_match":True,
        "finite_arithmetic_only":True
    },indent=2))


if __name__ == "__main__":
    main()
