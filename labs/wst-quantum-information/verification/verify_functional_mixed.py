import sympy as s
from wsqit.functional_witness import t,FunctionalWitness
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_mixed import *
from wsqit.functional_mixed_wire import encode,decode,measurement_history,verify_history,signature
import json
p=s.S.Zero
# Valid locally, not globally; reject odd sign or negative even leading term.
for e,expected in [(t*t,True),(-t*t,False),(t,False),(1-t*t,True),(s.S.Zero,True),(1/t**2,False)]:
    assert nonnegative_germ(FunctionalWitness(e,p))==expected
rho=FunctionalMixed.from_density(s.diag(1-t*t,t*t),(2,),p)
assert rho.evaluate()==s.diag(1,0)
assert encode(decode(encode(rho)))==encode(rho)
for bad in [s.diag(1+t*t,-t*t),s.diag(1-t,t)]:
    try: FunctionalMixed.from_density(bad,(2,),p)
    except ValueError:pass
    else:raise AssertionError("invalid PSD germ")
# Reference-impossible outcome may have a well-defined punctured conditional family.
a,b=projective_measure(rho,s.diag(0,1))
assert a.status=="punctured-conditional" and a.probability.zero_type().order==2
assert a.at_reference() is None and a.state.evaluate()==s.diag(0,1)
assert b.status=="regular-conditional" and b.at_reference()==s.diag(1,0)
c,_=projective_measure(FunctionalMixed.from_density(s.diag(1,0),(2,),p),s.diag(0,1))
assert c.status=="identically-impossible" and c.state is None
raw=measurement_history(rho,s.diag(0,1))
assert verify_history(raw) and len(signature(raw))==64
o=json.loads(raw); o["branches"][0]["conditional_scope"]="regular-conditional"
try:verify_history(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
except ValueError:pass
else:raise AssertionError("forged measurement scope")
# Nonadjacent subsystem reduction is a direct coordinate restriction.
a=(1-t*t)/(1+t*t); b=2*s.I*t/(1+t*t)
f=FunctionalPolygon.from_ket([a,0,0,b],(2,2),p)
m=FunctionalMixed.from_pure(f).marginal((0,))
assert m.reconstruct()==s.diag(s.cancel(a*a),s.cancel(b*s.conjugate(b)))
assert m.coordinates[("D1",)].expr!=1 and m.evaluate()==s.diag(1,0)
assert encode(decode(encode(m)))==encode(m)
# Dephasing channel retains the density family but destroys its off-diagonal functions.
f=FunctionalMixed.from_pure(FunctionalPolygon.from_ket([a,b],(2,),p))
q=f.channel([s.diag(1,0),s.diag(0,1)])
assert q.reconstruct()==m.reconstruct()
assert q.coordinates[("A0:1",)].zero_type().kind=="identically-vanishing"
assert f.coordinates[("A0:1",)].zero_type().order==1
try:f.channel([s.eye(2)/2])
except ValueError:pass
else:raise AssertionError("invalid channel")
print("local PSD sign checks, mixed roundtrips, rare-event vs impossible branches, replayed measurement history, direct reduction and channel-induced type change")
