"""Prepare an explicitly scoped pinned checkout for one official replay only."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import hashlib

from stage_public_sources import git, initialize, restore_archive, ENV, PINS

FIXTURE="proofs/AgohGiuga.agoh_giuga.variants.le_primeFactors_card_of_isStrongGiuga.lean"
FIXTURE_SHA="d28a475ab351534ca000400d3b3aeeb851731aa50ef45c03834b5c5948ccf1e2"

def stage(source,context,archive,fixture=FIXTURE,expected_sha=FIXTURE_SHA,pin=PINS[0][1]):
    source,context,archive=Path(source).resolve(),Path(context).resolve(),Path(archive).resolve()
    if git("-C",source,"rev-parse","HEAD")!=pin:raise ValueError("wrong public source pin")
    if (context/"public-source").exists():raise ValueError("staging already exists")
    with tempfile.TemporaryDirectory(dir=context,prefix=".smoke-stage-") as tmp:
        tmp=Path(tmp);scratch=tmp/"scratch";initialize(scratch,pin)
        objects=Path(git("-C",source,"rev-parse","--path-format=absolute","--git-path","objects"))
        if (objects/"info/alternates").exists():raise ValueError("alternates refused")
        for entry in objects.iterdir():
            if entry.is_symlink():raise ValueError("object store symlink")
            if len(entry.name)==2 and all(c in "0123456789abcdef" for c in entry.name):
                shutil.copytree(entry,scratch/".git/objects"/entry.name)
            elif entry.name=="pack":
                for f in entry.iterdir():
                    if f.is_file() and not f.is_symlink() and f.suffix in (".pack",".idx"):
                        shutil.copyfile(f,scratch/".git/objects/pack"/f.name)
        entries=git("-C",scratch,"ls-tree","-rzt",pin,raw=True)
        trees={git("-C",scratch,"rev-parse",pin+"^{tree}"),pin};selected=[];paths=set()
        for row in entries.split(b"\0"):
            if not row:continue
            hdr,path=row.split(b"\t",1);mode,kind,oid=hdr.decode().split()
            rel=os.fsdecode(path)
            if kind=="tree":trees.add(oid)
            elif kind=="blob" and (rel.startswith(("tools/","data/")) or rel in (".gitignore",fixture)):
                selected.append((row,oid));paths.add(rel)
        if not {"tools/oma.sh","tools/check.sh","tools/lint.py","data/catalog.json",fixture}.issubset(paths):
            raise ValueError("missing required pinned paths")
        missing_all={l[1:] for l in git("-C",scratch,"rev-list","--objects","--missing=print",pin).splitlines() if l.startswith("?")}
        missing={oid for _,oid in selected if oid in missing_all}
        # A partial archive is acceptable ONLY for this explicitly listed subset.
        if missing:
            restore_archive(archive,scratch/".git/objects",b"\0".join(row for row,_ in selected)+b"\0",missing,stop_when_complete=True)
        if missing:raise ValueError(f"scoped diagnostic still missing {len(missing)} required objects")
        public=tmp/"public-source";public.mkdir();dest=public/"client";initialize(dest,pin)
        objects_to_pack=trees|{oid for _,oid in selected}
        with tempfile.TemporaryFile() as pack:
            subprocess.run(["git","-C",str(scratch),"pack-objects","--stdout","--no-reuse-delta"],
                           input=("\n".join(sorted(objects_to_pack))+"\n").encode(),stdout=pack,env=ENV,check=True,timeout=300)
            pack.seek(0);subprocess.run(["git","-C",str(dest),"index-pack","--stdin"],stdin=pack,env=ENV,check=True,timeout=300)
        git("-C",dest,"config","core.sparseCheckout","true")
        git("-C",dest,"config","core.sparseCheckoutCone","false")
        (dest/".git/info").mkdir(exist_ok=True)
        (dest/".git/info/sparse-checkout").write_text("/tools/\n/data/\n/.gitignore\n/"+fixture+"\n")
        git("-C",dest,"checkout","--detach",pin)
        git("-C",dest,"update-ref","refs/oma/lint-main",pin)
        seen={line[2:] for line in git("-C",dest,"ls-files","-t").splitlines() if line.startswith("H ")}
        if seen!=paths or git("-C",dest,"status","--porcelain","--untracked-files=all"):
            raise ValueError("scoped checkout differs from required paths")
        if hashlib.sha256((dest/fixture).read_bytes()).hexdigest()!=expected_sha:
            raise ValueError("fixture hash mismatch")
        scope={"kind":"pinned-target-smoke","fixture":fixture,"proof_sha256":expected_sha,
               "client_commit":pin,"selected_paths":len(paths),"full_graph":False}
        (public/"scope.json").write_text(json.dumps(scope,indent=2))
        public.rename(context/"public-source")
    return scope

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source",required=True);p.add_argument("--context",required=True);p.add_argument("--archive",required=True)
    a=p.parse_args();print(json.dumps(stage(a.source,a.context,a.archive),indent=2))
