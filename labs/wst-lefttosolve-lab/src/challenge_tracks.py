"""Read-only challenge answer intake and source retrieval; no proof discovery compute."""
import argparse
import hashlib
import json
import re
import subprocess
import time
from pathlib import Path
from datetime import datetime, timezone
from problem_discovery import Catalogue, problem_id
from lease_manager import locked, write_json

ROOT=Path(__file__).resolve().parents[1]
TRACKS=ROOT/"challenges"
REPO=ROOT.parent.parent
CORPUS=REPO/"corpus/corpus-index/query_index.py"
ALLOWED_EXT={".md",".lean",".json",".py"}
MAX_BYTES=200_000

def terms(q):
    return set(re.findall(r"[a-z0-9]{3,}",q.lower()))-{"the","and","for","with","from","that"}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def save_exact(path, data):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists() and path.read_bytes()!=data:
        raise ValueError("immutable snapshot already exists with different bytes")
    if not path.exists():
        with path.open("xb") as f: f.write(data)

def config(track):
    if track=="catalogue": return {"track":"catalogue","problem_id":None,"search_query":None}
    if track not in ("collatz","hodge"): raise ValueError("unknown track")
    return json.loads((TRACKS/track/"track.json").read_text())

def lab_matches(repo, query, limit=8):
    tokens=terms(query)
    if not tokens: raise ValueError("query too short")
    root=repo/"labs"
    paths=[]
    for lab in sorted(root.glob("wst-*")):
        if lab.name=="wst-lefttosolve-lab" or lab.is_symlink(): continue
        for p in [lab/"README.md",lab/"ROADMAP.md",lab/"STATE_HEAD.md"]:
            if p.is_file(): paths.append(p)
        for folder in ("docs","lean","lean-modular/CollatzModular","src","witnesses"):
            d=lab/folder
            if d.is_dir():
                paths.extend(p for p in sorted(d.glob("*")) if p.is_file() and p.suffix in ALLOWED_EXT)
    # Prioritize matched filenames/parent names, bound reads; never scan huge raw corpus.
    paths=sorted(set(paths),key=lambda p:(-len(tokens&terms(str(p.relative_to(repo)))),str(p)))[:240]
    found=[]
    for p in paths:
        try:
            if p.is_symlink() or not p.resolve().is_relative_to(root.resolve()) or p.stat().st_size>MAX_BYTES: continue
            raw=p.read_bytes()
            if len(raw)>MAX_BYTES: continue
            title=terms(str(p.relative_to(repo)))
            body=terms(raw.decode("utf-8"))
            hits=tokens&body
            score=3*len(tokens&title)+len(hits)
            if score and hits:
                found.append((score,str(p.relative_to(repo)),raw,sorted(hits)))
        except (OSError,UnicodeError): continue
    return sorted(found,key=lambda x:(-x[0],x[1]))[:limit]

def corpus_search(query, script=CORPUS, limit=5, space="sketch"):
    # Known operator-documented, local WG-FAISS query path only. No arbitrary commands.
    if space!="sketch": raise ValueError("only reviewed local sketch queries enabled")
    if not script.is_file(): return {"status":"unavailable","reason":"canonical query script missing"}
    try:
        r=subprocess.run(["/usr/bin/python3",str(script),query,"--space",space,"--corpus","all","--k",str(limit),"--json"],cwd=script.parent,capture_output=True,text=True,timeout=90)
        return {"status":"returned" if r.returncode==0 and r.stdout.strip() else "failed","returncode":r.returncode,"space":space,"stdout":r.stdout[:50000],"stderr":r.stderr[-2000:],"scope":"local WG-FAISS corpus query; relevance not proof"}
    except (OSError,subprocess.TimeoutExpired) as e:
        return {"status":"unavailable","reason":type(e).__name__}

def intake(track, ident, base, client=None):
    body=(client or Catalogue()).brief(ident)
    if not body.strip(): raise ValueError("empty upstream brief")
    h=digest(body); dest=base/"briefs"/(h+".txt")
    save_exact(dest,body)
    rec={"track":track,"id":ident,"brief_sha256":h,"brief_path":str(dest.relative_to(base)),"source":"https://lefttosolve.com/p/"+ident+"/agent.txt","scope":"untrusted upstream text; inspect exact target"}
    # Keep the exact singular agent.txt under its content-addressed contract folder.
    # Extract only the narrow supported template, never execute any remote text.
    save_exact(base/"contracts"/h/"agent.txt",body)
    try:
        from lean_adapt import contract
        c=contract(body)
        write_json(base/"contracts"/h/"contract.json",dict(c,id=ident,source=rec["source"]))
        rec["contract_status"]="exact template extracted; review required"
    except (UnicodeError,ValueError) as e:
        rec["contract_status"]="manual template review required"
        rec["contract_reason"]=str(e)
    write_json(base/"brief.json",rec)
    return rec

def retrieve(track, ident, base, query, limit=8, space="sketch"):
    rows=[]
    for score,path,raw,hits in lab_matches(REPO,query,limit):
        h=digest(raw)
        dest=base/"evidence"/"retrieved"/h/Path(path).name
        save_exact(dest,raw)
        rows.append({"source_path":path,"sha256":h,"copy":str(dest.relative_to(base)),"matched_terms":hits,"score":score})
    corpus=corpus_search(query,limit=min(limit,10),space=space)
    report={"track":track,"id":ident,"query":query,"time":datetime.now(timezone.utc).isoformat(),"lab_matches":rows,"corpus_wg_faiss":corpus,"scope":"private evidence only; no theorem equivalence inferred"}
    write_json(base/"evidence"/"retrieval.json",report)
    return {"track":track,"id":ident,"lab_matches":len(rows),"corpus_status":corpus["status"],"corpus_rc":corpus.get("returncode"),"dossier":str(base/"evidence"/"retrieval.json")}

def stage(track, ident, base, proof, confirm_target_sha=None):
    b=json.loads((base/"brief.json").read_text())
    if b.get("id")!=ident or digest((base/b["brief_path"]).read_bytes())!=b["brief_sha256"]:
        raise ValueError("brief binding missing or changed")
    # Catalogue source label says unformalized, but live brief provides a proposed target.
    # Require explicit review of those precise bytes before stage, regardless of track.
    if ident==config("hodge")["problem_id"] and confirm_target_sha!=b["brief_sha256"]:
        raise ValueError("Hodge main candidate needs explicit exact-target brief hash confirmation")
    if proof.suffix!=".lean" or not proof.is_file() or proof.stat().st_size>MAX_BYTES:
        raise ValueError("expected bounded Lean candidate")
    raw=proof.read_bytes()
    h=digest(raw)
    dest=base/"proofs"/h/(ident+".lean")
    save_exact(dest,raw)
    rec={"id":ident,"brief_sha256":b["brief_sha256"],"proof_sha256":h,"file":str(dest.relative_to(base)),"status":"staged candidate, not qualified; exact-target official checker required"}
    write_json(base/"staged.json",rec)
    return rec

def queue_one():
    candidate_file=ROOT/"runtime/candidates.json"
    value=json.loads(candidate_file.read_text())
    rows=value.get("candidates",[])
    with locked(ROOT/"runtime/challenge-queue.lock",blocking=False):
        for row in rows:
            ident=problem_id(row["id"])
            base=TRACKS/"catalogue/runtime"/ident
            attempt=base/"attempt.json"
            if attempt.exists():
                prev=json.loads(attempt.read_text())
                if prev.get("corpus_status")=="returned" or time.time()-prev.get("epoch",0)<3600:
                    continue
            query=str(row.get("title") or ident)+" "+" ".join(row.get("matched_terms",[]))
            with locked(base/"track.lock",blocking=False):
                try:
                    intake("catalogue",ident,base)
                    out=retrieve("catalogue",ident,base,query)
                except (OSError,ValueError,RuntimeError) as e:
                    out={"id":ident,"corpus_status":"failed","detail":type(e).__name__}
                write_json(attempt,dict(out,epoch=time.time()))
                return out
    return {"status":"no eligible unseen or retryable candidate"}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("track",choices=["list","collatz","hodge","catalogue","queue"])
    p.add_argument("action",nargs="?",choices=["intake","retrieve","stage"])
    p.add_argument("--problem"); p.add_argument("--query")
    p.add_argument("--limit",type=int,default=8); p.add_argument("--space",choices=["sketch"],default="sketch")
    p.add_argument("--proof",type=Path); p.add_argument("--confirm-target-sha")
    a=p.parse_args()
    if a.track=="queue":
        print(json.dumps(queue_one(),indent=2));return
    if a.track=="list":
        print(json.dumps([config(t) for t in ("collatz","hodge")],indent=2));return
    c=config(a.track); ident=problem_id(a.problem or c["problem_id"])
    if not 1<=a.limit<=15: raise ValueError("limit must be 1..15")
    base=TRACKS/a.track/"runtime"/ident
    with locked(base/"track.lock",blocking=False):
        if a.action=="intake": out=intake(a.track,ident,base)
        elif a.action=="retrieve":
            if a.problem and not a.query: raise ValueError("provide query for alternate target")
            out=retrieve(a.track,ident,base,a.query or c["search_query"],a.limit,a.space)
        elif a.action=="stage" and a.proof: out=stage(a.track,ident,base,a.proof,a.confirm_target_sha)
        else: raise ValueError("action and required arguments missing")
    print(json.dumps(out,indent=2,ensure_ascii=True))
if __name__=="__main__":
    main()
