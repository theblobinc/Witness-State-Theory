"""Cardinality-minimal channel selection for exact inverse assembly gains.

Candidate directed hops and all local retention variables are fixed in scope.
Enumerate smaller supports using restricted rational linear systems, then
independently realize the chosen support with the forward design evaluator.
"""
from itertools import combinations
from math import comb
import sympy as s
from .weighted_assembly_design import design
from .multivariate_wire import _uq
from .wst_scalar import pack

MAX_CANDIDATES=16
MAX_SUBSETS=4096

def sparse_design(net,ports,hops,degree=1,actions=(),fixed=(),conserved=(),
                  rounds=2,max_subsets=MAX_SUBSETS):
    if type(hops) is not tuple or len(hops)>MAX_CANDIDATES:
        raise ValueError("candidate bound")
    if type(max_subsets) is not int or not 1<=max_subsets<=MAX_SUBSETS:
        raise ValueError("subset budget")
    # Construct the full equality system once. It also provides a feasible
    # incumbent if any rational gain assignment exists.
    full=design(net,ports,hops,degree,actions,fixed,conserved,rounds=0)
    hops=tuple(sorted(hops));p=len(ports);k=p+len(hops)
    A=s.Matrix([[_uq(v) for v in row] for row in full["equations"]]) if full["equations"] else s.zeros(0,k)
    b=s.Matrix([_uq(v) for v in full["rhs"]]) if full["rhs"] else s.zeros(0,1)
    def typed(v):return None if v is None else pack("Z",v)
    record={"profile":"wsqit-minimum-channel-support/v1",
            "objective":"number-of-nonzero-candidate-directed-hop-gains",
            "candidate_hops":hops,"full_system":full,
            "subset_budget":typed(max_subsets),"subsets_tested":typed(0),
            "levels":[],"lower_bound":None,"upper_bound":None,
            "selected_hops":None,"realized":None,"status":"infeasible"}
    if full["infeasible"]:return record
    incumbent=tuple(i for i in range(len(hops)) if _uq(full["solution"][p+i])!=0)
    upper=len(incumbent);lower=0;tested=0;done=False;levels=[]
    for size in range(upper):
        count=0;found=False
        for subset in combinations(range(len(hops)),size):
            if tested>=max_subsets:break
            cols=list(range(p))+[p+i for i in subset]
            B=A[:,cols]
            R,piv=B.row_join(b).rref()
            tested+=1;count+=1
            if len(cols) not in piv:
                u=s.zeros(len(cols),1)
                for row,col in enumerate(piv):u[col]=R[row,len(cols)]
                if B*u!=b:raise ArithmeticError("restricted feasible residual")
                incumbent=tuple(i for j,i in enumerate(subset) if u[p+j]!=0)
                if len(incumbent)!=size:
                    raise ArithmeticError("smaller support contradicted completed search")
                upper=size;lower=size;found=True;done=True;break
        levels.append({"support_size":typed(size),"tested":typed(count),
                       "total":typed(comb(len(hops),size)),
                       "complete_infeasible":not found and count==comb(len(hops),size),
                       "feasible_found":found})
        if found:break
        if count==comb(len(hops),size):lower=size+1
        else:break
    if lower==upper:done=True
    chosen=tuple(hops[i] for i in incumbent)
    realized=design(net,ports,chosen,degree,actions,fixed,conserved,rounds)
    if realized["infeasible"]:raise ArithmeticError("incumbent realization failed")
    used=tuple(h for i,h in enumerate(chosen) if _uq(realized["solution"][p+i])!=0)
    if used!=chosen:raise ArithmeticError("incumbent support mismatch")
    record.update(status="optimal" if done else "budget-exhausted",
                  subsets_tested=typed(tested),levels=levels,
                  lower_bound=typed(lower),upper_bound=typed(upper),
                  selected_hops=chosen,realized=realized)
    return record
