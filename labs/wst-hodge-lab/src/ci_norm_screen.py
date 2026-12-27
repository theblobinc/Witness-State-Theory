"""Necessary norm screen for isolated complete-intersection targets."""
from itertools import combinations_with_replacement
from fractions import Fraction
from math import prod
import json
def screen():
    rows=[]
    for a,b,c in combinations_with_replacement(range(1,6),3):
        degree=a*b*c
        norm=Fraction(degree*(36-6*(a+b+c)+a*b+a*c+b*c))-Fraction(degree**2,6)
        rows.append({"degrees":[a,b,c],"degree":degree,"primitive_square":str(norm)})
    return {"degree_triples":len(rows),"matches":{str(x):[r for r in rows if r["primitive_square"]==str(x)] for x in (82,630,9610)},"scope":"single regular complete intersections of three degrees 1..5 in P5 contained in the degree-six fourfold, primitive projection only; not a screen of combinations or general cycles","rows":rows}
if __name__=="__main__":print(json.dumps(screen(),indent=2))
