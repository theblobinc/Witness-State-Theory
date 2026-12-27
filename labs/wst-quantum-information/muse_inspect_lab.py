import os, json, hashlib
out=[]
pkgs="/var/www/xavi/live/packages"
try:
    names=sorted(os.listdir(pkgs))
    out.append("PACKAGES total="+str(len(names)))
    hits=[n for n in names if any(k in n.lower() for k in ("witness","lab","project"))]
    out.append("HITS="+",".join(hits))
    for h in hits:
        p=os.path.join(pkgs,h)
        if os.path.isdir(p):
            out.append(f"DIR {h}: "+",".join(sorted(os.listdir(p))[:40]))
            for root,dirs,files in os.walk(p):
                dirs[:]=dirs[:20]
                for f in files:
                    if f in ("controller.php","composer.json","package.json") or "version" in f.lower():
                        fp=os.path.join(root,f)
                        try:
                            txt=open(fp,errors="ignore").read(3000)
                            out.append(f"FILE {fp} sha256={hashlib.sha256(open(fp,'rb').read()).hexdigest()[:16]} :: "+ " | ".join([l.strip()[:160] for l in txt.splitlines() if any(k in l.lower() for k in ('version','pkghandle','name'))][:8]))
                        except Exception as e: out.append(f"ERR {fp} {e}")
                if root.count("/")>p.count("/")+3: dirs[:]=[]
        else:
            out.append(f"FILE {h} size={os.path.getsize(p)} content={open(p,errors='ignore').read(200)}")
except Exception as e: out.append("PKGERR "+str(e))
# WSQIT tree
t="/datastore2/xavi-wg/math/wst-quantum-information"
try:
    out.append("WSQIT top="+",".join(sorted(os.listdir(t))[:60]))
    for sub in ("wsqit","verification","formal","manuscript","evidence"):
        sp=os.path.join(t,sub)
        if os.path.isdir(sp): out.append(f"{sub} count={len(os.listdir(sp))}")
    ev=os.path.join(t,"evidence")
    if os.path.isdir(ev): out.append("evidence latest="+",".join(sorted(os.listdir(ev))[-5:]))
except Exception as e: out.append("WSQITERR "+str(e))
try:
    import shutil; u=shutil.disk_usage("/datastore2/xavi-wg/math"); out.append(f"DISK math usedGB={u.used/1e9:.1f} totalGB={u.total/1e9:.1f}")
except Exception as e: out.append("DISKERR "+str(e))
rep="\n".join(out)
open("/datastore2/xavi-wg/math/wst-quantum-information/muse_inspect_lab_report.txt","w").write(rep)
print(rep[:380])
