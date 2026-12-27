"""Generate kernel-decidable finite closure certificate (not geometry)."""
from pathlib import Path
import json
from divisor_line_components import solution_dim
def lean_source(w,target):
    eq=w['line_equations']
    neighbors=[[j for j in range(108) if i!=j and solution_dim(eq[i]+eq[j])==1] for i in range(108)]
    def ls(x):
        if isinstance(x,list):return '['+', '.join(map(ls,x))+']'
        return str(x)
    s='''import Init
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000
namespace WST.Hodge.LineComponentData
-- Data checks only. The geometric line incidence and target intersection
-- identification are independent input obligations.
def neighbors : List (List Nat) := '''+ls(neighbors)+'''
def targetPlus : List Nat := '''+ls([t['intersection_plus'] for t in target['intersection_controls'] if t['kind']=='line'])+'''
def targetMinus : List Nat := '''+ls([t['intersection_minus'] for t in target['intersection_controls'] if t['kind']=='line'])+'''
def forceStep (e : List Nat) (a b : List Nat) : Bool :=
  a.all (fun i => b.contains i) &&
  b.all (fun j => decide (j < 108) && (a.contains j ||
    decide ((a.filter (fun i => (neighbors.getD j []).contains i)).length > e.getD j 99)))
def chainOK (e : List Nat) : List (List Nat) → Bool
  | [] => false
  | [a] => decide (a.length > 5) || a.any (fun j => e.getD j 99 == 2)
  | a :: b :: rest => forceStep e a b && chainOK e (b :: rest)
def distinct (a : List Nat) : Bool :=
  a.length == a.eraseDups.length
def valid (e : List Nat) (j : Nat) (c : List (List Nat)) : Bool :=
  c.head? == some [j] && c.all distinct && chainOK e c
'''
    # all admissible starts enumerated explicitly, and validated in blocks.
    prints=[]
    for sign in ('plus','minus'):
        cap=sign.capitalize(); rows=w['results'][sign]['initial_closures']
        s+=f'def starts{cap} : List Nat := '+ls([x['line'] for x in rows])+'\n'
        n=f'coverage{cap}';s+=f'theorem {n} : starts{cap} = (List.range 108).filter (fun j => decide (target{cap}.getD j 99 ≤ 1)) := by decide\n';prints.append(n)
        for i in range(0,len(rows),8):
            block=rows[i:i+8];n=f'{sign}Block{i//8}'
            terms=', '.join(f'({x["line"]}, {ls(x["forced_chain"])})' for x in block)
            s+=f'def {n} : List (Nat × List (List Nat)) := [{terms}]\n'
            t=n+'_check';s+=f'theorem {t} : {n}.all (fun x => valid target{cap} x.1 x.2) = true := by decide\n';prints.append(t)
        n=f'blocks{cap}'; pieces=' ++ '.join(f'{sign}Block{i//8}' for i in range(0,len(rows),8))
        s+=f'theorem {n} : ({pieces}).map Prod.fst = starts{cap} := by decide\n';prints.append(n)
    s+='\n'.join('#print axioms '+t for t in prints)+'\nend WST.Hodge.LineComponentData\n'
    return s
if __name__=='__main__':
    import sys
    w,t=(json.loads(Path(x).read_bytes()) for x in sys.argv[1:3])
    Path(sys.argv[3]).write_text(lean_source(w,t))
