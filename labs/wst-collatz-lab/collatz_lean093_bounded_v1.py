# SPDX-License-Identifier: MIT
"""Exact bounded first-crossing enumeration, resumable by fixed prefixes.
Computational evidence only; intentionally does not edit Lean or historical data.
"""
import argparse
import fcntl
import hashlib
import json
import math
import os
import resource
import tempfile
from functools import lru_cache
from pathlib import Path

SAMPLE = 64
MAX_P2 = 4096
MAX_FILE = 8 * 1024 * 1024
AMAX = 8
SCHEMA = "collatz-lean093-bounded-computation/v1"
ROOT = Path(__file__).resolve().parent

def digest():
    return hashlib.sha256(Path(__file__).read_bytes()).hexdigest()

def v2(m):
    return (m & -m).bit_length() - 1

def realizer(D,P,S):
    M=2*D
    r=((D-S)*pow(P,-1,M)) % M
    return M if r==0 else r

def classify(r,word):
    n=r
    for j,a in enumerate(word):
        if n<=1: return "terminal_at_step_%d"%j
        if v2(3*n+1)!=a: return "witness_mismatch_at_step_%d"%j
        n=(3*n+1)>>a
    return "realizes"

def empty():
    return dict(first_crossing_words=0, words_k_ge2=0, a1_not_1_violations=0,
                residue_modes={}, genuine_q0_count=0, genuine_q0_p2_count=0,
                genuine_q0_realizers_sample=[], least_residue_p2_words=[])

def add(r,state):
    D,P,S,k,w=state
    n=realizer(D,P,S);mode=classify(n,w)
    key=mode.split("_at_step_")[0]
    p2=(D-P)*n<=S
    r["first_crossing_words"]+=1
    r["words_k_ge2"]+=int(k>=2)
    r["a1_not_1_violations"]+=int(k>=2 and w[0]!=1)
    r["residue_modes"][key]=r["residue_modes"].get(key,0)+1
    rec=dict(word=list(w),k=k,D=D,P=P,S=S,r=n)
    if mode=="realizes":
        r["genuine_q0_count"]+=1
        r["genuine_q0_p2_count"]+=int(p2)
        if len(r["genuine_q0_realizers_sample"])<SAMPLE:
            r["genuine_q0_realizers_sample"].append(dict(rec,p2_at_q0=p2))
    if p2:
        if len(r["least_residue_p2_words"])>=MAX_P2:
            raise RuntimeError("P2 evidence cap exceeded; refusing incomplete result")
        r["least_residue_p2_words"].append(dict(rec,mode=mode))

def walk(start,max_k,split=None):
    result=empty(); front=[]; stack=[start]
    while stack:
        D,P,S,k,w=stack.pop()
        if k==max_k: continue
        if split is not None and k==split:
            front.append((D,P,S,k,w));continue
        for a in range(1,AMAX+1):
            next_state=(D<<a,P*3,3*S+D,k+1,w+(a,))
            if next_state[0]>next_state[1]: add(result,next_state)
            else: stack.append(next_state)
    return result,front

@lru_cache(maxsize=4096)
def expected(max_k,k,exponents):
    if k==max_k: return 0
    p=3**(k+1)
    return sum(1 if (1<<(exponents+a))>p else expected(max_k,k+1,exponents+a)
               for a in range(1,AMAX+1))

def merge(dst,src):
    for k in ("first_crossing_words","words_k_ge2","a1_not_1_violations",
              "genuine_q0_count","genuine_q0_p2_count"):
        dst[k]+=src[k]
    for k,v in src["residue_modes"].items():
        dst["residue_modes"][k]=dst["residue_modes"].get(k,0)+v
    dst["genuine_q0_realizers_sample"].extend(
        src["genuine_q0_realizers_sample"][:SAMPLE-len(dst["genuine_q0_realizers_sample"])])
    if len(dst["least_residue_p2_words"])+len(src["least_residue_p2_words"])>MAX_P2:
        raise RuntimeError("P2 evidence cap exceeded; refusing incomplete result")
    dst["least_residue_p2_words"].extend(src["least_residue_p2_words"])

def record_ok(r,prefix,max_k,exception):
    try:
        w=r["word"]
        if not isinstance(w,list) or not 1<=len(w)<=max_k or w[:len(prefix)]!=list(prefix):
            return False
        D=P=1;S=0
        for j,a in enumerate(w):
            if type(a) is not int or not 1<=a<=AMAX:return False
            D,P,S=D<<a,P*3,3*S+D
            if (D>P)!=(j==len(w)-1):return False
        n=realizer(D,P,S);mode=classify(n,w);p2=(D-P)*n<=S
        if (r["k"],r["D"],r["P"],r["S"],r["r"])!=(len(w),D,P,S,n):return False
        return (p2 and r["mode"]==mode) if exception else (mode=="realizes" and r["p2_at_q0"] is p2)
    except (TypeError,KeyError,ValueError):return False

def validate(r,max_k,prefix,n):
    if set(r)!=set(empty()):raise ValueError("checkpoint keys")
    ints=("first_crossing_words","words_k_ge2","a1_not_1_violations","genuine_q0_count","genuine_q0_p2_count")
    if any(type(r[k]) is not int or not 0<=r[k]<=n for k in ints):raise ValueError("checkpoint counts")
    if r["first_crossing_words"]!=n or r["a1_not_1_violations"]>r["words_k_ge2"]:
        raise ValueError("checkpoint count mismatch")
    modes=r["residue_modes"]
    if not isinstance(modes,dict) or any(k not in ("realizes","terminal","witness_mismatch") or type(v) is not int or not 0<=v<=n for k,v in modes.items()) or sum(modes.values())!=n:
        raise ValueError("checkpoint modes")
    if r["genuine_q0_count"]!=modes.get("realizes",0):raise ValueError("checkpoint genuine count")
    sample=r["genuine_q0_realizers_sample"];p2=r["least_residue_p2_words"]
    if not isinstance(sample,list) or not isinstance(p2,list) or len(sample)!=min(SAMPLE,r["genuine_q0_count"]) or len(p2)>MAX_P2 or len(p2)>n:
        raise ValueError("checkpoint evidence length")
    for rows,is_exception in ((sample,False),(p2,True)):
        if any(not record_ok(x,prefix,max_k,is_exception) for x in rows):
            raise ValueError("checkpoint witness mismatch")
        if len({tuple(x["word"]) for x in rows})!=len(rows):raise ValueError("duplicate witness")
    if sum(x["mode"]=="realizes" for x in p2)!=r["genuine_q0_p2_count"]:
        raise ValueError("checkpoint P2 count")

def read_small(path):
    with path.open("rb") as f:
        data=f.read(MAX_FILE+1)
    if len(data)>MAX_FILE:raise ValueError("oversize checkpoint")
    return json.loads(data)

def atomic_json(path,value):
    data=json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False).encode()+b"\n"
    if len(data)>MAX_FILE:raise ValueError("oversize output")
    fd,tmp=tempfile.mkstemp(prefix=".tmp-",dir=path.parent)
    try:
        with os.fdopen(fd,"wb") as f:
            f.write(data);f.flush();os.fsync(f.fileno())
        os.replace(tmp,path)
        dfd=os.open(path.parent,os.O_RDONLY|os.O_DIRECTORY)
        try:os.fsync(dfd)
        finally:os.close(dfd)
    finally:
        try:os.unlink(tmp)
        except FileNotFoundError:pass

def trajectory(upper=200000):
    total=prefix_viol=value_fail=0
    for n0 in range(3,upper,2):
        n=n0;vals=[n0];D=P=1;S=0
        for k in range(1,502):
            a=v2(3*n+1);n=(3*n+1)>>a;vals.append(n)
            D,P,S=D<<a,P*3,3*S+D
            if D>P:
                total+=1;value_fail+=int(D*n!=P*n0+S);prefix_viol+=int(any(v<n0 for v in vals[:-1]))
                break
    return dict(total=total,prefix_ge_violations=prefix_viol,value_eq_failures=value_fail)

def compute(max_k,out,split=8,upper=200000,report=True):
    if not 1<=max_k<=20 or not 0<=split<=8:raise ValueError("domain")
    out.mkdir(mode=0o700,parents=True,exist_ok=True)
    split=min(split,max_k)
    sha=digest()
    result,front=walk((1,1,0,0,()),max_k,split)
    total=expected(max_k,0,0)
    early=total-sum(expected(max_k,s[3],sum(s[4])) for s in front)
    validate(result,max_k,(),early)
    reused=0
    for i,s in enumerate(front):
        w=s[4];count=expected(max_k,s[3],sum(w))
        meta=dict(schema=SCHEMA,algorithm_sha256=sha,max_k=max_k,amax=AMAX,split=split,prefix=list(w))
        p=out/("shard-%04d.json"%i)
        if p.exists():
            cp=read_small(p)
            if cp.get("meta")!=meta:raise ValueError("checkpoint identity mismatch: "+p.name)
            r=cp["counts"];validate(r,max_k,w,count);reused+=1
        else:
            r,_=walk(s,max_k)
            validate(r,max_k,w,count)
            atomic_json(p,dict(meta=meta,counts=r))
        merge(result,r)
        if report and (i%10==0 or i+1==len(front)):
            print("shards",i+1,"/",len(front),"exact count",result["first_crossing_words"],flush=True)
    validate(result,max_k,(),total)
    result["least_residue_p2_count"]=len(result["least_residue_p2_words"])
    result["trajectories"]=trajectory(upper)
    result["witness_sample_limit"]=SAMPLE
    result["witness_sample_is_exhaustive"]=len(result["genuine_q0_realizers_sample"])==result["genuine_q0_count"]
    result["p2_evidence_is_exhaustive"]=True
    result["classification_domain"]={"a_min":1,"a_max":AMAX,"max_length":max_k,"odd_trajectory_upper_exclusive":upper}
    artifact=dict(schema=SCHEMA,algorithm_sha256=sha,complete=True,promoted=False,
                  authority="computational_only",expected_first_crossing_count=total,
                  checkpoint_shards=len(front),comp=result)
    atomic_json(out/"summary.json",artifact)
    if report:print(json.dumps(dict(output=str(out/"summary.json"),first_crossing_words=total,
                                    genuine_q0_count=result["genuine_q0_count"],p2_count=result["least_residue_p2_count"],
                                    checkpoints_reused=reused,promoted=False)),flush=True)
    return artifact,reused

def lock(root):
    f=open(root/".collatz_lean093_bounded_v1.lock","a+b")
    try:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:
        f.close();raise SystemExit("another Collatz 093 job or installer is active")
    return f

def main(max_k,root=ROOT):
    parser=argparse.ArgumentParser(description="Bounded compute only; existing Lean proof untouched")
    parser.add_argument("--compute-only",action="store_true",required=True)
    parser.parse_args()
    # A 1 GiB virtual-address backstop even for direct operator invocation.
    # For deployed jobs additionally enforce aggregate cgroup limits.
    soft,hard=resource.getrlimit(resource.RLIMIT_AS)
    cap=1024**3
    if soft!=resource.RLIM_INFINITY:cap=min(cap,soft)
    if hard!=resource.RLIM_INFINITY:cap=min(cap,hard)
    resource.setrlimit(resource.RLIMIT_AS,(cap,hard))
    with lock(root):
        out=root/"wst-collatz-lab"/"data"/"lean093-bounded-v1"/("k%d-s8"%max_k)
        compute(max_k,out)
