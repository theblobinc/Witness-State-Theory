import json,numpy as np
from wsqit.core import pure
from wsqit.geometry import witness_geometry
for sign in [1,-1]:
    g=witness_geometry(pure(np.array([1,0,0,sign])/np.sqrt(2)),2)
    print(json.dumps({"bell_sign":sign,"geometry":g},sort_keys=True))
