"""Clone only pinned, already reviewed public sources into a private build context."""
import argparse
import json
from pathlib import Path
import subprocess
import tempfile

PINS = (
    ("client","9356e4118f8ba744ef59f28a282f25b087a11be7","https://github.com/lefttosolve2/open-math-agents.git"),
    ("formal-conjectures","9097e2f90e66d2f6244209cb1c07f7120d17ec53","https://github.com/google-deepmind/formal-conjectures.git"),
)
def git(*args):
    return subprocess.check_output(["git","-c","core.hooksPath=/dev/null",*map(str,args)],text=True,timeout=300).strip()

def stage(source,context):
    source,context=Path(source).resolve(),Path(context).resolve()
    root=context/"public-source"
    if root.exists() or root.is_symlink():
        raise ValueError("public-source already exists; reconcile, never overwrite")
    sources=[source,source/".oma/formal-conjectures"]
    for p,(_,commit,_) in zip(sources,PINS):
        if git("-C",p,"rev-parse","HEAD")!=commit or git("-C",p,"status","--porcelain","--untracked-files=no"):
            raise ValueError("reviewed public source pin or clean tracked content mismatch")
    # Clone object storage only; do not copy working-tree .oma data, credentials,
    # ignored files, original config, hooks, or hardlinks into the image.
    with tempfile.TemporaryDirectory(dir=context,prefix=".public-stage-") as temp:
        tmp=Path(temp)/"public-source";tmp.mkdir()
        for p,(name,commit,url) in zip(sources,PINS):
            dest=tmp/name
            git("clone","--local","--no-hardlinks","--no-checkout","--no-tags","--template=",p,dest)
            if (dest/".git/objects/info/alternates").exists():
                raise ValueError("clone has shared object alternates")
            git("-C",dest,"remote","set-url","origin",url)
            git("-C",dest,"checkout","--detach",commit)
            if git("-C",dest,"rev-parse","HEAD")!=commit or git("-C",dest,"status","--porcelain","--untracked-files=all"):
                raise ValueError("staged clone mismatch")
        tmp.rename(root)
    return {"client_commit":PINS[0][1],"formal_conjectures_commit":PINS[1][1],
            "scope":"public clone inputs only","path":str(root)}
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source",required=True);p.add_argument("--context",required=True)
    a=p.parse_args();print(json.dumps(stage(a.source,a.context),indent=2))
