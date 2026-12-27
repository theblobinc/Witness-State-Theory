"""Independent signed source binding and direct tame projection replay.

The known residue/Betti comparison and Pham basis remain classical premises.
The independent JS determinant profiles and geometric reference-column data,
not the old signed matrix generator, supply every source entry.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,json,subprocess
import numpy as np
from plane_signed_pham import descriptor, geometric_row, consistent_components

G=np.array(list(product(range(6),repeat=5)),dtype=np.int64)
A=np.array(list(product(range(5),repeat=5)),dtype=np.int64)
P6=np.array([1296,216,36,6,1])
AI=A@P6
FULL=np.column_stack((G,np.zeros(len(G),dtype=np.int64)))
F4=np.array([[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]],dtype=np.uint8)
def sha(x):return hashlib.sha256(np.asarray(x,dtype='<i8').tobytes()).hexdigest()
def hashbyte(x):return hashlib.sha256(np.asarray(x,dtype=np.uint8).tobytes()).hexdigest()
def get(w,n):return json.loads((w/(n+".json")).read_bytes())
def parity(p):return (-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
def translate(t):
    return np.array([( (137*t+19)%7776//6**i)%6 for i in range(5)],dtype=np.int64)
def actual_action(v,p,s):
    # The action on homogeneous labels: add phases, undo permutation,
    # rebase to last homogeneous coordinate and include orientation sign.
    labels=FULL.copy();labels[:,:5]+=np.asarray(s)
    inv=[list(p).index(i) for i in range(6)]
    x=labels[:,inv]
    return parity(p)*v[((x[:,:5]-x[:,5,None])%6)@P6]
def word(v,w):
    for j in w:
        p=list(range(6));s=np.zeros(5,dtype=np.int64)
        if j<5:s[j]=1
        elif j<10:p[j-5],p[j-4]=p[j-4],p[j-5]
        else:raise ValueError("generator")
        v=actual_action(v,p,s)
    return v
def descriptors(w):
    basis=get(w,"translate-basis-certificate")
    out=[(g["family"],g["permutation"],t) for g in basis["groups"] for t in g["translate_indices"]]
    out.append(("h2",None,None))
    for name in ("orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"):
        r=get(w,name);out.extend((d["family"],d["permutation"],d["translate_index"]) for d in r.get("added_cycles",r.get("additional_rows",[])))
    return out
def independent_rows(w,profiles,geo):
    desc=descriptors(w);plane=descriptor(desc[0][1],translate(desc[0][2]))
    col={d["row"]:d["intersection"] for d in geo["records"]+geo["cone"]["records"]}
    seeds={k:np.array(v,dtype=np.int64) for k,v in profiles["signedProfiles"].items()}
    terms=profiles["coneProfiles"]
    target=get(w,"divisor-equation-target")
    cone=np.array(terms["E:0123"]["profile"],dtype=np.int64)
    degree=6-6*target["hyperplane_shift"]
    for t in target["shift_terms"]:
        k=t["kind"]+":"+"".join(map(str,t["permutation"]))
        v=np.array(terms[k]["profile"],dtype=np.int64)
        v=actual_action(v,range(6),-np.r_[t["shift"],0,0])
        cone-=t["coefficient"]*t["sign"]*v
        degree-=t["coefficient"]*t["degree"]
    if degree:raise ValueError("cone degree")
    direct=get(w,"direct-cone-relation")
    if sha(cone)!=direct["cone_period_sha256"]:raise ValueError("direct cone periods")
    rows=[];ambient=[];families=[]
    for i,(kind,p,j) in enumerate(desc):
        if kind=="h2":v=np.zeros(7776,dtype=np.int64);ref=1
        elif kind=="linear":
            m,phase=descriptor(p,translate(j));v=geometric_row(m,phase)
            ref=(1-(-5)**consistent_components(m,phase,*plane))//6
        else:v=actual_action(seeds[kind],p,translate(j));ref=col[i]
        rows.append(v);ambient.append(ref);families.append(kind)
    words=get(w,"cone-completion")["independent_orbit_words"]
    for w0 in words:
        ambient.append(col[len(rows)]);rows.append(word(cone,w0));families.append("explicit-signed-cone")
    return np.array(rows),np.array(ambient),families,sha(cone)

def direct_project_entry_grid(full,component,p):
    """Direct CRT character sum on full signed profiles, not iterative DFT
    or extension of truncated affine labels. Reconstruct only selected grid."""
    q=6//p;cs=np.array(list(product(range(p),repeat=5)),dtype=np.int64)[component["columns"]]
    ts=np.array(list(product(range(q),repeat=5)),dtype=np.int64)
    indices=(((q*cs[:,None,:]+p*ts[None,:,:])%6)@P6)
    phases=(-ts@np.array(component["character"],dtype=np.int64))%q
    coeff=np.array([1,2,3],dtype=np.uint8)[phases] if p==2 else (-1)**phases%3
    v=full[np.asarray(component["rows"])[:,None,None],indices[None,:,:]]%p
    if p==2:
        result=np.bitwise_xor.reduce(F4[v,coeff],axis=-1)
        if len(component["orbit"])==2:
            # Independently construct multiplication-by-entry matrix by
            # acting on basis vectors 1 and w, in row/column order.
            n=len(result);out=np.empty((2*n,2*n),dtype=np.uint8)
            for j in range(2):
                a=F4[result,1<<j]
                for i in range(2):out[i::2,j::2]=(a>>i)&1
            return result,out
        return result,result
    result=(v*coeff).sum(axis=-1)%p
    return result,result

def run(w,js,geo,tame):
    profiles=json.loads(subprocess.check_output(["node",str(js),str(w/"divisor-equation-target.json")]))
    full,plane,families,cone=independent_rows(w,profiles,geo)
    raw=np.column_stack((full[:,AI],plane))
    basis=get(w,"pham-integral-basis")
    signed=np.column_stack((raw[:,basis["free_indices"]],plane))
    if sha(raw)!=tame["raw_matrix_sha256"] or sha(signed)!=basis["full_matrix_sha256"] or sha(signed)!=tame["source_matrix_sha256"]:
        raise ValueError("source hash")
    if sha(raw)!=basis["original_full_matrix_sha256"]:raise ValueError("raw source manifest")
    # Only now load the existing engine as comparator. Neither its periods
    # nor its matrix was input to independent_rows or projection.
    from explicit_spanning_replay import reconstruct
    _,previous,_=reconstruct(w)
    if not np.array_equal(raw,previous):raise ValueError("entrywise raw source")
    old_full=previous[:,:-1].reshape((-1,5,5,5,5,5))
    for axis in range(1,6):
        old_full=np.concatenate((old_full,-old_full.sum(axis=axis,keepdims=True)),axis=axis)
    if not np.array_equal(full,old_full.reshape((-1,7776))):raise ValueError("entrywise full norm extension")
    # All full rows must satisfy the five norm identities over Z.
    F=full.reshape((-1,6,6,6,6,6))
    for axis in range(1,6):
        if np.any(F.sum(axis=axis)):raise ValueError("norm relations")
    trace=get(w,"exact-minor-binding-manifest")
    minors={}
    for p in (2,3):
        s=basis["rank_replay"][f"explicit_mod{p}"]
        ix,jx=s["rows"],s["columns"]
        m=signed[np.ix_(ix,jx)]
        if sha(m)!=trace[str(p)]["exact_minor_sha256"]:raise ValueError("packed minor")
        count=Counter(families[i] for i in ix)
        minors[str(p)]={"sha256":sha(m),"entries":int(m.size),"rows":dict(count),"nonlinear_entries":sum(v for k,v in count.items() if k not in ("linear","h2"))*len(jx)}
    projected={}
    for p in (2,3):
        checks=[]
        for c in tame["primes"][str(p)]["components"]:
            m,ground=direct_project_entry_grid(full,c,p)
            if hashbyte(m)!=c["minor_sha256"] or not np.array_equal(ground,c["ground_matrix"]):raise ValueError(("projection",p,c["character"]))
            checks.append({"character":c["character"],"rows":len(m),"ground_entries":int(ground.size),"ground_sha256":hashbyte(ground)})
        projected[str(p)]={"blocks":len(checks),"ground_entries":sum(c["ground_entries"] for c in checks),"checks":checks}
    return {"schema":"wst-hodge-independent-primitive-binding/v1",
       "generator_sha256":{"python":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),"javascript":hashlib.sha256(js.read_bytes()).hexdigest()},
       "descriptor_sha256":{n:hashlib.sha256((w/(n+".json")).read_bytes()).hexdigest() for n in ("translate-basis-certificate","orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search","divisor-equation-target","cone-completion","pham-integral-basis","exact-minor-binding-manifest")},
       "signed_source_shape":list(signed.shape),"signed_source_sha256":sha(signed),"raw_source_sha256":sha(raw),
       "full_profiles_sha256":sha(full),"full_primitive_entries":int(full.size),"raw_entries":int(raw.size),
       "reduced_entries":int(signed.size),"source_rows":dict(Counter(families)),"cone_period_sha256":cone,
       "cone_seed_profiles":len(profiles["coneProfiles"]),"cone_seed_period_entries":sum(len(v["profile"]) for v in profiles["coneProfiles"].values()),
       "cone_orbit_rows":families.count("explicit-signed-cone"),"cone_orbit_entries":families.count("explicit-signed-cone")*7776,
       "seed_entries":profiles["total"],"norm_identities":len(full)*5*6**4,
       "signed_minors":minors,"tame_projected_minors":projected,
       "scope":"Independent exact arithmetic source reconstruction from equation determinants, linear topology and separately checked reference-plane column. Classical residue/Betti and Pham identification remain premises, not Lean. Tame projected entries are exact Python comparisons, not kernel certificates."}
if __name__=="__main__":
    import sys
    w,js,geo,tame,out=map(Path,sys.argv[1:])
    r=run(w,js,json.loads(geo.read_bytes()),json.loads(tame.read_bytes()))
    out.write_text(json.dumps(r,sort_keys=True,separators=(",",":"))+"\n")
    print({k:v for k,v in r.items() if k!="tame_projected_minors"})
    print({k:{q:v for q,v in x.items() if q!="checks"} for k,x in r["tame_projected_minors"].items()})
