"""Materialize only the pinned public commit from an existing shallow/partial repo."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

PINS = (
    ("client","9356e4118f8ba744ef59f28a282f25b087a11be7","https://github.com/lefttosolve2/open-math-agents.git"),
    ("formal-conjectures","9097e2f90e66d2f6244209cb1c07f7120d17ec53","https://github.com/google-deepmind/formal-conjectures.git"),
)
ENV=dict(os.environ,GIT_NO_LAZY_FETCH="1",GIT_TERMINAL_PROMPT="0",GIT_CONFIG_NOSYSTEM="1",GIT_CONFIG_GLOBAL="/dev/null")
def git(*args,raw=False,data=None):
    out=subprocess.check_output(["git","-c","core.hooksPath=/dev/null",*map(str,args)],input=data,env=ENV,timeout=300)
    return out if raw else out.decode().strip()

def initialize(repo,commit):
    git("init","--quiet","--template=",repo)
    (repo/".git/shallow").write_text(commit+"\n")

def materialize(source,dest,scratch,commit,url):
    """No network fetch, no original config, no untracked worktree content."""
    if git("-C",source,"rev-parse","HEAD")!=commit or git("-C",source,"status","--porcelain","--untracked-files=no"):
        raise ValueError("reviewed source pin/clean tracked content mismatch")
    initialize(scratch,commit)
    objects=Path(git("-C",source,"rev-parse","--path-format=absolute","--git-path","objects"))
    if (objects/"info/alternates").exists():
        raise ValueError("external object alternates refused")
    target=scratch/".git/objects"
    # Private intermediate holds reviewed public objects; final pack only
    # includes objects reachable from the one pinned shallow commit.
    for p in objects.iterdir():
        if p.is_symlink():raise ValueError("symlink in object store")
        if re.fullmatch(r"[0-9a-f]{2}",p.name):
            shutil.copytree(p,target/p.name)
        elif p.name=="pack":
            for f in p.iterdir():
                if not f.is_symlink() and f.is_file() and f.suffix in (".pack",".idx"):
                    shutil.copyfile(f,target/"pack"/f.name)
    missing={l[1:] for l in git("-C",scratch,"rev-list","--objects","--missing=print",commit).splitlines() if l.startswith("?")}
    if missing:
        entries=git("-C",scratch,"ls-tree","-rz",commit,raw=True)
        for entry in entries.split(b"\0"):
            if not entry:continue
            header,rel=entry.split(b"\t",1)
            mode,kind,oid=header.decode().split()
            if kind!="blob" or oid not in missing:continue
            path=source/os.fsdecode(rel)
            if not path.parent.resolve().is_relative_to(source):
                raise ValueError("tracked path escapes source root")
            if mode=="120000":
                content=os.fsencode(os.readlink(path))
            else:
                if path.is_symlink() or not path.is_file():
                    raise ValueError("tracked blob not materialized")
                content=path.read_bytes()
            got=git("-C",scratch,"hash-object","-w","--stdin",data=content)
            if got!=oid:raise ValueError("materialized blob hash mismatch")
            missing.remove(oid)
        if missing:raise ValueError("pinned source still missing objects; wait for permitted upstream access")
    if any(l.startswith("?") for l in git("-C",scratch,"rev-list","--objects","--missing=print",commit).splitlines()):
        raise ValueError("incomplete pinned object graph")
    initialize(dest,commit)
    with tempfile.TemporaryFile() as pack:
        subprocess.run(["git","-C",str(scratch),"pack-objects","--revs","--stdout"],input=(commit+"\n").encode(),
                       stdout=pack,env=ENV,check=True,timeout=300)
        pack.seek(0)
        subprocess.run(["git","-C",str(dest),"index-pack","--stdin"],stdin=pack,env=ENV,check=True,timeout=300)
    git("-C",dest,"remote","add","origin",url)
    git("-C",dest,"checkout","--detach",commit)
    if git("-C",dest,"rev-parse","HEAD")!=commit or git("-C",dest,"status","--porcelain","--untracked-files=all"):
        raise ValueError("staged clone mismatch")

def stage(source,context):
    source,context=Path(source).resolve(),Path(context).resolve()
    root=context/"public-source"
    if root.exists() or root.is_symlink():
        raise ValueError("public-source already exists; reconcile, never overwrite")
    sources=[source,source/".oma/formal-conjectures"]
    with tempfile.TemporaryDirectory(dir=context,prefix=".public-stage-") as temp:
        tmp=Path(temp)/"public-source";tmp.mkdir()
        for p,(name,commit,url) in zip(sources,PINS):
            materialize(p,tmp/name,Path(temp)/(name+"-scratch"),commit,url)
        tmp.rename(root)
    return {"client_commit":PINS[0][1],"formal_conjectures_commit":PINS[1][1],
            "scope":"public pinned shallow object graph only","path":str(root)}
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source",required=True);p.add_argument("--context",required=True)
    a=p.parse_args();print(json.dumps(stage(a.source,a.context),indent=2))
