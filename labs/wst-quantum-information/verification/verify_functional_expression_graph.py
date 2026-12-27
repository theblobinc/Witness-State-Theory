import json
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.functional_expression_graph import record,verify,results,MAX_DEPTH
from wsqit.edge_witness import _raw
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid graph accepted")
a=FunctionalWitness(t,0)
b=FunctionalWitness(-t,0)
named=FunctionalWitness(t,0,(("factor",t,1),))
sources=[("a",a),("a_copy",a),("b",b),("named",named)]
steps=[("prod","mul",("a","a")),("prod_copy","mul",("a_copy","a_copy")),
       ("cancel","add",("a","b")),("cancel_copy","add",("a_copy","b")),
       ("ordered","add",("b","a")),("negated","neg",("a",)),
       ("result","add",("prod","prod_copy"))]
raw=record(sources,steps,("result","cancel","ordered","negated"))
assert verify(raw)
o=json.loads(raw);refs={r["id"]:r for r in o["occurrences"]}
assert refs["a"]["node"]==refs["a_copy"]["node"]
assert refs["a"]["node"]!=refs["named"]["node"]
assert refs["prod"]["node"]==refs["prod_copy"]["node"]
assert refs["prod"]["parents"]!=refs["prod_copy"]["parents"]
assert refs["cancel"]["node"]==refs["cancel_copy"]["node"]!=refs["ordered"]["node"]
w=results(raw)
assert w["result"].expr==2*t*t and w["cancel"].zero_type().kind=="identically-vanishing"
assert w["ordered"]==w["cancel"] and w["negated"]==b
assert len(o["nodes"])==8 and len(o["occurrences"])==11
for mutation in ("value","parent","node","orphan","order"):
    q=json.loads(raw)
    if mutation=="value":q["nodes"][0]["value"]={"forged":True}
    elif mutation=="parent":q["occurrences"][-1]["parents"][0]="missing"
    elif mutation=="node":q["nodes"][0]["id"]="f"*64
    elif mutation=="orphan":q["nodes"].append(dict(q["nodes"][0],id="f"*64))
    else:q["occurrences"][-1],q["occurrences"][0]=q["occurrences"][0],q["occurrences"][-1]
    reject(lambda:verify(_raw(q)))
reject(lambda:record([("a",a),("b",FunctionalWitness(t,1))],[],["a"]))
reject(lambda:record([("a",a)],[("a","neg",("a",))],["a"]))
reject(lambda:record([("a",a)],[("b","mul",("b","a"))],["b"]))
reject(lambda:record([("a",a)],[("n"+str(i),"neg",("a" if i==1 else "n"+str(i-1),)) for i in range(1,MAX_DEPTH+1)],["n"+str(MAX_DEPTH)]))
x,y=parameters(2)
m=MultivariateWitness(x+y,(0,0));n=MultivariateWitness(x-y,(0,0))
q=record([("m",m),("n",n)],[("p","mul",("m","n"))],["p"])
assert verify(q) and results(q)["p"].expr.expand()==x*x-y*y
print("11 occurrence records, 8 shared nodes; exact ordered arithmetic, attribution, domain checks, multivariate parity, depth and tamper rejection")
