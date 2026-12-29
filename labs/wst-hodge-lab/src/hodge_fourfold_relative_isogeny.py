#!/usr/bin/env python3
"""Exact cellular relative-charge controls for E x E' x P1 x P1.

The geometric pair identification is classical (see companion note).
No general algebraic-support existence or arbitrary Hodge decision claim.
"""
from __future__ import annotations

import argparse
import json
from itertools import product
from sympy import Matrix, eye, zeros
from hodge_relative_charge_gate import check
from hodge_supported_homology_gate import audit
from hodge_recursive_support_engine import check_receipt

T, P = 0b1111, 0b11
F1, F2 = 0b0011, 0b1100


def yes_int(x):
    return int(x)


def basis(q):
    return [(m, p) for m, p in product(range(16), range(4))
            if m.bit_count() + 2*p.bit_count() == q]


def label(cell):
    m,_ = cell
    return ("".join(f"e{i+1}" for i in range(4) if m>>i&1) or "pt")


def cell_label(cell):
    m,p=cell
    return label(cell)+"*"+("".join(s for i,s in enumerate(("U","V")) if p>>i&1) or "pt")


def bits(m):
    return [i for i in range(4) if m>>i&1]


def wedge_sign(left, right):
    assert not(left & right)
    return (-1)**sum(i>j for i in bits(left) for j in bits(right))


def exterior4(S, q):
    """Exterior map on torus cells tensor identity on projective cells."""
    B=basis(q)
    return Matrix(len(B),len(B),lambda i,j:
      S.extract(bits(B[i][0]),bits(B[j][0])).det()
      if B[i][1]==B[j][1] and B[i][0].bit_count()==B[j][0].bit_count()
      else 0)


def intersection(q):
    B=basis(q)
    C=basis(8-q)
    return Matrix(len(B),len(C),lambda i,j:
      wedge_sign(B[i][0], C[j][0])
      if (B[i][0]^C[j][0])==T and (B[i][1]^C[j][1])==P
      else 0)


def cap_h(q):
    """Cap with L+u+v, L=3 E-factor +3 E'-factor hyperplane."""
    B,C=basis(q),basis(q-2)
    D=zeros(len(C),len(B))
    for j,(m,p) in enumerate(B):
        for s in (F1,F2):
            if s&m==s:
                remainder=m^s
                D[C.index((remainder,p)),j]+=3*wedge_sign(s,remainder)
        for s in (1,2):
            if s&p==s:
                D[C.index((m,p^s)),j]+=1
    return D


def column(cell, q=4):
    B=basis(q)
    v=zeros(len(B),1)
    v[B.index(cell)]=1
    return v


def cells_under(maxcells,q):
    return [cell for cell in basis(q) if any(
        cell[0]&m==cell[0] and cell[1]&p==cell[1] for m,p in maxcells)]


def chain_data(dims):
    lo,mid,up=dims
    return {"dims":dims,"down":[[0]*mid for _ in range(lo)],
            "up":[[0]*up for _ in range(mid)]}


def rows(A):
    return [[yes_int(x) for x in row] for row in A.tolist()]


def case(maxcells, functional, target, shear=None):
    """Coordinate subcomplex pair, or pullback by one algebraic automorphism."""
    maps=[]
    ds=[]
    ys=[]
    for q in (3,4,5):
        B=basis(q)
        Y=cells_under(maxcells,q)
        ds.append(len(B));ys.append(len(Y))
        I=Matrix(len(B),len(Y),lambda i,j:int(B[i]==Y[j]))
        if shear is not None:
            I=exterior4(shear,q)*I
        maps.append(rows(I))
    return {"X":chain_data(ds),"Y":chain_data(ys),
            "map":dict(zip(("lower","middle","upper"),maps)),
            "functional":[str(c) for c in functional],
            "target":[str(c) for c in target]}


def union_case(cases, functional, target):
    """Disjoint sum of actual support homology maps (not full relative complex)."""
    M=[]
    ds=[len(basis(q)) for q in (3,4,5)]
    ys=[]
    for q,key in enumerate(("lower","middle","upper")):
        F=Matrix.hstack(*(Matrix(ds[q],c["Y"]["dims"][q],
                          [x for r in c["map"][key] for x in r]) for c in cases))
        M.append(rows(F)); ys.append(F.cols)
    return {"X":chain_data(ds),"Y":chain_data(ys),
            "map":dict(zip(("lower","middle","upper"),M)),
            "functional":[str(c) for c in functional],
            "target":[str(c) for c in target]}


def certify(ell):
    if ell<2:raise ValueError("ell >= 2")
    # E=C/(Z+tau Z), E'=C/((1/ell)Z+tau Z); the holomorphic quotient
    # map has homology e1->ell e3, e2->e4. The graph is the image of
    # F1 by (x,y)->(x,y+f(x)), an algebraic automorphism.
    S=eye(4)
    S[2,0]=ell
    S[3,1]=1
    W=exterior4(S,4)
    assert W.det()==1
    J=intersection(4)
    assert J*J==eye(14) and W.T*J*W==J
    B=basis(4)
    H=cap_h(4)
    coords=[(T,0),(F1,1),(F1,2),(F2,1),(F2,2),(0,P)]
    C=Matrix.hstack(*(column(c) for c in coords))
    G_u=W*column((F1,1)); G_v=W*column((F1,2))
    delta_u=G_u-column((F1,1))-ell*column((F2,1))
    delta_v=G_v-column((F1,2))-ell*column((F2,2))
    # PD(u-v)=V-U on the P1 x P1 factor.
    r=delta_v-delta_u
    l=r.T*J
    assert H*r==zeros(H.rows,1)
    assert (l*r)[0]==4*ell
    assert (l*C)==zeros(1,6)
    assert (l*G_u)[0]==-2*ell and (l*G_v)[0]==2*ell
    c0=case(coords,l,r)
    coord_receipt=check(c0)
    assert coord_receipt["residual_descends"] and coord_receipt["charge_rank"]==8
    assert coord_receipt["relative_homology_rank"]==8 and not coord_receipt["target_charge_zero"]
    graph_cases=[case([(F1,p)],l,r,shear=S) for p in (1,2)]
    graph_receipts=[check(c) for c in graph_cases]
    for g in graph_receipts:
        assert not g["residual_descends"] and g["support_image_rank"]==1
        assert g["charge_rank"]==13 and g["relative_homology_rank"]==13 and not g["target_charge_zero"]
    # Distinct irreducible algebraic components have intersections <= complex
    # dimension 1; H4(Y) is the direct sum of their fundamental classes.
    # Union top homology image is exactly the span of the eight columns.
    pool=Matrix.hstack(C,G_u,G_v)
    assert pool.rank()==8
    # For non-CM isogenous curves, the rational (1,1) group of A has rank3,
    # hence Hodge^(2,2)_Q has rank8. Primitive kernel dimension3.
    CP=H*pool
    assert CP.rank()==5
    # A deliberately integral orthogonal Q-basis, not a claim of integral saturation.
    s1=C*Matrix([0,1,-1,-1,1,0])
    s2=C*Matrix([2,-3,-3,-3,-3,18])
    primitive=Matrix.hstack(s1,s2,r)
    assert primitive.rank()==3 and H*primitive==zeros(H.rows,3)
    Q=primitive.T*J*primitive
    assert Q==Matrix.diag(4,108,4*ell)
    allcases=[case([c],l,r) for c in coords]+graph_cases
    cert=union_case(allcases,l,r)
    receipt=audit(cert);check_receipt(cert,receipt)
    assert receipt["image_homology_rank"]==8
    assert receipt["target"]["status"]=="reconstructed_mod_boundary"
    receipts=[]
    for z in primitive.columnspace():
        zcase=union_case(allcases,z.T*J,z)
        res=audit(zcase);check_receipt(zcase,res)
        assert res["target"]["status"]=="reconstructed_mod_boundary"
        receipts.append({"square":str((z.T*J*z)[0]),
                         "coefficients":res["target"]["cycle"]})
    return {"ell":ell,"ambient_betti":[len(basis(q)) for q in range(9)],
            "ambient_H4_basis":[cell_label(c) for c in B],
            "target_PD":[str(c) for c in r],
            "primitive_pairing":str((l*r)[0]),
            "graph_pairings":[str((l*G_u)[0]),str((l*G_v)[0])],
            "coordinate_relative":coord_receipt,
            "graph_relative":graph_receipts,
            "union_image_rank":pool.rank(),
            "union_charge_rank":len(B)-pool.rank(),
            "union_full_relative_rank":None,
            "union_full_relative_rank_reason":"No H3(Y) kernel calculation attempted; charge is image of H4(X).",
            "union_target_reconstruction":receipt["target"],
            "rational_hodge_rank":8,"primitive_hodge_rank":primitive.cols,
            "primitive_gram":[[str(x) for x in row] for row in Q.tolist()],
            "primitive_basis_homology_columns":rows(primitive),
            "primitive_reconstruction_receipts":receipts,
            "support_names":[cell_label(c) for c in coords]+["graph_f*U","graph_f*V"]}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--ell",type=int,nargs="+",default=[2,3,5,7,11,13])
    p.add_argument("--json-out")
    a=p.parse_args()
    result={"schema":"wst-hodge-fourfold-relative-isogeny/v1",
            "scope":"Actual smooth projective isogenous elliptic product family; classical geometry/CW identification, exact rational replay only. No universal Hodge claim.",
            "controls":[certify(k) for k in a.ell]}
    text=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:f.write(text)
    else:print(text,end="")

if __name__=="__main__":main()
