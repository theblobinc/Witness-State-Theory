"""Polygonal witness complexes. No sphere, radius, or enclosing surface.
The exact support determines each polygon; displayed positions are layout only.
Coordinates and dimension/basis labels, not positions, carry state information.
"""
from itertools import combinations
from math import prod
from .core import pauli_coordinates,from_pauli,dims_checked
from .qudit import coordinates,reconstruct,support

def _support_polygons(dims,c):
    n=len(dims); layers=[]; incidence=[]
    for k in range(1,n+1):
        for s in combinations(range(n),k):
            terms=[(key,v) for key,v in c.items() if support(key)==s]
            m=len(terms); expected=prod(dims[i]**2-1 for i in s)
            if m!=expected: raise ValueError("incomplete polygon")
            # Moment curve: strictly convex finite planar polygon, no trig.
            # Integer homogeneous layout; arbitrary embedding dimension >= 2.
            vertices=[{"term":list(key),"value":v,"xy":[j,j*j]} for j,(key,v) in enumerate(terms)]
            layers.append({"support":list(s),"support_order":k,"vertices":vertices,
                           "edges":[[j,(j+1)%m] for j in range(m)]})
            for i in s:
                if k>1: incidence.append({"subset":[x for x in s if x!=i],"superset":list(s)})
    return layers,incidence

def polygon_complex(rho,dims):
    dims=dims_checked(dims); c=coordinates(rho,dims)
    layers,incidence=_support_polygons(dims,c)
    return {"profile":"WSQIT-polygon-qudit-v2","dims":list(dims),
            "reference":{"term":["I"]*len(dims),"value":c[("I",)*len(dims)]},
            "layers":layers,"incidence":incidence,
            "projection":"planar integer moment curve per support; edges layout only; incidence subset relations"}

def witness_geometry(rho,n):
    c=pauli_coordinates(rho,n); dims=(2,)*n
    layers,incidence=_support_polygons(dims,{tuple(k):v for k,v in c.items()})
    return {"profile":"WSQIT-polygon-pauli-v2","qubits":n,"dims":list(dims),
            "coordinates":c,"reference":{"term":["I"]*n,"value":c["I"*n]},
            "layers":layers,"incidence":incidence,
            "projection":"planar integer moment curve per support; edges layout only; incidence subset relations"}

def decode_polygon(record):
    """Validate complete canonical structural record; numerical inverse only."""
    dims=dims_checked(record["dims"]); profile=record["profile"]
    c={tuple(record["reference"]["term"]):record["reference"]["value"]}
    for layer in record["layers"]:
        for v in layer["vertices"]:
            key=tuple(v["term"])
            if key in c: raise ValueError("duplicate term")
            c[key]=v["value"]
    import math
    if any(type(v) not in (int,float) or not math.isfinite(v) for v in c.values()): raise ValueError("invalid real coordinate")
    if profile=="WSQIT-polygon-qudit-v2":
        from .qudit import local_basis
        from itertools import product
        keys=list(product(*([x[0] for x in local_basis(d)] for d in dims)))
        if set(c)!=set(keys): raise ValueError("invalid coordinate labels")
        c={key:c[key] for key in keys}
        rho=reconstruct(c,dims)
    elif profile=="WSQIT-polygon-pauli-v2":
        from itertools import product
        if any(d!=2 for d in dims) or record["qubits"]!=len(dims): raise ValueError("qubit dimensions")
        keys=list(product("IXYZ",repeat=len(dims)))
        if set(c)!=set(keys): raise ValueError("invalid Pauli labels")
        c={key:c[key] for key in keys}
        flat={"".join(k):v for k,v in c.items()}
        if record["coordinates"]!=flat: raise ValueError("inconsistent coordinate copy")
        rho=from_pauli(flat,len(dims))
    else: raise ValueError("unsupported profile")
    layers,incidence=_support_polygons(dims,c)
    if record["reference"]["term"]!=["I"]*len(dims) or record["layers"]!=layers or record["incidence"]!=incidence: raise ValueError("noncanonical layout")
    return rho
