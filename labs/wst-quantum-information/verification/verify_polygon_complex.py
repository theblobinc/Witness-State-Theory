import copy,json
from math import prod
import numpy as np
from wsqit.core import pure
from wsqit.geometry import polygon_complex,decode_polygon,witness_geometry
from wsqit.qudit import local_basis,coordinates,reconstruct
rng=np.random.default_rng(20261212)
for d in [2,3,4,5]:
    b=local_basis(d)
    assert len(b)==d*d
    for i,(_,a,norm) in enumerate(b):
        for j,(_,c,_) in enumerate(b):
            assert np.trace(a@c)==(norm if i==j else 0)
for dims in [(2,),(3,),(4,),(2,3),(3,3),(2,2,2),(2,3,2)]:
    d=prod(dims)
    a=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
    rho=a@a.conj().T; rho/=np.trace(rho)
    g=polygon_complex(rho,dims)
    assert len(g["layers"])==2**len(dims)-1
    assert sum(len(p["vertices"]) for p in g["layers"])==d*d-1
    assert np.allclose(decode_polygon(json.loads(json.dumps(g))),rho,atol=1e-12)
    assert np.allclose(reconstruct(coordinates(rho,dims),dims),rho,atol=1e-12)
    for p in g["layers"]:
        m=len(p["vertices"]); assert m==prod(dims[i]**2-1 for i in p["support"])
        assert p["edges"]==[[j,(j+1)%m] for j in range(m)]
        assert all(v["xy"]==[j,j*j] for j,v in enumerate(p["vertices"]))
    for mutation in ["missing","duplicate","edge","support","incidence"]:
        bad=copy.deepcopy(g)
        if mutation=="missing": bad["layers"][0]["vertices"].pop()
        if mutation=="duplicate": bad["layers"][0]["vertices"].append(bad["layers"][0]["vertices"][0])
        if mutation=="edge": bad["layers"][0]["edges"][0]=[0,0]
        if mutation=="support": bad["layers"][0]["support"]=[]
        if mutation=="incidence": bad["incidence"].append({"subset":[],"superset":[0]})
        try: decode_polygon(bad)
        except ValueError: pass
        else: raise AssertionError(mutation)
for n in [1,2,3]:
    v=rng.normal(size=2**n)+1j*rng.normal(size=2**n); rho=pure(v/np.linalg.norm(v))
    assert np.allclose(decode_polygon(witness_geometry(rho,n)),rho,atol=1e-12)
print("7 heterogeneous dimensions, 3 Pauli profiles, basis Gram checks and 35 malformed polygon rejections")
