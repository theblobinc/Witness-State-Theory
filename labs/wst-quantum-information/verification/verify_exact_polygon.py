import json,sympy as s
from wsqit.exact_polygon import *
cases=[((2,),s.Matrix([[s.Rational(1,2),s.I/2],[-s.I/2,s.Rational(1,2)]])),
       ((3,),s.diag(s.Rational(1,6),s.Rational(1,3),s.Rational(1,2))),
       ((2,3),s.ones(6)/6)]
for phase in [1,-1]:
    v=s.Matrix([1,0,0,phase]); cases.append(((2,2),v*v.H/2))
for dims,r in cases:
    raw=encode_exact_polygon(r,dims)
    assert decode_exact_polygon(raw)==(r,dims)
    assert from_matrix_wire(to_matrix_wire(raw))==raw
    o=json.loads(raw); assert o["reference"]["value"]==[1,1]
    o["layers"][0]["vertices"][0]["value"]=[0,2]
    bad=json.dumps(o,sort_keys=True,separators=(",",":")).encode()
    for b in [bad,raw+b" "]:
        try: decode_exact_polygon(b)
        except ValueError: pass
        else: raise AssertionError("noncanonical")
for r in [s.diag(2,-1),s.Matrix([[.5,0],[0,.5]])]:
    try: encode_exact_polygon(r,(2,))
    except ValueError: pass
    else: raise AssertionError("invalid density")
print("5 exact density polygon inverses, matrix-wire bridges, invalid density and noncanonical rejection")
