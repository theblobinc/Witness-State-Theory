"""Exact candidate -> dedicated checker -> hash-bound submission handoff.

No automatic lease acquisition, submission, or external publication.
"""
import argparse
import json
from pathlib import Path
from challenge_tracks import TRACKS, config, digest, save_exact
from lean_adapt import contract
from lean_verify import approved_checkout, toolchain_path, check, sha
from submission import prepare
from problem_discovery import problem_id
from lease_manager import locked, write_json

def verified_stage(base, ident, approved_sha, approved_brief_sha):
    b=json.loads((base/"brief.json").read_text())
    s=json.loads((base/"staged.json").read_text())
    brief=(base/b["brief_path"]).resolve()
    proof=(base/s["file"]).resolve()
    if not brief.is_relative_to((base/"briefs").resolve()) or not proof.is_relative_to((base/"proofs").resolve()):
        raise ValueError("path outside challenge workspace")
    if b["id"]!=ident or s["id"]!=ident or proof.name!=ident+".lean":
        raise ValueError("wrong target")
    if sha(brief)!=b["brief_sha256"] or b["brief_sha256"]!=s["brief_sha256"] or b["brief_sha256"]!=approved_brief_sha:
        raise ValueError("brief review or stage mismatch")
    if sha(proof)!=s["proof_sha256"] or s["proof_sha256"]!=approved_sha:
        raise ValueError("candidate hash mismatch")
    c=contract(brief.read_bytes())
    # Strict canonical format for renderer. Manual helper-heavy proofs require
    # a separate reviewed path; never silently alter imports or theorem type.
    source=proof.read_text()
    if source.count(c["header"])!=1 or not all(l in source.splitlines() for l in c["imports"]):
        raise ValueError("proof does not retain official template")
    return proof,b,c

def qualify(base,ident,checkout,commit,approved_sha,approved_brief_sha,allow_client=False):
    if not allow_client:raise ValueError("reviewed-client permission required")
    proof,b,c=verified_stage(base,ident,approved_sha,approved_brief_sha)
    p=approved_checkout(checkout,commit)
    toolchain_path(p)
    dest=p/"proofs"/(ident+".lean")
    if dest.is_symlink() or dest.resolve().parent!=(p/"proofs").resolve():
        raise ValueError("unsafe checker proof destination")
    with locked(p/".oma/wst-answer-check.lock",blocking=False):
        # A reused checkout must never silently replace someone else's work.
        save_exact(dest,proof.read_bytes())
        receipt=base/"checks"/(approved_sha+".json")
        out=check(p,commit,ident,receipt,allow_client=True)
        result={"id":ident,"proof_sha256":approved_sha,"brief_sha256":approved_brief_sha,"upstream_declaration":c["upstream_declaration"],"receipt":str(receipt),"accepted":out["accepted"],"state":"checker qualified; not submitted" if out["accepted"] else "checker rejected or incomplete"}
        if out["accepted"]:
            h=base/"handoffs"/(approved_sha+".json")
            prepare(p,ident,receipt,h,approved_sha,"theblobinc")
            result["handoff"]=str(h)
        write_json(base/"workflow.json",result)
        return result

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("track",choices=["collatz","hodge","catalogue"]);p.add_argument("--problem")
    p.add_argument("--checkout",required=True,type=Path);p.add_argument("--commit",required=True)
    p.add_argument("--proof-sha",required=True);p.add_argument("--brief-sha",required=True)
    p.add_argument("--allow-reviewed-client",action="store_true")
    a=p.parse_args();ident=problem_id(a.problem or config(a.track)["problem_id"])
    base=TRACKS/a.track/"runtime"/ident
    with locked(base/"track.lock",blocking=False):
        out=qualify(base,ident,a.checkout,a.commit,a.proof_sha,a.brief_sha,a.allow_reviewed_client)
    print(json.dumps(out,indent=2))
    if not out["accepted"]:raise SystemExit(1)
if __name__=="__main__":main()
