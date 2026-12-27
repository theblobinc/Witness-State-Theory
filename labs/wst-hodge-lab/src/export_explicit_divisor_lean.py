"""Kernel-replay polynomial coefficient identities using Init only.
The coefficient ring has mu^4=mu^2-1, c^3=2; no determinant/Betti theorem
is asserted. The smoothness identity is a modular polynomial unit check.
"""
import json
from itertools import product
from pathlib import Path

def ls(x):
    if isinstance(x,list):return '['+', '.join(ls(y) for y in x)+']'
    return str(x)
def tup_terms(poly):
    return '['+', '.join(f'({ls(t["exponents"])}, {i}, {v})' for t in poly for i,v in enumerate(t["coefficient"]) if v)+']'
def source(w,t,smooth):
    plus=next(x for x in w['matching_equations'] if x['period_matches']==['plus'])
    s='''import Init
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace WST.Hodge.ExplicitDivisorData

abbrev Term := List Nat × Nat × Int
def muPow : List (List Int) :=
  [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1],[-1,0,1,0],[0,-1,0,1],[-1,0,0,0]]
def mulCoeff (i j k : Nat) : Int :=
  let d := i/4+j/4
  if d%3 == k/4 then
    (if d ≥ 3 then 2 else 1) * (muPow.getD (i%4+j%4) []).getD (k%4) 0
  else 0
def expAdd (a b : List Nat) : List Nat := List.zipWith (·+·) a b
def pairCoeff (a b : Term) (e : List Nat) (k : Nat) : Int :=
  if expAdd a.1 b.1 == e then a.2.2*b.2.2*mulCoeff a.2.1 b.2.1 k else 0
def productCoeff (a b : List Term) (e : List Nat) (k : Nat) : Int :=
  a.foldl (fun z u => z + b.foldl (fun y v => y + pairCoeff u v e k) 0) 0
'''
    for name,key in [('quadric','quadric'),('quartic','quartic_cofactor'),('cubic','cubic'),('opposite','opposite_cubic')]:
        s+=f'def {name} : List Term := {tup_terms(plus[key])}\n'
    s+='''def Fcoeff (e : List Nat) (k : Nat) : Int := if k == 0 && e.contains 6 then 1 else 0
def checkExp (e : List Nat) : Bool :=
  (List.range 12).all (fun k => productCoeff quadric quartic e k +
    productCoeff cubic opposite e k == Fcoeff e k)
'''
    exp=[list(e) for e in product(range(7),repeat=4) if sum(e)==6];names=[]
    for i in range(0,len(exp),7):
        b=f'expBlock{i//7}';s+=f'def {b} : List (List Nat) := {ls(exp[i:i+7])}\n'
        n=b+'_check';s+=f'theorem {n} : {b}.all checkExp = true := by decide\n';names.append(n)
    s+='def allExps : List (List Nat) := '+' ++ '.join(f'expBlock{i}' for i in range(12))+'\n'
    s+='''theorem exponent_coverage :
    allExps = ((List.range 7).flatMap (fun a => (List.range 7).flatMap (fun b =>
      (List.range 7).flatMap (fun c => (List.range 7).map (fun d => [a,b,c,d]))))).filter (fun e => e.sum == 6) := by decide
'''
    names.append('exponent_coverage')
    s+='def targetPeriods : List Int := '+ls(t['periods'])+'\n'
    s+='def curvePeriods : List Int := '+ls(plus['periods'])+'\n'
    s+='''theorem exported_period_agreement : curvePeriods = targetPeriods := by decide
def idx (a b c : Nat) : Nat := a*36+b*6+c
def shiftIndex (j k : Nat) : Nat :=
  let a := j/36
  let b := (j/6)%6
  let c := j%6
  if k == 1 then idx a ((b+3)%6) c else idx a b ((c+3)%6)
theorem stabilizer : (List.range 216).all (fun j =>
    targetPeriods.getD (shiftIndex j 1) 0 == targetPeriods.getD j 0) = true := by decide
theorem exchange : (List.range 216).all (fun j =>
    targetPeriods.getD (shiftIndex j 2) 0 == -(targetPeriods.getD j 0)) = true := by decide
'''
    names+=['exported_period_agreement','stabilizer','exchange']
    # Unit ideal witnesses, direct polynomial multiplication in F109.
    s+='''abbrev FTerm := List Nat × Int
def fCoeff (a b : List FTerm) (e : List Nat) : Int :=
  a.foldl (fun z u => z + b.foldl (fun y v =>
    if expAdd u.1 v.1 == e then y+u.2*v.2 else y) 0) 0
def unitCoeff (gens : List (List FTerm)) (mult : List (List FTerm)) (e : List Nat) : Int :=
  (List.zip gens mult).foldl (fun z p => z+fCoeff p.1 p.2 e) 0
def unitCheck (gens mult : List (List FTerm)) (e : List Nat) : Bool :=
  unitCoeff gens mult e % 109 == (if e == [0,0,0] then 1 else 0)
'''
    def ft(g):return '['+', '.join(f'({ls(e)}, {v})' for e,v in g)+']'
    for ch in smooth['charts']:
        i=ch['chart'];g=ch['generator_terms'];m=[[] for _ in g]
        for j,e,v in ch['unit_identity_terms']:m[j].append((e,v))
        s+=f'def gens{i} : List (List FTerm) := ['+', '.join(ft(y) for y in g)+']\n'
        s+=f'def mult{i} : List (List FTerm) := ['+', '.join(ft(y) for y in m)+']\n'
        D=ch['degree_bound'];exps=[list(e) for e in product(range(D+1),repeat=3) if sum(e)<=D]
        for j in range(0,len(exps),14):
            n=f'chart{i}Block{j//14}'
            s+=f'theorem {n} : ({ls(exps[j:j+14])} : List (List Nat)).all (unitCheck gens{i} mult{i}) = true := by decide\n';names.append(n)
    s+='\n'.join(f'#print axioms {n}' for n in names)+'\nend WST.Hodge.ExplicitDivisorData\n'
    return s
if __name__=='__main__':
    import sys
    w,t,s=(json.loads(Path(f).read_bytes()) for f in sys.argv[1:4]);Path(sys.argv[4]).write_text(source(w,t,s))
