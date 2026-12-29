"""Relative-homology quotient certificate, inspired by hodge-tensor readout.
Finite exact chain algebra; geometry and Hodge type are separate obligations.
"""
from sympy import Matrix, zeros, eye
from hodge_recursive_support_engine import decode, check_receipt
from hodge_supported_homology_gate import audit, solve, segre_support
import argparse,json

def quotient(F):
    if F.rank()!=F.cols:
        raise ValueError("relative pair requires an injective chain map")
    basis=F.T.nullspace()
    Q=Matrix.hstack(*basis).T if basis else zeros(0,F.rows)
    cols=[solve(Q,eye(Q.rows)[:,i]) for i in range(Q.rows)]
    R=Matrix.hstack(*cols) if cols else zeros(F.rows,0)
    assert Q*F==zeros(Q.rows,F.cols) and Q*R==eye(Q.rows)
    return Q,R

def cols(M):
    return [str(x) for x in M]

def check(x):
    dx,ux,dy,uy,fl,fm,fu,l,t=decode(x)
    qm,rm=quotient(fm); ql,rl=quotient(fl); qu,ru=quotient(fu)
    dr=ql*dx*rm; ur=qm*ux*ru
    assert dr*qm==ql*dx and ur*qu==qm*ux and dr*ur==zeros(dr.rows,ur.cols)
    K=dx.nullspace()
    K=Matrix.hstack(*K) if K else zeros(dx.cols,0)
    # Kernel of H(X)->H(X,Y) = image H(Y)->H(X) via exact sequence.
    imrank=Matrix.hstack(qm*K,ur).rank()-ur.rank()
    receipt=audit(x);check_receipt(x,receipt)
    Hx=receipt["Hq_X_dim"]
    assert Hx-imrank==receipt["image_homology_rank"]
    assert dr*qm*t==zeros(dr.rows,1)
    fill=solve(ur,qm*t)
    assert (fill is not None)==(receipt["target"]["status"]=="reconstructed_mod_boundary")
    # Descent on H(X) means two cocycles differ by an ambient coboundary:
    # l = mu*qm + beta*dx; require mu*ur=0.
    # A relative functional extends from im H(X) over Q, not uniquely.
    P=Matrix.vstack(Matrix.hstack(qm.T,dx.T),
                    Matrix.hstack(ur.T,zeros(ur.cols,dx.rows)))
    d=solve(P,Matrix.vstack(l.T,zeros(ur.cols,1)))
    assert (d is None)==(receipt["status"]=="detected")
    if d is not None:
        mu=d[:qm.rows,0].T; beta=d[qm.rows:,0].T
        assert l==mu*qm+beta*dx and mu*ur==zeros(1,ur.cols)
    else:mu=beta=None
    return {"ambient_homology_rank":Hx,"relative_homology_rank":qm.rows-dr.rank()-ur.rank(),
            "charge_rank":imrank,"support_image_rank":receipt["image_homology_rank"],
            "residual_descends":d is not None,"relative_cocycle":None if mu is None else cols(mu),
            "ambient_coboundary":None if beta is None else cols(beta),
            "target_charge_zero":fill is not None,"target_relative_filling":None if fill is None else cols(fill),
            "detector_status":receipt["status"]}

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--json-out");a=p.parse_args()
    cases={"single_detecting":segre_support([0]),"single_quiet":segre_support([0],(0,1,0)),
           "full_reconstruction":segre_support([0,1,2])}
    from hodge_parameter_cell_frontend import CELLS
    result={name:check(case) for name,case in cases.items()}
    for c in CELLS:
        result["cell_"+c["name"]+"_union"]=actual_cell(c["vertex"],"union")
        result["cell_"+c["name"]+"_vertical"]=actual_cell(c["vertex"],"vertical")
    # Actual arbitrary chain example with nonzero ambient coboundary needed.
    z={"X":{"dims":[1,2,0],"down":[[1,0]],"up":[[],[]]},
       "Y":{"dims":[1,1,0],"down":[[1]],"up":[[]]},
       "map":{"lower":[[1]],"middle":[[1],[0]],"upper":[]},
       "functional":[2,1],"target":[0,1]}
    result["boundary_correction"]=check(z)
    assert result["boundary_correction"]["ambient_coboundary"]==["2"]
    out={"schema":"wst-hodge-relative-charge/v1","scope":"Exact quotient checks on injective finite chain models and full simplicial relative complexes of the explicit Segre family.","cases":result}
    s=json.dumps(out,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:f.write(s)
    else:print(s,end="")

def actual_cell(p,kind):
    from hodge_parameter_cell_frontend import ambient,support,boundary,cocycles,fundamental,rational_rank,dot,ambient_rank_control
    X,os,ot=ambient(); Y=support(X,p,kind)
    ambient_rank_control()
    ys={q:set(Y[q]) for q in (1,2,3)}
    keep={q:[i for i,x in enumerate(X[q]) if x not in ys[q]] for q in (1,2,3)}
    D=boundary(X,2); U=boundary(X,3)
    # Quotient chain complex obtained by deleting subcomplex coordinates.
    Dr=[[D[i][j] for j in keep[2]] for i in keep[1]]
    Ur=[[U[i][j] for j in keep[3]] for i in keep[2]]
    for col in zip(*Ur):
        nz=[(i,x) for i,x in enumerate(col) if x]
        assert not any(sum(row[i]*x for i,x in nz) for row in Dr)
    qh=[fundamental(X,"horizontal",0,os,ot)[i] for i in keep[2]]
    qv=[fundamental(X,"vertical",0,os,ot)[i] for i in keep[2]]
    assert not any(dot(row,qh) or dot(row,qv) for row in Dr)
    rr=rational_rank(Ur)
    charge=rational_rank([row+[a,b] for row,a,b in zip(Ur,qh,qv)])-rr
    if kind=="union":
        assert charge==0 and not any(qh) and not any(qv)
        descends=False # primitive a-b evaluates nontrivially on both rulings
    else:
        assert charge==1 and not any(qv)
        a,_=cocycles(X,os,ot)
        # Horizontal test functional is literally zero on all vertical support chains.
        assert all(a[i]==0 for i in range(len(a)) if i not in set(keep[2]))
        mu=[a[i] for i in keep[2]]
        assert all(dot(mu,col)==0 for col in zip(*Ur)) and dot(mu,qh)==1
        descends=True
    return {"relative_chain_dimensions":[len(keep[q]) for q in (1,2,3)],
            "relative_H2_rank":len(keep[2])-rational_rank(Dr)-rr,
            "charge_rank":charge,"residual_descends":descends,
            "functional":"a-b" if kind=="union" else "a",
            "support_image_rank":2-charge}

if __name__=="__main__":main()
