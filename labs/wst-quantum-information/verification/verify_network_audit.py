import hashlib,json
from fractions import Fraction
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.network_transport import Port,Step
from wsqit.network_audit import audit,verify,forest
from wsqit.wst_scalar import pack,unpack

a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0))
h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
p,q,r,s0=Port(1,(0,0)),Port(2,(0,0)),Port(2,(1,1)),Port(1,(1,1))
def st(a,b,k=1):
    return Step("intra-face" if a.face==b.face else "seam",a,b,((k,),))
pairs=((p,q),(q,r),(r,s0),(s0,p))
rules=tuple(st(a,b) for e in pairs for a,b in (e,e[::-1]))
raw=audit(bundle,rules);o=json.loads(raw)
assert verify(raw) and audit(bundle,tuple(reversed(rules)))==raw
assert o["map_status"]=="identity-map-consistent"
assert unpack(o["counts"]["ports"],"Z")==6
assert unpack(o["counts"]["components"],"Z")==3
assert unpack(o["counts"]["cycle_rank"],"Z")==1
assert len(o["fundamental_cycles"])==1 and len(o["roundtrips"])==4
# A reflection in both directions is locally reversible but creates a nonidentity cycle.
bad=tuple(st(x.source,x.target,-1) if {x.source,x.target}=={p,q} else x for x in rules)
raw=audit(bundle,bad);o=json.loads(raw)
assert o["map_status"]=="nonidentity-cycle"
assert all(e[d]["path"]["loop"]=="identity-map" for e in o["roundtrips"] for d in ("forward","reverse"))
assert o["fundamental_cycles"][0]["forward"]["path"]["loop"]!="identity-map"
assert verify(raw)
# Missing reverse cannot be inferred from an existing forward rule.
partial=audit(bundle,rules[:-1]);o=json.loads(partial)
assert o["map_status"]=="incomplete" and verify(partial)
assert any(e[d]["status"]=="missing-directed-rule" for e in o["roundtrips"] for d in ("forward","reverse"))
assert json.loads(audit(bundle,()))["map_status"]=="no-declared-rules"
# A tree may have no independent cycles but fail inverse roundtrips.
raw=audit(bundle,(st(p,q,-1),st(q,p)))
o=json.loads(raw);assert o["map_status"]=="nonidentity-cycle" and not o["fundamental_cycles"]
# Tampering and duplicate rules rejected.
for mutate in ("rank","status","trace"):
    o=json.loads(raw)
    if mutate=="rank":o["counts"]["cycle_rank"]=pack("Z",1)
    elif mutate=="status":o["map_status"]="identity-map-consistent"
    else:o["rules"][0]["transported"]["type"]["kind"]="forged"
    try:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
    except ValueError:pass
    else:raise AssertionError("forgery")
try:audit(bundle,(rules[0],rules[0]))
except ValueError:pass
else:raise AssertionError("duplicate rule")
print("deterministic cycle basis, missing directions, inverse roundtrips, locally reversible nonidentity cycle, isolated ports and canonical audit replay")

# Independent combinatorial oracle: 3x3 lattice plus one isolated port.
from wsqit.network_audit import edge,key
vs={Port(1,(i,j)) for i in range(3) for j in range(3)}
vs.add(Port(2,(9,9)))
es={edge(a,b) for a in vs for b in vs if a.face==b.face and sum(abs(x-y) for x,y in zip(a.position,b.position))==1}
components,tree,cycles=forest(vs,es)
assert len(components)==2 and len(tree)==8 and len(cycles)==4
assert len(cycles)==len(es)-len(vs)+len(components)
# Each fundamental cycle contains its own chord and no other chord.
chords=es-tree
cycle_edges=[{edge(a,b) for a,b in zip(c,c[1:])} for c in cycles]
assert {frozenset(c&chords) for c in cycle_edges}=={frozenset((e,)) for e in chords}
assert all(c[0]==c[-1] and len(c[:-1])==len(set(c[:-1])) for c in cycles)
assert forest(set(reversed(sorted(vs,key=key))),set(reversed(sorted(es,key=lambda e:tuple(map(key,e))))))==(components,tree,cycles)
print("independent cycle-rank oracle: 3x3 lattice, four independent cycles and isolated component")
