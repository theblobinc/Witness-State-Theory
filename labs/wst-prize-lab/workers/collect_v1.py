from pathlib import Path
import subprocess,os,shutil,time,json
os.umask(0o077)
if time.time()>1801184400:raise SystemExit
src='/home/tbi/.local/share/xavi-wg/prize-santa26/state/fleet.json'
for node,name in [(4,None),(1,'xavi-vm1'),(3,'xavi-prod3')]:
 tmp=Path('workers/node%d.partial'%node)
 try:
  if name:
   subprocess.run(['scp','-q','-oBatchMode=yes','-oStrictHostKeyChecking=yes','-oConnectTimeout=5',name+':'+src,str(tmp)],check=True,timeout=20)
  else:shutil.copyfile(src,tmp)
  assert tmp.stat().st_size<128*1024*1024
  d=json.loads(tmp.read_bytes())
  assert d['node']==node
  print(node,'attempts',d['attempts'],'age',int(time.time()-d['ts']),flush=True)
  tmp.replace(tmp.with_suffix('.json'))
 except Exception as e:print(node,repr(e),flush=True)
subprocess.run(["/usr/bin/podman","run","--pull=never","--rm","--network=none","--cap-drop=ALL","--security-opt=no-new-privileges","--read-only","--pids-limit=64","--memory=1536m","--cpus=1","-v","/datastore2/xavi-wg/math/wst-prize-lab:/lab:ro","-v","/datastore2/xavi-wg/math/wst-prize-lab/workers:/lab/workers:rw","-v","/datastore2/xavi-wg/math/wst-prize-lab/results:/lab/results:rw","-v","/datastore2/xavi-wg/math/wst-prize-lab/submissions:/lab/submissions:rw","-w","/lab","docker.io/library/python:3.12-slim","python","-B","-u","workers/promote_v3.py"],check=True,timeout=100)
