"""Sparse variable-dimensional polygon lattice.
Each node has an explicit integer position in a declared grid dimension and
a polygon vertex count. Connections attach to individual polygon vertices.
Grid edges and portals are combinatorial, not physical quantum interactions.
No spheres, implicit periodicity, or dimension-dependent normalization.
"""
from dataclasses import dataclass
from itertools import product
from math import prod
import json,hashlib
from .wst_scalar import pack,unpack,word,unword

MAX_AXES=32
MAX_NODES=4096
MAX_VERTICES=65536
MAX_LINKS=65536
PROFILE="WSQIT-polygon-grid-v1"

@dataclass(frozen=True,order=True)
class Node:
    position:tuple
    sides:int
    witness:str=""

@dataclass(frozen=True,order=True)
class Endpoint:
    position:tuple
    vertex:int

@dataclass(frozen=True,order=True)
class Link:
    a:Endpoint
    b:Endpoint
    kind:str="grid"

@dataclass(frozen=True)
class PolygonGrid:
    axes:int
    nodes:tuple
    links:tuple=()
    def __post_init__(self):
        if type(self.axes) is not int or not 1<=self.axes<=MAX_AXES: raise ValueError("grid dimension")
        nodes=tuple(self.nodes); links=tuple(self.links)
        if not 1<=len(nodes)<=MAX_NODES or len(links)>MAX_LINKS: raise ValueError("resource limit")
        by={}
        for n in nodes:
            if not isinstance(n,Node) or type(n.position) is not tuple or len(n.position)!=self.axes or any(type(x) is not int for x in n.position):
                raise ValueError("invalid position")
            if n.position in by or type(n.sides) is not int or not 3<=n.sides<=MAX_VERTICES: raise ValueError("node")
            if type(n.witness) is not str or (n.witness and (len(n.witness)!=64 or any(c not in "0123456789abcdef" for c in n.witness))):
                raise ValueError("witness digest")
            by[n.position]=n
        seen=set(); canonical=[]
        for e in links:
            if not isinstance(e,Link) or e.kind not in ("grid","explicit"): raise ValueError("link type")
            for p in (e.a,e.b):
                if not isinstance(p,Endpoint) or type(p.position) is not tuple or len(p.position)!=self.axes or any(type(x) is not int for x in p.position) or p.position not in by or type(p.vertex) is not int or not 1<=p.vertex<=by[p.position].sides:
                    raise ValueError("endpoint")
            if e.a.position==e.b.position: raise ValueError("inter-polygon links only")
            if e.kind=="grid" and sum(abs(x-y) for x,y in zip(e.a.position,e.b.position))!=1: raise ValueError("nonadjacent grid link")
            a,b=sorted((e.a,e.b))
            if (a,b) in seen: raise ValueError("duplicate link")
            seen.add((a,b)); canonical.append(Link(a,b,e.kind))
        object.__setattr__(self,"nodes",tuple(sorted(nodes)))
        object.__setattr__(self,"links",tuple(sorted(canonical)))
    @classmethod
    def rectangular(cls,shape,sides=4):
        shape=tuple(shape)
        if not 1<=len(shape)<=MAX_AXES or any(type(x) is not int or x<1 for x in shape) or prod(shape)>MAX_NODES:
            raise ValueError("shape")
        if type(sides) is not int or not 3<=sides<=MAX_VERTICES: raise ValueError("sides")
        nodes=tuple(Node(p,sides) for p in product(*(range(1,d+1) for d in shape)))
        return cls(len(shape),nodes).connect_neighbors()
    def connect_neighbors(self):
        """Deterministic axis-neighbor links, using cyclically assigned ports.
        Ports can be shared when a polygon has fewer than 2*axes vertices.
        """
        by={n.position:n for n in self.nodes}; out=list(self.links)
        occupied={tuple(sorted((e.a,e.b))) for e in out}
        for p,n in by.items():
            for axis in range(self.axes):
                q=list(p); q[axis]+=1; q=tuple(q)
                if q not in by: continue
                a=Endpoint(p,1+(2*axis)%n.sides)
                b=Endpoint(q,1+(2*axis+1)%by[q].sides)
                pair=tuple(sorted((a,b)))
                if pair not in occupied:
                    out.append(Link(a,b)); occupied.add(pair)
        return PolygonGrid(self.axes,self.nodes,tuple(out))
    def connected_components(self):
        adj={n.position:set() for n in self.nodes}
        for e in self.links:
            adj[e.a.position].add(e.b.position); adj[e.b.position].add(e.a.position)
        pending=set(adj); result=[]
        while pending:
            root=min(pending); stack=[root]; found={root}; pending.remove(root)
            while stack:
                for q in adj[stack.pop()]:
                    if q in pending: pending.remove(q); found.add(q); stack.append(q)
            result.append(tuple(sorted(found)))
        return tuple(result)
    def embed(self,new_axes,extra=None):
        if type(new_axes) is not int or not self.axes<=new_axes<=MAX_AXES: raise ValueError("embedding dimension")
        extra=tuple(extra) if extra is not None else (1,)*(new_axes-self.axes)
        if len(extra)!=new_axes-self.axes or any(type(x) is not int for x in extra): raise ValueError("extra coordinates")
        def ep(e):return Endpoint(e.position+extra,e.vertex)
        return PolygonGrid(new_axes,tuple(Node(n.position+extra,n.sides,n.witness) for n in self.nodes),tuple(Link(ep(e.a),ep(e.b),e.kind) for e in self.links))
    def project_positions(self,axes):
        """Display only: projected positions may collide; original IDs retained."""
        axes=tuple(axes)
        if not axes or len(set(axes))!=len(axes) or any(type(i) is not int or not 0<=i<self.axes for i in axes): raise ValueError("projection axes")
        return tuple((n.position,tuple(n.position[i] for i in axes)) for n in self.nodes)

def _z(n):return pack("Z",n)
def _uz(n):return unpack(n,"Z")
def _pos(p):return [_z(x) for x in p]
def _ep(e):return {"position":_pos(e.position),"vertex":word(e.vertex)}
def _uep(o):return Endpoint(tuple(_uz(x) for x in o["position"]),unword(o["vertex"]))
def encode(g):
    return json.dumps({"profile":PROFILE,"dimension":_z(g.axes),"topology":"integer-lattice-no-wrap",
        "ports":"positive-bijective-ordinals","nodes":[{"position":_pos(n.position),"sides":_z(n.sides),"witness_digest":n.witness or "unbound"} for n in g.nodes],
        "links":[{"a":_ep(e.a),"b":_ep(e.b),"kind":e.kind} for e in g.links]},sort_keys=True,separators=(",",":"),ensure_ascii=True).encode("ascii")
def decode(raw):
    if type(raw) is not bytes or len(raw)>32_000_000: raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE: raise ValueError("profile")
        g=PolygonGrid(_uz(o["dimension"]),tuple(Node(tuple(_uz(x) for x in n["position"]),_uz(n["sides"]),"" if n["witness_digest"]=="unbound" else n["witness_digest"]) for n in o["nodes"]),
          tuple(Link(_uep(e["a"]),_uep(e["b"]),e["kind"]) for e in o["links"]))
        if encode(g)!=raw: raise ValueError("noncanonical grid")
        return g
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid grid") from e
def signature(g):return hashlib.sha256(encode(g)).hexdigest()
