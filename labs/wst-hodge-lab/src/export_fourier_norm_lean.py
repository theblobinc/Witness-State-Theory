"""Export small exact norm arithmetic table and frequency index codes.

Binding by source hash is metadata; this verifies coefficient arithmetic
and code bounds, not that the values are the periods of the cycles.
"""
from pathlib import Path
import hashlib,json
def generate(w):
    raw=Path(w).read_bytes();r=json.loads(raw)
    char=r["character_witnesses"]
    table=sorted(set((*x["coefficient"],x["norm_2_exponent"],x["norm_3_exponent"]) for x in char))
    if len(char)!=1751 or len(table)!=69:raise ValueError("table shape")
    idx={v:i for i,v in enumerate(table)}
    codes=[idx[(*x["coefficient"],x["norm_2_exponent"],x["norm_3_exponent"])] for x in char]
    if any(a*a+a*b+b*b!=2**u*3**v or u>10 or v>8 for a,b,u,v in table):
        raise ValueError("bad norm")
    entries=",\n  ".join(f"⟨{a}, {b}, {u}, {v}⟩" for a,b,u,v in table)
    lines=[", ".join(str(x) for x in codes[k:k+32]) for k in range(0,len(codes),32)]
    code=",\n  ".join(lines)
    return f"""import Mathlib

/-! Generated exact norm arithmetic; this file only checks the supplied
coefficient table and its frequency-index coverage. It is not a
kernel proof of the source geometric period/Fourier data. -/
namespace WST.Hodge.FourierNormData
set_option maxRecDepth 30000
set_option maxHeartbeats 0

def sourceSHA : String := "{hashlib.sha256(raw).hexdigest()}"
structure NormEntry where
  a : ℤ
  b : ℤ
  r : ℕ
  s : ℕ

def table : List NormEntry := [
  {entries}]

def codes : List Nat := [
  {code}]

def valid (e : NormEntry) : Bool :=
  decide (e.a*e.a+e.a*e.b+e.b*e.b = (2:ℤ)^e.r*3^e.s ∧ e.r≤10 ∧ e.s≤8)

theorem table_arithmetic : table.all valid = true := by decide
theorem table_count : table.length = 69 := by decide
theorem code_count : codes.length = 1751 := by decide
theorem code_bounds : codes.all (fun k => k < 69) = true := by decide
theorem uniform_multiplier : (2:ℤ)^10*3^8 = 6718464 := by decide

#print axioms table_arithmetic
#print axioms table_count
#print axioms code_count
#print axioms code_bounds
#print axioms uniform_multiplier
end WST.Hodge.FourierNormData
""".replace("fun k => k < 69","fun k => decide (k < 69)")
if __name__=="__main__":
    import sys
    Path(sys.argv[2]).write_text(generate(sys.argv[1]))
