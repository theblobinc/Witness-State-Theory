import time,json,numpy as np
from wsqit.core import pure,pauli_coordinates
for n in range(1,5):
    v=np.ones(2**n)/np.sqrt(2**n); r=pure(v); t=time.perf_counter()
    c=pauli_coordinates(r,n)
    print(json.dumps({"qubits":n,"terms":len(c),"seconds":time.perf_counter()-t}))
