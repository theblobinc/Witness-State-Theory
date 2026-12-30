
import subprocess, json, os, sys, time
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab"
TGT=os.path.join(LAB,"open-math-agents")
STATUS=os.path.join(LAB,"mirror","clone-status.json")
def du(p):
    try:
        out=subprocess.run(["/usr/bin/du","-sb",p],capture_output=True,text=True)
        return int(out.stdout.split()[0])
    except Exception:
        return -1
def write(d):
    d["ts"]=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    with open(STATUS,"w") as f: json.dump(d,f,indent=1)
write({"state":"cloning"})
rc=subprocess.run(["/usr/bin/git","clone","--filter=blob:none","https://github.com/lefttosolve2/open-math-agents.git",TGT]).returncode
if rc!=0:
    write({"state":"clone-failed","rc":rc}); sys.exit(rc)
head=subprocess.run(["/usr/bin/git","-C",TGT,"rev-parse","HEAD"],capture_output=True,text=True).stdout.strip()
fc=subprocess.run(["/usr/bin/git","-C",TGT,"ls-files"],capture_output=True,text=True).stdout.count("\n")
write({"state":"done","rc":0,"head":head,"tracked_files":fc,"git_bytes":du(os.path.join(TGT,".git")),"total_bytes":du(TGT),"worktree_bytes":du(TGT)-du(os.path.join(TGT,".git"))})
