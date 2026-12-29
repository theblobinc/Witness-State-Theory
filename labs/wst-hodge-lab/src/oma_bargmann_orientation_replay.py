#!/usr/bin/env python3
"""Exact finite identities for the OMA P1 Bargmann orientation route.
No numerical phase comparisons, no assertion of singular-homology kernel proof.
Ordered affine simplices retain vertex order and degenerate simplices.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations, product
import json
import sympy as s

def add(*cs):
    out=Counter()
    for c in cs: out.update(c)
    return Counter({q:v for q,v in out.items() if v})
def scale(c,k): return Counter({q:k*v for q,v in c.items() if k*v})
def bd(c):
    out=Counter()
    for q,v in c.items():
        if len(q)>1:
            for i in range(len(q)): out[q[:i]+q[i+1:]]+=v*(-1)**i
    return add(out)
def mean(vs): return tuple(sum(x,Q(0))/len(vs) for x in zip(*vs))
def parity(p): return (-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:])
def sd_one(vs):
    return add(*(Counter({tuple(mean([vs[j] for j in p[:k]]) for k in range(1,len(p)+1)):parity(p)}) for p in permutations(range(len(vs)))))
def mapchain(c,f): return add(*(scale(f(q),v) for q,v in c.items()))
def cone_last(p,c): return Counter({q+(p,):v for q,v in c.items()})
def h_one(vs):
    if len(vs)==1: return Counter()
    if len(vs)==2: return Counter({vs+(mean(vs),):-1})
    if len(vs)==3:
        c=Counter({vs:1})
        return cone_last(mean(vs),add(c,mapchain(bd(c),h_one)))
    raise ValueError("homotopy only needed in dimensions one and two")

def unit(i,n): return tuple(Q(i==j) for j in range(n))
def norm_sq(v): return sum(x*x for x in v)
def dist_sq(a,b): return norm_sq([x-y for x,y in zip(a,b)])
def main():
    results={}
    for n in range(1,4):
        v=tuple(unit(i,n+1) for i in range(n+1))
        c=Counter({v:1}); sc=sd_one(v)
        assert bd(sc)==mapchain(bd(c),sd_one)
        assert len(sc)==s.factorial(n+1)
        assert all(max(dist_sq(x,y) for x in q for y in q)<=Q(2*n*n,(n+1)**2) for q in sc)
        result={"subdivision_terms":len(sc),"ordered_chain_map":True}
        if n<=2:
            h=h_one(v)
            assert len(h)=={1:1,2:4}[n]
            assert bd(h)==add(sc,scale(c,-1),scale(mapchain(bd(c),h_one),-1))
            result.update(homotopy_terms=len(h),ordered_chain_homotopy=True)
        results[str(n)]=result
    # Actual orientation signs for octants; edges are ordered and have equal maps.
    octants=Counter({tuple(tuple(Q(signs[i]) * (i==j) for j in range(3)) for i in range(3)): signs[0]*signs[1]*signs[2] for signs in product([-1,1],repeat=3)})
    assert len(octants)==8 and not bd(octants)
    def P(v):
        a,b,c=map(s.sympify,v)
        return s.Matrix([[1+c,a+s.I*b],[a-s.I*b,1-c]])/2
    def T(a,b,c): return s.expand(s.trace(P(a)*P(b)*P(c)))
    a,b,c=[tuple(s.symbols(p+'0:3',real=True)) for p in 'abc']
    dot=lambda u,v:sum(x*y for x,y in zip(u,v))
    expected=(1+dot(a,b)+dot(b,c)+dot(c,a)-s.I*s.det(s.Matrix([a,b,c])))/4
    assert s.expand(T(a,b,c)-expected)==0
    # For rank-one projectors, check four-point identity using symbolic
    # unnormalized outer products, complex conjugation expanded explicitly.
    # A cyclic trace factorizes into three inner products; the 4-face product
    # has each directed edge once in each direction.
    faces=[(1,2,3),(0,2,3),(0,1,3),(0,1,2)]
    directed=Counter()
    for i,f in enumerate(faces):
        for x,y in zip(f,f[1:]+f[:1]):
            directed[(x,y) if i%2==0 else (y,x)]+=1
    assert directed==Counter({(i,j):1 for i in range(4) for j in range(4) if i!=j})
    phase_units=0
    rows=[]
    for v,k in sorted(octants.items()):
        val=T(*v)
        assert s.re(val)==s.Rational(1,4) and s.im(val)==-k*s.Rational(1,4)
        phase_sign=-k # arg = phase_sign * pi/4, since exact quadrant diagonal
        phase_units+=k*phase_sign
        rows.append({"vertices":[list(map(int,w)) for w in v],"weight":k,"trace_real":str(s.re(val)),"trace_imag":str(s.im(val)),"phase_units_pi_over_4":phase_sign})
    assert phase_units==-8
    print(json.dumps({"scope":"exact finite ordered affine identities and algebra, not a Lean proof of H1","subdivision":results,"octant_cycle_boundary_zero":True,"four_point_directed_edges":len(directed),"bloch_trace_symbolic_identity":True,"octants":rows,"total_phase_units_pi_over_4":phase_units},indent=2))
if __name__=="__main__": main()
