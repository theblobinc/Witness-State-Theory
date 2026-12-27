"""Generate a core Lean arithmetic certificate from exact integral period rows."""
import json
from pathlib import Path
import numpy as np
from shioda_surface import lattice
from cone_integrality_audit import pham_relations
from divisor_equation_target import row

def l(xs):
    return "["+", ".join(str(int(x)) for x in xs)+"]"
def block(name, cols, target):
    # Already weighted summands; no native_decide, no external oracle.
    return f"def {name} : List (List Int) := [\n  "+",\n  ".join(l(c) for c in cols)+f"\n]\n"+"theorem "+name+"_check : "+name+".map (fun xs => xs.foldl (· + ·) 0) = "+l(target)+" := by decide\n"
def run(shift,relation):
    d=lattice()[0][53];w=np.array(shift["periods"])
    terms=[t["coefficient"]*row(t) for t in shift["terms"]]
    triples=[t["coefficient"]*row(t) for t in relation["terms"]]
    text="""import Lean

/-! Generated finite arithmetic certificate. Period-to-cohomology, divisor
class existence, Riemann–Roch and geometric correspondence are separate
obligations. Kernel reduction requested with decide, not native_decide.
Compilation receipt required before marking qualified. -/
namespace WST.Hodge.DivisorData
set_option maxRecDepth 100000
set_option maxHeartbeats 0

"""
    text+="def dPeriods : List Int := "+l(d)+"\ndef shiftedPeriods : List Int := "+l(w)+"\n"
    for i in range(6):
        sl=slice(36*i,36*(i+1))
        text+=block(f"shiftBlock{i}",np.vstack([d,*terms]).T[sl],w[sl])
        text+=block(f"tripleBlock{i}",np.vstack(triples).T[sl],3*d[sl])
    for i,r in enumerate(np.array_split(pham_relations(),6)):
        inds=[np.flatnonzero(a) for a in r]
        text+=f"def relations{i} : List (List Nat) := [\n  "+",\n  ".join(l(c) for c in inds)+"\n]\n"
        for n in ("dPeriods","shiftedPeriods"):
            text+=f"theorem {n}_rel{i} : relations{i}.all (fun xs => xs.foldl (fun s j => s + {n}.getD j 0) 0 == 0) = true := by decide\n"
    deg=[t["coefficient"]*t["degree"] for t in shift["terms"]]
    text+="theorem shifted_degree : ("+l(deg)+" : List Int).foldl (· + ·) 0 - 6 = 6 := by decide\n"
    text+="theorem rr_numerics : (2 : Int) * 2 = 2 * 11 + (-6) - 2 * 6 := by decide\n"
    text+="theorem genus_numerics : (2 : Int) * (4 - 1) = (-6) + 2 * 6 := by decide\n"
    text+="theorem effective_disjunction (a b c : Nat) (h : a + b = 2 + c) : 0 < a ∨ 0 < b := by omega\n"
    text+="theorem cone_norm : (-5 : Int) * (-234) = 1170 := by decide\n"
    for i in range(6):
        for n in (f"shiftBlock{i}_check",f"tripleBlock{i}_check",f"dPeriods_rel{i}",f"shiftedPeriods_rel{i}"):text+="#print axioms "+n+"\n"
    text+="#print axioms shifted_degree\n#print axioms rr_numerics\n#print axioms genus_numerics\n#print axioms effective_disjunction\n#print axioms cone_norm\nend WST.Hodge.DivisorData\n"
    return text
if __name__=="__main__":
    w=Path(__file__).resolve().parents[1]
    read=lambda n:json.loads((w/"witnesses"/n).read_bytes())
    (w/"lean/HodgeDivisorData.lean").write_text(run(read("divisor-small-shift.json"),read("divisor-compact-relation.json")))
