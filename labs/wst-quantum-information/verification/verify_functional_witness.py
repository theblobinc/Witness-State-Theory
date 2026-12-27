import sympy as s
from wsqit.functional_witness import *
p=s.S.Zero
cases=[(t,1,1),(-t,1,-1),(t*t,2,1),(s.I*t**3,3,s.I),(1/t,-1,1),(t/(1+t),1,1)]
for expr,n,c in cases:
    w=FunctionalWitness(expr,p); z=w.zero_type()
    assert (z.order,z.lead)==(n,c)
    if n>0: assert w.collapse()==0
    else:
        try:w.collapse()
        except ValueError:pass
        else:raise AssertionError("pole collapsed")
assert FunctionalWitness(0,p).zero_type().kind=="identically-vanishing"
a=FunctionalWitness(t+t*t,p); b=FunctionalWitness(-t+t*t,p)
assert a.add(b).zero_type()==ZeroType("finite-vanishing",2,2)
assert a.add(FunctionalWitness(-t-t*t,p)).zero_type().kind=="identically-vanishing"
f=FunctionalWitness(t*t/(1+t),p,(("channel-A",t,2),("propagator",1+t,-1)))
assert f.zero_type().attribution==(("channel-A",2),("propagator",0))
try:FunctionalWitness(t,p,(("forged",t*t,1),))
except ValueError:pass
else:raise AssertionError("forged factors")
# Exact normalized real-parameter qubit family, with phase.
v=s.Matrix([(1-t*t)/(1+t*t),2*s.I*t/(1+t*t)])
rho=density_family(v,(2,),p)
amp=amplitude(v,[0,1],p)
assert amp.zero_type()==ZeroType("finite-vanishing",1,2*s.I)
assert amp.born_weight().zero_type()==ZeroType("finite-vanishing",2,4)
assert rho.subs(t,p)==s.diag(1,0)
assert s.cancel(s.trace(rho))==1
assert operator_zero_type([[0,1],[0,0]])["index"]==2
assert operator_zero_type([[0,0],[0,0]])["kind"]=="identically-vanishing-operator"
assert len(operator_zero_type([[1,0],[0,0]])["kernel"])==1
print("exact rational-complex zero types, phase, cancellation, factor attribution, normalized qubit germ, Born order and operator distinctions")
