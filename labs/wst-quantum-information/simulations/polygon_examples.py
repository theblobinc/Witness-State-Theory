"""Export actual polygon records for Bell states and a mixed qutrit."""
import json
from pathlib import Path
import numpy as np
from wsqit.core import pure
from wsqit.geometry import polygon_complex
def main():
    cases={"bell-plus":(pure(np.array([1,0,0,1])/np.sqrt(2)),(2,2)),
           "bell-minus":(pure(np.array([1,0,0,-1])/np.sqrt(2)),(2,2)),
           "qutrit":(np.diag([.2,.3,.5]),(3,)),
           "qubit-qutrit":(np.ones((6,6))/6,(2,3))}
    out=Path("geometry/examples"); out.mkdir(exist_ok=True)
    for name,(rho,dims) in cases.items():
        record=polygon_complex(rho,dims)
        (out/(name+".json")).write_text(json.dumps(record,indent=2,sort_keys=True)+"\n")
        print(name,len(record["layers"]),sum(len(p["vertices"]) for p in record["layers"]))
if __name__=="__main__": main()
