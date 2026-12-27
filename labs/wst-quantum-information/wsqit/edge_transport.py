"""Replayable directed scalar function transport across verified shared seams.
A declared rational affine pullback maps the target parameter germ into the
source parameter germ. A rational affine value map then acts on the source
function. This is not a quantum channel or a claim of invertible transport.
"""
import hashlib,json
from fractions import Fraction
import sympy as s
from .edge_witness import verify as verify_mesh,_raw,_uz,_parse
from .functional_witness import FunctionalWitness,t
from .multivariate_witness import MultivariateWitness
from .functional_polygon_wire import _q,_uq
from .wst_scalar import word,unword
PROFILE="WSQIT-edge-functional-transport-v1"
LIMIT=32_000_000

def _rat(v):
    v=s.sympify(v)
    if v.is_Rational is not True:raise ValueError("exact rational transport parameter required")
    return v
def _domain(w):
    if isinstance(w,FunctionalWitness):return (t,),(w.point,)
    if isinstance(w,MultivariateWitness):return w.variables,w.point
    raise ValueError("unsupported witness carrier")
def pullback(source,target,matrix,scale=1,offset=0):
    xs,p=_domain(source);ys,q=_domain(target)
    A=s.Matrix(matrix).applyfunc(_rat); scale=_rat(scale);offset=_rat(offset)
    if A.shape!=(len(xs),len(ys)):raise ValueError("domain map shape")
    # Base-point-preserving by construction; simultaneous substitution even
    # when source and target use the same variable symbols.
    mapped=[p[i]+sum(A[i,j]*(ys[j]-q[j]) for j in range(len(ys))) for i in range(len(xs))]
    expr=source.expr.subs(dict(zip(xs,mapped)),simultaneous=True)
    result=type(target)(scale*expr+offset,target.point)
    residual=type(target)(result.expr-target.expr,target.point)
    return result,residual

def _locate(o,face,position,parsed):
    f=o["faces"][face-1]
    if unword(f["face"])!=face:raise ValueError("face ordinal")
    vertices=[tuple(_uz(x) for x in p) for p in f["vertices"]]
    idx=vertices.index(position)
    h=f["digest"];support=tuple(unword(k)-1 for k in f["support"])
    term=parsed[h][2][support][unword(f["ports"][idx])-1]
    return term,parsed[h][1].coordinates[term]

def derive(bundle,source_face,target_face,position,matrix,scale=1,offset=0):
    """A directed endpoint operation, only between faces incident to a shared edge."""
    verify_mesh(bundle);o=json.loads(bundle)
    if any(type(i) is not int or not 1<=i<=len(o["faces"]) for i in (source_face,target_face)) or source_face==target_face:raise ValueError("faces")
    position=tuple(position)
    if any(type(x) is not int for x in position):raise ValueError("position")
    matches=[]
    for seam in o["seams"]:
        edge=tuple(tuple(_uz(x) for x in p) for p in seam["edge"])
        incident={unword(pair[0]) for pair in seam["incidence"]}
        if position in edge and {source_face,target_face}<=incident:matches.append(edge)
    if not matches:raise ValueError("not a shared boundary endpoint")
    # A corner can belong to several common edges; all qualifying edges retained.
    parsed=_parse({r["digest"]:_raw(r["witness"]) for r in o["records"]})
    st,a=_locate(o,source_face,position,parsed);tt,b=_locate(o,target_face,position,parsed)
    A=s.Matrix(matrix).applyfunc(_rat);scale=_rat(scale);offset=_rat(offset)
    result,residual=pullback(a,b,A,scale,offset)
    from .edge_witness import _function_wire
    from .functional_polygon_wire import _term
    from .wst_scalar import pack
    return _raw({"profile":PROFILE,"bundle_digest":hashlib.sha256(bundle).hexdigest(),"bundle":o,
      "source_face":word(source_face),"target_face":word(target_face),
      "position":[pack("Z",x) for x in position],
      "shared_edges":[[[pack("Z",x) for x in p] for p in edge] for edge in matches],
      "source_term":[_term(x) for x in st],"target_term":[_term(x) for x in tt],
      "map":{"kind":"basepoint-preserving-affine-pullback","matrix":[[_q(x) for x in row] for row in A.tolist()],"scale":_q(scale),"offset":_q(offset)},
      "transported":_function_wire(result),"residual":_function_wire(residual),
      "relation":"identical-function" if residual.expr==0 else "distinct-function",
      "reference_agreement":"agrees" if residual.collapse()==0 else "differs"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        m=o["map"]
        result=derive(_raw(o["bundle"]),unword(o["source_face"]),unword(o["target_face"]),tuple(_uz(x) for x in o["position"]),
          [[_uq(x) for x in r] for r in m["matrix"]],_uq(m["scale"]),_uq(m["offset"]))
        if result!=raw:raise ValueError("noncanonical transport")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid transport") from e
