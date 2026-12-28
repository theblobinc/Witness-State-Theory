#!/usr/bin/env python3
import argparse
import hashlib
import json
import os
import sys
from datetime import datetime, timezone
from pathlib import Path
from problem_discovery import Catalogue, problem_id
from research_matching import match
from lease_manager import LocalReservations, locked, write_json
from lean_verify import check
from submission import prepare

ROOT=Path(__file__).resolve().parents[1]
def main():
    p=argparse.ArgumentParser(description="WST Left to Solve read-only intake and reviewed proof handoff")
    p.add_argument("--state",type=Path,default=ROOT/"runtime")
    sub=p.add_subparsers(dest="task",required=True)
    d=sub.add_parser("discover")
    d.add_argument("--query",action="append")
    d.add_argument("--kind",choices=["","known","step","open"],default="")
    d.add_argument("--limit",type=int,default=10)
    b=sub.add_parser("brief"); b.add_argument("id")
    for name in ("reserve","release"):
        q=sub.add_parser(name); q.add_argument("id"); q.add_argument("worker")
        q.add_argument("--ttl",type=int,default=900)
    c=sub.add_parser("check"); c.add_argument("id"); c.add_argument("--checkout",required=True); c.add_argument("--commit",required=True); c.add_argument("--allow-reviewed-client",action="store_true")
    u=sub.add_parser("prepare-submission"); u.add_argument("id"); u.add_argument("--checkout",required=True); u.add_argument("--approve-sha",required=True); u.add_argument("--owner",required=True)
    sub.add_parser("status")
    a=p.parse_args()
    root=a.state.resolve()
    root.mkdir(parents=True,exist_ok=True)
    cat=Catalogue()
    if a.task=="discover":
        with locked(root/"discover.lock",blocking=False):
            queries=a.query or ["cyclotomic","congruence","addition chain","cohomology"]
            if len(queries)>8: raise ValueError("maximum eight bounded queries")
            data=[cat.search(q,a.kind,a.limit) for q in queries]
            profiles=json.loads((ROOT/"config/profiles.json").read_text())
            ranked=match([i for d in data for i in d["items"]],profiles)
            out={"checked_at":datetime.now(timezone.utc).isoformat(),"queries":queries,"upstream":[d["upstream"] for d in data],"raw_count":sum(len(d["items"]) for d in data),"candidates":ranked,"scope":"read-only candidate ranking, not lease or proof"}
            write_json(root/"candidates.json",out)
    elif a.task=="brief":
        ident=problem_id(a.id); body=cat.brief(ident)
        # Save as non-executable text, with provenance and no automatic parsing as instructions.
        folder=root/"briefs"; folder.mkdir(exist_ok=True)
        file=folder/(ident+".txt")
        if file.exists() and file.read_bytes()!=body:
            file=folder/(ident+"-"+hashlib.sha256(body).hexdigest()[:12]+".txt")
        file.write_bytes(body)
        out={"id":ident,"path":str(file),"sha256":hashlib.sha256(body).hexdigest(),"scope":"untrusted brief, inspect before use"}
    elif a.task in ("reserve","release"):
        out=LocalReservations(root).modify(a.id,a.worker,a.ttl,release=a.task=="release")
    elif a.task=="check":
        ident=problem_id(a.id)
        with locked(root/("check-"+ident+".lock"),blocking=False):
            out=check(a.checkout,a.commit,ident,root/"checks"/(ident+".json"),a.allow_reviewed_client)
        if not out["accepted"]:
            print(json.dumps(out,indent=2)); return 1
    elif a.task=="prepare-submission":
        ident=problem_id(a.id)
        out=prepare(a.checkout,ident,root/"checks"/(ident+".json"),root/"handoffs"/(ident+".json"),a.approve_sha,a.owner)
    else:
        out={x:json.loads((root/x).read_text()) if (root/x).exists() else None for x in ("candidates.json","reservations.json")}
    print(json.dumps(out,indent=2,ensure_ascii=True))
    return 0
if __name__=="__main__":
    try: sys.exit(main())
    except (ValueError,OSError,RuntimeError) as e:
        print(f"ERROR: {e}",file=sys.stderr);sys.exit(1)
