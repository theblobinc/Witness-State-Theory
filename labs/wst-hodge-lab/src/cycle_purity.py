"""Exact triangular complete-intersection and independent Chern-number checks."""
import hashlib
import json
from fractions import Fraction
from itertools import combinations, product
from math import comb, prod
from pathlib import Path

import cycle_certificates as cc

# Variables a,b,c,d,e,f = 0,1,2,3,4,5. Each step is
# (original equation index, variable, exponent, unit multiplier).
SPECS = {
    "linear": ((1,3,5), ((0,0,1,cc.ONE),(1,2,1,cc.ONE),(2,4,1,cc.ONE))),
    "aoki-shioda": ((1,2,5), ((0,0,2,cc.ONE),(1,3,3,cc.scale(cc.I,-1)),(2,4,1,cc.ONE))),
    "type3": ((1,2,5), ((2,4,3,cc.scale(cc.I,-1)),(0,0,2,cc.ONE),(1,3,2,cc.ONE))),
}


def triangular_certificate(kind, factors=None):
    """Check that the actual ideal generators are successively monic."""
    free, steps = SPECS[kind]
    pairs = cc.factors(kind) if factors is None else factors
    if len(pairs) != 3:
        raise ValueError("expected three factor pairs")
    if cc.plus(*(cc.pm(p,q) for p,q in pairs)) != cc.plus(*(cc.pp(cc.x(j),6) for j in range(6))):
        raise ValueError("Fermat identity failed")
    available = set(free)
    used = set()
    degrees = []
    report = []
    for idx, var, degree, unit in steps:
        if idx in used or var in available:
            raise ValueError("non-triangular assignment")
        # In these cases the multiplier is 1 or -i, whose inverse is i.
        if unit not in (cc.ONE, cc.scale(cc.I,-1)) or cc.fm(unit, cc.ONE if unit == cc.ONE else cc.I) != cc.ONE:
            raise ValueError("normalization is not a verified unit")
        p = cc.ps(pairs[idx][0],unit)
        lead = tuple(degree if j == var else 0 for j in range(6))
        if p.get(lead) != cc.ONE:
            raise ValueError("not monic")
        for exponents in p:
            if sum(exponents) != degree:
                raise ValueError("not homogeneous")
            if exponents != lead and any(e and j not in available for j,e in enumerate(exponents)):
                raise ValueError("not triangular over preceding variables")
        degrees.append(degree)
        available.add(var)
        used.add(idx)
        report.append({"generator_index":idx,"variable":var,"degree":degree,"unit":list(unit)})
    if available != set(range(6)) or used != set(range(3)):
        raise ValueError("incomplete triangular presentation")
    # Finite free graded module over three polynomial variables.
    shifts = [sum(exponents) for exponents in product(*(range(d) for d in degrees))]
    numerator = [shifts.count(i) for i in range(max(shifts)+1)]
    rank = prod(degrees)
    hilbert = [sum(comb(n-s+2,2) for s in shifts if n>=s) for n in range(10)]
    # N_Z/X has c(N) = product(1+d_i H)/(1+6H).
    c2 = sum(a*b for a,b in combinations(degrees,2))-6*sum(degrees)+36
    self_intersection = rank*c2
    primitive = Fraction(self_intersection)-Fraction(rank*rank,6)
    residue = cc.pair(cc.residue(kind),cc.residue(kind))
    if residue != (primitive,)+(Fraction(0),)*11:
        raise ValueError("residue pairing disagrees with independent Chern number")
    return {"base_variables":list(free),"steps":report,"degrees":degrees,
            "affine_dimension":3,"projective_dimension":2,"codimension_in_sextic":2,
            "free_rank_and_projective_degree":rank,"hilbert_numerator":numerator,
            "hilbert_denominator":"(1-t)^3","hilbert_function_0_to_9":hilbert,
            "normal_c2_coefficient":c2,"cycle_self_intersection":self_intersection,
            "primitive_self_intersection":str(primitive),"residue_pairing_matches":True}


def certificate():
    return {"schema":"wst-hodge-cycle-purity/v1",
            "source_sha256":hashlib.sha256(Path(cc.__file__).read_bytes()).hexdigest(),
            "classification":"exact triangular checks; mathematical purity and self-intersection argument in docs; not Lean-qualified",
            "families":{kind:triangular_certificate(kind) for kind in SPECS}}


if __name__ == "__main__":
    print(json.dumps(certificate(),sort_keys=True,indent=2))
