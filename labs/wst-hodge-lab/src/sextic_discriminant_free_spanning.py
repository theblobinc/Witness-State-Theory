"""Combined arithmetic verification without loading a Gram discriminant.

The actual-cycle reconstruction, Pham presentation, Fourier multiplier and
two selected full modular minors are precisely the inputs of the classical
discriminant-free spanning argument. It is not a formal geometric proof.
"""
from pathlib import Path
from hashlib import sha256
import json
import numpy as np
from fermat_sextic_good_primes import run as fourier
from pham_integral_basis import primitive_basis,restrict,sha
from explicit_spanning_replay import reconstruct
from rank_certificate_interpreter import selected,replay

def run(w):
    w=Path(w)
    fraw=(w/"sextic-good-prime-fourier.json").read_bytes()
    f=fourier(w)
    if f!=json.loads(fraw):raise ValueError("Fourier certificate mismatch")
    free,piv,M,cert=primitive_basis()
    braw=(w/"pham-integral-basis.json").read_bytes()
    b=json.loads(braw)
    if cert["expression_sha256"]!=b["expression_sha256"]:raise ValueError("basis mismatch")
    base,full,meta=reconstruct(w)
    a=restrict(full,free,piv,M)
    if sha(a)!=b["full_matrix_sha256"]:raise ValueError("full matrix mismatch")
    # The degree-direction correction is an actual hyperplane-square row
    # with zero primitive periods and pairing 1 against the fixed plane.
    plane=np.zeros(a.shape[1],dtype=np.int64);plane[-1]=1
    if not np.array_equal(a[meta["hyperplane_row"]],plane):raise ValueError("hyperplane-square row")
    rraw=(w/"rank-certificate-interpreter.json").read_bytes()
    r=json.loads(rraw)
    checks={}
    for p in (2,3):
        name=f"explicit_mod{p}";sel=b["rank_replay"][name]
        z=replay(selected(a,sel["rows"],sel["columns"]),p,r["results"][name])
        if z["size"]!=1752 or not z["determinant"]:raise ValueError("rank")
        checks[str(p)]={"rank":z["size"],"determinant":z["determinant"],
                        "terminal_sha256":z["terminal_sha256"]}
    # No read of exact-discriminant.json or pham-unimodular-pairing.json.
    return {"schema":"wst-hodge-sextic-discriminant-free-spanning/v1",
        "fourier_witness_sha256":sha256(fraw).hexdigest(),
        "pham_basis_witness_sha256":sha256(braw).hexdigest(),
        "rank_witness_sha256":sha256(rraw).hexdigest(),
        "full_matrix_sha256":sha(a),"full_shape":list(a.shape),
        "primitive_hodge_rank":1751,"full_hodge_rank":1752,
        "hyperplane_square_row":meta["hyperplane_row"],
        "uniform_annihilator":f["uniform_annihilator"],
        "annihilator_exponents":{"2":f["annihilator_2_exponent"],"3":f["annihilator_3_exponent"]},
        "bad_prime_rank_checks":checks,"discriminant_input":False,
        "scope":"Arithmetic inputs for conditional classical integral spanning of the diagonal orbit of explicit cycles. The actual Betti/residue and Hodge character comparisons remain classical inputs; not a Lean theorem."}
if __name__=="__main__":
    import sys
    r=run(Path(sys.argv[1]));Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print(r)
