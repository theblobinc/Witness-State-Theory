"""Independently compare the actual 54 curve-cone residues with 3*T(D)."""
from pathlib import Path
import json
import numpy as np
import cycle_certificates as cc
from vanishing_periods import ROOTS
from orbit_saturation import Orbit,DEGREES,sha
from shioda_surface import lattice
from shioda_controls import image_with_line,permute_period
from surface_curves import periods
from cone_completion import cone

def run(basis,relation):
    o=Orbit(basis);v=lattice()[0][53];total=np.zeros(7776,dtype=np.int64)
    plane=0;controls=[]
    for i,t in enumerate(relation["terms"]):
        k=t["kind"];p=tuple(t["permutation"]);shift=tuple(t["shift"])
        # Geometric coordinate translation, applied directly to determinant coefficients.
        poly=image_with_line(k,p)
        poly={e:cc.fm(c,ROOTS[-sum((e[j]+1)*shift[j] for j in range(3))%6]) for e,c in poly.items()}
        key="explicit-cone-"+str(i);o.polys[key]=poly;DEGREES[key]=1 if k=="line" else 6
        direct,pl=o.base(key,tuple(range(6)))
        surface=permute_period(periods(k),p).reshape((6,)*3)
        surface=np.roll(surface,shift,axis=(0,1,2)).ravel()
        if not np.array_equal(direct,cone(surface).ravel()):raise ValueError("direct comparison "+str(i))
        c=t["coefficient"]*t["sign"];total+=c*direct;plane+=c*int(pl[0])
        controls.append({"term":i,"period_sha256":sha(direct),"plane_pairing":int(pl[0])})
    # Cone of h is h^2: vanishing periods zero, degree-one plane pairing one.
    plane+=relation["hyperplane_coefficient"]
    den=relation["multiplier"]
    if not np.array_equal(total,den*cone(v).ravel()) or plane%den:raise ValueError("final comparison")
    return {"schema":"wst-hodge-direct-cone-relation/v1","term_controls":controls,"direct_comparisons":len(controls),"all_translates_per_control":7776,"numerator_period_sha256":sha(total),"cone_period_sha256":sha(total//den),"numerator_plane_pairing":plane,"cone_plane_pairing":plane//den,"exact_threefold_comparison":True}

if __name__=="__main__":
    import sys
    r=run(*[json.loads(Path(p).read_bytes()) for p in sys.argv[1:3]])
    Path(sys.argv[3]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n");print({k:v for k,v in r.items() if k!="term_controls"},flush=True)
