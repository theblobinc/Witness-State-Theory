"""Exact supported homology detector. Geometry/chain provenance is a separate gate."""
import argparse
import json
from sympy import Matrix, Rational, zeros

def exact(x):
    if isinstance(x, float) or not isinstance(x,(str,int)):
        raise ValueError("use rational strings or integers")
    return Rational(x)

def matrix(data,r,c):
    if len(data)!=r or any(len(row)!=c for row in data):
        raise ValueError("matrix shape mismatch")
    return Matrix(r,c,[exact(v) for row in data for v in row])

def vector(data,n):
    if len(data)!=n: raise ValueError("vector shape mismatch")
    return Matrix(n,1,[exact(x) for x in data])

def strings(v):
    return [str(x) for x in v]

def solve(A,b):
    try:
        x,params=A.gauss_jordan_solve(b)
    except ValueError:
        return None
    x=x.subs({p:0 for p in params})
    assert A*x==b
    return x

def audit(x):
    # The three dimensions are q-1, q, q+1.
    xl,xm,xu=x["X"]["dims"]
    yl,ym,yu=x["Y"]["dims"]
    if any(type(n) is not int or n<0 for n in [xl,xm,xu,yl,ym,yu]):
        raise ValueError("invalid chain dimensions")
    Xd=matrix(x["X"]["down"],xl,xm)
    Xu=matrix(x["X"]["up"],xm,xu)
    Yd=matrix(x["Y"]["down"],yl,ym)
    Yu=matrix(x["Y"]["up"],ym,yu)
    fm=matrix(x["map"]["middle"],xm,ym)
    fl=matrix(x["map"]["lower"],xl,yl)
    fu=matrix(x["map"]["upper"],xu,yu)
    l=vector(x["functional"],xm).T
    if Xd*Xu!=zeros(xl,xu) or Yd*Yu!=zeros(yl,yu):
        raise ValueError("boundary squared not zero")
    if Xd*fm!=fl*Yd or fm*Yu!=Xu*fu:
        raise ValueError("not a chain map")
    if l*Xu!=zeros(1,xu):
        raise ValueError("functional does not annihilate boundaries")
    basis=Yd.nullspace()
    K=Matrix.hstack(*basis) if basis else zeros(ym,0)
    images=fm*K
    rank=Matrix.hstack(Xu,images).rank()-Xu.rank()
    out={"Hq_X_dim":xm-Xd.rank()-Xu.rank(),
         "Hq_Y_dim":ym-Yd.rank()-Yu.rank(),
         "image_homology_rank":rank}
    hit=next((v for v in basis if (l*fm*v)[0]!=0),None)
    if hit is None:
        # row-space certificate: the functional is zero on all cycles of Y.
        p=solve(Yd.T,(l*fm).T)
        assert p is not None
        out.update(status="zero_on_supplied_support_homology",row_factor=strings(p),
                   equation="lambda*f_middle = row_factor^T*dY_down")
    else:
        y=fm*hit
        assert Yd*hit==zeros(yl,1) and Xd*y==zeros(xl,1)
        out.update(status="detected",cycle=strings(hit),image=strings(y),
                   pairing=str((l*y)[0]))
    if "target" in x:
        c=vector(x["target"],xm)
        if Xd*c!=zeros(xl,1):raise ValueError("target not a cycle")
        M=Matrix.hstack(images,Xu)
        v=solve(M,c)
        if v is not None:
            z=K*v[:K.cols,0]
            b=v[K.cols:,0]
            assert c==fm*z+Xu*b
            out["target"]={"status":"reconstructed_mod_boundary","cycle":strings(z),
                           "boundary_chain":strings(b)}
        else:
            sep=next((u for u in M.T.nullspace() if (u.T*c)[0]!=0),None)
            assert sep is not None and sep.T*M==zeros(1,M.cols)
            out["target"]={"status":"outside_supplied_image","separator":strings(sep),
                           "value":str((sep.T*c)[0])}
    return out

def segre_support(indices,functional=(1,-1,1)):
    # Honest cellular chain model of CP^2 x CP^2 and coordinate product subcomplexes.
    # Middle cells: CP^2 x pt, CP^1 x CP^1, pt x CP^2, in that order.
    # All odd cellular chain groups vanish. Closed union of listed subcomplexes.
    j=len(indices)
    return {"X":{"dims":[0,3,0],"down":[],"up":[[],[],[]]},
            "Y":{"dims":[0,j,0],"down":[],"up":[[] for _ in indices]},
            "map":{"lower":[],"middle":[[int(i==v) for v in indices] for i in range(3)],
                   "upper":[]},
            "functional":list(functional),"target":[1,-1,1]}

def check_segre_geometry():
    # Segre embedding: 3 x 3 rank-one matrix, quadratic minors.
    # Check substitution z_ij=x_i*y_j and enumerate chart pivot minors.
    from sympy import symbols, expand
    x=symbols("x0:3"); y=symbols("y0:3")
    z=Matrix(3,3,lambda i,j:x[i]*y[j])
    minors=0
    for i in range(3):
        for j in range(i+1,3):
            for u in range(3):
                for v in range(u+1,3):
                    assert expand(z[i,u]*z[j,v]-z[i,v]*z[j,u])==0
                    minors+=1
    # cohomology Q[a,b]/(a^3,b^3) via exact truncated multiplication.
    def mul(p,q):
        s={}
        for (a,b),c in p.items():
            for (d,e),f in q.items():
                if a+d<3 and b+e<3:
                    S=(a+d,b+e);s[S]=s.get(S,0)+c*f
        return {k:v for k,v in s.items() if v}
    r={(2,0):1,(1,1):-1,(0,2):1}
    h={(1,0):1,(0,1):1}
    assert mul(h,r)=={}
    assert mul(r,r)=={(2,2):3}
    return {"minors_verified":minors,"complex_dimension":4,
            "primitive_r_coefficients":[1,-1,1],"primitive_square":3,
            "coordinate_support_equations":{
                "A":"z_i1=z_i2=0 for all i",
                "C":"z_2j=z_i2=0 for all i,j",
                "B":"z_1j=z_2j=0 for all j"},
            "basis_order":["P2 x point","P1 x P1","point x P2"],
            "geometry_scope":"Classical Segre embedding and even-cell CW computation; not kernel-verified algebraic topology."}

def selftest():
    geo=check_segre_geometry()
    single=audit(segre_support([0]))
    assert single["pairing"]=="1" and single["target"]["status"]=="outside_supplied_image"
    triple=audit(segre_support([0,1,2]))
    assert triple["target"]["status"]=="reconstructed_mod_boundary" and triple["image_homology_rank"]==3
    neg=audit(segre_support([0],(0,1,0)))
    assert neg["status"]=="zero_on_supplied_support_homology"
    # Nontrivial boundary, map, and nonzero row-factor negative certificate:
    # Y: d=(1,0) so only second middle generator is a cycle.
    # X same plus third middle generator which is a boundary.
    case={"X":{"dims":[1,3,1],"down":[[1,0,0]],"up":[[0],[0],[1]]},
          "Y":{"dims":[1,2,0],"down":[[1,0]],"up":[[],[]]},
          "map":{"lower":[[1]],"middle":[[1,0],[0,1],[0,1]],"upper":[[]]},
          "functional":[0,1,0],"target":[0,1,2]}
    control=audit(case)
    assert control["pairing"]=="1" and control["target"]["boundary_chain"]==["1"]
    case["functional"]=[2,0,0]
    neg2=audit(case)
    assert neg2["row_factor"]==["2"]
    bad=0
    for kind in ("boundary","chain_map","cocycle"):
        import copy
        z=copy.deepcopy(case)
        if kind=="boundary": z["X"]["up"]=[[1],[0],[1]]
        elif kind=="chain_map": z["map"]["lower"]=[[2]]
        else: z["functional"]=[0,0,1]
        try: audit(z)
        except ValueError: bad+=1
        else:raise AssertionError("invalid certificate accepted")
    return {"schema":"wst-hodge-supported-homology/v1",
            "scope":"Exact finite chain algebra; verifies geometry only by separately stated classical identification for the Segre cellular control.",
            "segre_geometry":geo,"segre_single_surface":single,"segre_union":triple,
            "segre_nondetecting_test":neg,"nontrivial_boundary_control":control,
            "row_factor_negative_control":neg2,"invalid_certificates_rejected":bad}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input")
    p.add_argument("--json-out")
    a=p.parse_args()
    if a.input:
        with open(a.input) as f: result=audit(json.load(f))
        result["scope"]="Exact chain algebra only; geometry and topological comparison are external prerequisites."
    else:result=selftest()
    s=json.dumps(result,indent=2,sort_keys=True)+"\n"
    if a.json_out:
        with open(a.json_out,"w") as f:f.write(s)
    else:print(s,end="")
if __name__=="__main__":main()
