"""Deterministic packed Gauss-Jordan replay of selected ordered minors.

No dense certificate is committed: regenerate the actual matrix from
cycle descriptors, select the pinned rows and columns, and replay.
The packed algorithm is independent of the earlier byte rank seeker.
Its Lean mathematical interpreter uses scalar row operations; the
packed implementation is NOT yet verified equivalent in the kernel.
"""
from pathlib import Path
from hashlib import sha256
import json
import numpy as np

def encode(matrix,p):
    a=np.asarray(matrix)
    if a.ndim!=2 or a.shape[0]!=a.shape[1] or not len(a):
        raise ValueError("nonempty square minor required")
    if p not in (2,3):raise ValueError("unsupported prime")
    a=a%p
    def bits(row,k):
        return int.from_bytes(np.packbits(row==k,bitorder="little").tobytes(),"little")
    return [(bits(row,1),bits(row,2) if p==3 else 0) for row in a]

def add(a,b,p,mask):
    if p==2:return (a[0]^b[0],0)
    a1,a2=a;b1,b2=b
    a0=mask^(a1|a2);b0=mask^(b1|b2)
    return ((a0&b1)|(a1&b0)|(a2&b2),(a0&b2)|(a2&b0)|(a1&b1))

def scale(a,c,p):
    if c==0:return (0,0)
    if c==1:return a
    if p==3 and c==2:return a[::-1]
    raise ValueError("coefficient")

def entry(a,i):
    return ((a[0]>>i)&1)+2*((a[1]>>i)&1)

def packed_digest(rows,n):
    size=(n+7)//8
    h=sha256()
    for row in rows:
        for x in row:
            h.update(x.to_bytes(size,"little"))
    return h.hexdigest()

def replay(matrix,p,expected=None):
    rows=encode(matrix,p);n=len(rows);mask=(1<<n)-1;det=1
    original=packed_digest(rows,n);blocks=[];normalizations=0;cleared=0
    stage=sha256()
    for j in range(n):
        v=entry(rows[j],j)
        if not v:raise ValueError("zero ordered pivot at "+str(j))
        det=det*v%p
        if v!=1:rows[j]=scale(rows[j],v,p);normalizations+=1
        coeff=[]
        for i,row in enumerate(rows):
            c=entry(row,j) if i!=j else 0
            coeff.append(c)
            if c:
                rows[i]=add(row,scale(rows[j],(-c)%p,p),p,mask);cleared+=1
        # Bind the scalar operations (not merely a hash of final identity).
        stage.update(bytes([v]));stage.update(bytes(coeff))
        if j%64==63 or j==n-1:
            blocks.append({"through":j+1,"rows_sha256":packed_digest(rows,n),
                           "operations_sha256":stage.hexdigest()})
            stage=sha256()
    if rows!=[(1<<i,0) for i in range(n)]:raise ValueError("terminal matrix not identity")
    out={"prime":p,"size":n,"source_packed_sha256":original,
         "determinant":det,"unit_normalizations":normalizations,
         "row_additions":cleared,"blocks":blocks,
         "terminal_sha256":packed_digest(rows,n),"terminal_identity":True}
    if expected is not None and out!=expected:raise ValueError("certificate mismatch")
    return out

def selected(matrix,r,c):
    if len(r)!=len(c) or len(set(r))!=len(r) or len(set(c))!=len(c):
        raise ValueError("invalid minor selectors")
    if any(x<0 or x>=matrix.shape[0] for x in r) or any(x<0 or x>=matrix.shape[1] for x in c):
        raise ValueError("selector out of bounds")
    return matrix[np.ix_(r,c)]

def run(w,export_minor=None):
    from pham_integral_basis import primitive_basis,restrict,sha
    from explicit_spanning_replay import run as span
    w=Path(w);basis=json.loads((w/"pham-integral-basis.json").read_bytes())
    free,piv,M,cert=primitive_basis()
    if cert["expression_sha256"]!=basis["expression_sha256"]:raise ValueError("basis mismatch")
    results={}
    def observe(base,full):
        a=restrict(full,free,piv,M)
        if sha(a)!=basis["full_matrix_sha256"]:raise ValueError("full matrix binding")
        for name,r in basis["rank_replay"].items():
            sub=a[:len(base)] if name.startswith("precone") else a
            p=int(name[-1]);minor=selected(sub,r["rows"],r["columns"])
            result=replay(minor,p)
            if result["determinant"]!=r["ordered_minor_det"] or result["size"]!=r["rank"]:
                raise ValueError("ordered minor mismatch")
            if export_minor is not None:
                np.save(Path(export_minor)/(name+".npy"),(minor%p).astype(np.uint8))
            results[name]=result
    original=span(w,matrix_observer=observe)
    if original!=json.loads((w/"explicit-spanning-replay.json").read_bytes()):
        raise ValueError("source cycle certificate mismatch")
    return {"schema":"wst-hodge-packed-rank-interpreter/v1",
            "source_integral_matrix_sha256":basis["full_matrix_sha256"],
            "source_basis_certificate_sha256":sha256((w/"pham-integral-basis.json").read_bytes()).hexdigest(),
            "results":results,
            "scope":"Exact packed replay of selected minors; no Lean proof yet of packed/scalar equivalence or of the large concrete trace."}

if __name__=="__main__":
    import sys
    w=Path(sys.argv[1]);out=run(w,sys.argv[3] if len(sys.argv)>3 else None)
    Path(sys.argv[2]).write_text(json.dumps(out,sort_keys=True,indent=2)+"\n")
    print({k:(v["size"],v["determinant"],v["row_additions"]) for k,v in out["results"].items()})
