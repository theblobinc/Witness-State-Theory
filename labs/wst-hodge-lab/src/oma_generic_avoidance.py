#!/usr/bin/env python3
"""Macaulay full-rank certificates for generic projective hyperplane avoidance.
The finite verifier uses only exact rational arithmetic.
"""
from fractions import Fraction as Q
import argparse,json

def mons(n,d):
    if n==1:
        yield (d,);return
    for a in range(d+1):
        for t in mons(n-1,d-a):yield (a,)+t

def select_minor(columns,n):
    pivots={};chosen=[]
    for j,col in enumerate(columns):
        v=list(col)
        for i in sorted(pivots):
            c=v[i]
            if c:v=[a-c*b for a,b in zip(v,pivots[i])]
        i=next((i for i,a in enumerate(v) if a),None)
        if i is not None:
            c=v[i];pivots[i]=[a/c for a in v];chosen.append(j)
        if len(chosen)==n:return chosen
    return None

def det(matrix):
    a=[list(map(Q,r)) for r in matrix];n=len(a);v=Q(1)
    for i in range(n):
        k=next((k for k in range(i,n) if a[k][i]),None)
        if k is None:return Q(0)
        if k!=i:a[i],a[k]=a[k],a[i];v=-v
        p=a[i][i];v*=p
        for j in range(i+1,n):
            c=a[j][i]/p
            if c:a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return v

def construct(n,eqs,L,D):
    assert n>0 and D>=1 and L and all(len(r)==n for r in L)
    # Original equations each encoded as list [exponent tuple, rational].
    polys=[]
    for terms in eqs:
        p={}
        for e,c in terms:
            e=tuple(e);assert len(e)==n and all(type(a) is int and a>=0 for a in e)
            p[e]=p.get(e,Q(0))+Q(c)
        p={e:c for e,c in p.items() if c}
        if not p:continue
        degrees={sum(e) for e in p};assert len(degrees)==1
        polys.append((next(iter(degrees)),p,("equation",len(polys))))
    # Add variable-coefficient hyperplanes: identifiers preserve polynomial minor.
    for j,row in enumerate(L):
        p={tuple(int(i==k) for i in range(n)):Q(c) for k,c in enumerate(row)}
        polys.append((1,p,("hyperplane",j)))
    rows=list(mons(n,D));idx={e:i for i,e in enumerate(rows)}
    columns=[];labels=[]
    for d,p,label in polys:
        if d>D:continue
        for t in mons(n,D-d):
            v=[Q(0)]*len(rows)
            for e,c in p.items():
                v[idx[tuple(a+b for a,b in zip(e,t))]]+=c
            columns.append(v);labels.append((label,t))
    chosen=select_minor(columns,len(rows))
    if chosen is None:return None
    mat=[[columns[c][r] for c in chosen] for r in range(len(rows))]
    v=det(mat);assert v
    return dict(variables=n,degree=D,rows=rows,selected_columns=[labels[c] for c in chosen],
                determinant_at_witness=str(v),witness_matrix=[[str(x) for x in r] for r in mat])

def run():
    tests=[
      dict(name="conic",n=3,eqs=[[[[1,0,1],1],[[0,2,0],-1]]],L=[[1,0,0],[0,0,1]],D=2),
      dict(name="two_points",n=3,eqs=[[[[1,1,0],1]],[[[0,0,1],1]]],L=[[1,1,0]],D=2),
      dict(name="empty",n=2,eqs=[[[[0,0],1]]],L=[[0,0]],D=1),
      dict(name="nonavoiding_line",n=3,eqs=[[[[1,0,0],1]]],L=[[0,1,0]],D=3)]
    out=[]
    for t in tests:
        cert=construct(t["n"],t["eqs"],t["L"],t["D"])
        assert (cert is not None)==(t["name"]!="nonavoiding_line")
        out.append(dict(input=t,certificate=cert))
    return dict(schema="wst-oma-generic-avoidance/v1",tests=out,
       scope="Exact full-rank certificates for concrete rational homogeneous systems; general R3.H1 proof uses Nullstellensatz and matrix minors, not yet a Lean proof.")
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--input");p.add_argument("--json-out");a=p.parse_args()
    if a.input:
        t=json.load(open(a.input));out=construct(t["n"],t["eqs"],t["L"],t["D"])
    else:out=run()
    s=json.dumps(out,indent=2,sort_keys=True)+"\n"
    if a.json_out:open(a.json_out,"w").write(s)
    else:print(s,end="")
