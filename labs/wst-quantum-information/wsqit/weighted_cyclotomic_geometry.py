"""Exact equal-edge planar realization of modern weighted witness networks.

Cyclotomic integer coordinates are independent of functional parameter maps.
The quotient ring makes cycle closure exact, without floating tolerances.
"""
from collections import defaultdict,deque
from math import lcm
import sympy as s
from .weighted_network import WeightedNetwork
from .wst_scalar import pack

MAX_ORDER=120
MAX_FIELD_DEGREE=48

def realize(net):
    if type(net) is not WeightedNetwork:raise ValueError("weighted network required")
    sides={k:len(p.vertices) for k,p in net.faces.items()}
    order=lcm(2,*sides.values())
    if order>MAX_ORDER:raise ValueError("cyclotomic order bound")
    t=s.Symbol("t")
    phi=s.Poly(s.cyclotomic_poly(order,t),t,domain=s.ZZ)
    d=phi.degree()
    if d>MAX_FIELD_DEGREE:raise ValueError("field degree bound")
    def vector(p):return tuple(int(p.nth(j)) for j in range(d))
    powers=[vector(s.Poly(t**j,t,domain=s.ZZ).rem(phi)) for j in range(order)]
    zero=(0,)*d
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def sub(a,b):return tuple(x-y for x,y in zip(a,b))
    def step(n,a,b):
        if (b-a)%n==1:return 1
        if (a-b)%n==1:return -1
        raise ValueError("nonadjacent edge")
    # phase[i] represents the forward edge i -> i+1.
    def polygon(k,u,v,origin,phase,orientation):
        n=sides[k];direction=step(n,u,v);turn=orientation*direction*(order//n)
        vertices={};phases={};q=origin
        for j in range(n):
            i=(u-1+j*direction)%n+1
            h=(i-1+direction)%n+1
            angle=(phase+j*turn)%order
            vertices[i]=q
            if direction==1:phases[i]=angle
            else:phases[h]=(angle+order//2)%order
            q=add(q,powers[angle])
        if q!=origin:raise ArithmeticError("regular polygon failed exact closure")
        return (orientation,vertices,phases)
    def directed(k,p,u,v):
        o,vs,ph=p
        return ph[u] if step(sides[k],u,v)==1 else (ph[v]+order//2)%order
    adj=defaultdict(list);used=set()
    for key,l in sorted(net.links.items()):
        a,b=l.source,l.target;ea,eb=l.seam.source_edge,l.seam.target_edge
        for k,e in ((a,ea),(b,eb)):
            mark=(k,tuple(sorted(e)))
            if mark in used:raise ValueError("geometric edge already attached")
            used.add(mark)
        adj[a].append((key,b,ea,eb));adj[b].append((key,a,eb,ea))
    placed={};components={};mismatches=set();roots=[]
    for root in sorted(sides):
        if root in placed:continue
        roots.append(root)
        placed[root]=polygon(root,1,2,zero,0,1)
        components[root]=root;queue=deque([root])
        while queue:
            a=queue.popleft();pa=placed[a]
            for key,b,ea,eb in adj[a]:
                u,v=ea;i,j=eb
                orientation=-pa[0]*step(sides[a],u,v)*step(sides[b],i,j)
                pb=polygon(b,i,j,pa[1][u],directed(a,pa,u,v),orientation)
                if pb[1][j]!=pa[1][v]:raise ArithmeticError("edge placement")
                if b not in placed:
                    placed[b]=pb;components[b]=root;queue.append(b)
                elif placed[b]!=pb:
                    mismatches.add(key)
    def wire(v):return [pack("Z",x) for x in v]
    edges=[]
    for key,l in sorted(net.links.items()):
        pa,pb=placed[l.source],placed[l.target]
        ea,eb=l.seam.source_edge,l.seam.target_edge
        residuals=[sub(pb[1][v],pa[1][u]) for u,v in zip(ea,eb)]
        match=all(r==zero for r in residuals)
        opposite=pa[0]*step(sides[l.source],*ea)==-pb[0]*step(sides[l.target],*eb)
        edges.append({"link":key,"source":l.source,"target":l.target,
                      "source_edge":wire(ea),"target_edge":wire(eb),
                      "endpoint_residuals":[wire(r) for r in residuals],
                      "endpoint_match":match,"opposite_interior":opposite,
                      "consistent":match and opposite and key not in mismatches})
    # Coordinate coincidences are observations, never automatic glues.
    # Component origins are independent, so do not compare across components.
    coincidences=defaultdict(list);footprints=defaultdict(list)
    for k,(o,vs,ph) in sorted(placed.items()):
        for i,v in sorted(vs.items()):coincidences[(components[k],v)].append((k,i))
        footprints[(components[k],tuple(sorted(vs.values())))].append(k)
    return {"profile":"wsqit-exact-equal-edge-network-layout/v1",
            "network_signature":net.signature(),
            "order":pack("Z",order),"field_polynomial":wire([int(phi.nth(j)) for j in range(d+1)]),
            "coordinate_basis":"ascending powers of primitive complex root; unit side; independent component frames",
            "faces":[{"id":k,"component":components[k],"orientation":pack("Z",o),
                      "vertices":[{"index":pack("Z",i),"coordinate":wire(v),
                                   "forward_phase":pack("Z",ph[i]),
                                   "witness":net.faces[k].vertices[i-1].record()}
                                  for i,v in sorted(vs.items())]}
                     for k,(o,vs,ph) in sorted(placed.items())],
            "component_roots":roots,"edges":edges,
            "all_seams_consistent":all(e["consistent"] for e in edges),
            "coincident_vertices":[{"component":k,"coordinate":wire(v),"ports":[[p,pack("Z",i)] for p,i in ports]}
                                   for (k,v),ports in sorted(coincidences.items()) if len(ports)>1],
            "coincident_faces":[names for _,names in sorted(footprints.items()) if len(names)>1]}
