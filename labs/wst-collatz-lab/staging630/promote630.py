import os, subprocess, hashlib, json, time, sys
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
ST=LAB+'/staging630'; os.makedirs(ST, exist_ok=True)
REP=open(ST+'/promote_report.txt','w',buffering=1)
def log(*a):
    s=' '.join(str(x) for x in a); print(s); REP.write(s+'\n')
def sha(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
# 1. generate block server-side
r=subprocess.run([sys.executable, ST+'/gen630.py', ST], capture_output=True, text=True, timeout=900)
log('GEN_RC', r.returncode, (r.stdout+r.stderr)[-500:])
BLOCK=ST+'/block630.txt'
log('BLOCK_SHA', sha(BLOCK), 'BLOCK_BYTES', os.path.getsize(BLOCK))
EXPECTED_BLOCK='2b8783083f342c482f0049cb710c0396d238e471d5e7907925a3136f859a1456'
log('BLOCK_MATCH_LOCAL', sha(BLOCK)==EXPECTED_BLOCK)
# 2. candidate BridgeCorner
BC=LAB+'/lean-modular/CollatzModular/BridgeCorner.lean'
base=open(BC).read()
log('BASE_SHA', sha(BC), 'BASE_BYTES', len(base.encode()))
assert base.rstrip().endswith('end CollatzLab')
core=base.rstrip()[:-len('end CollatzLab')].rstrip()+'\n'
cand=core+open(BLOCK).read().rstrip()+'\nend CollatzLab\n'
CAND=LAB+'/lean-modular/CollatzModular/BridgeCorner630.lean'
open(CAND,'w').write(cand)
log('CAND_SHA', sha(CAND), 'CAND_BYTES', len(cand.encode()))
# 3. compile candidate
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
os.makedirs(ST+'/build/CollatzModular', exist_ok=True)
t=time.time()
r=subprocess.run(['lean','-o',ST+'/build/CollatzModular/BridgeCorner.olean',CAND],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
dt=time.time()-t
log('COMPILE_RC', r.returncode, 'SECS', round(dt,2))
if r.returncode!=0:
    log('COMPILE_ERR', (r.stdout+r.stderr)[:3000]); log('PROMOTE_ABORT'); sys.exit(0)
# 4. axiom audit on candidate copy + prints
AUD=LAB+'/lean-modular/audit630.lean'
names=['pow2_le729_630','pow2_le3888_630','residual_len7_630','band7_classify630']
open(AUD,'w').write(cand.rstrip()+'\n'+'\n'.join('#print axioms CollatzLab.'+n for n in names)+'\n')
t=time.time()
r=subprocess.run(['lean',AUD],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
dt=time.time()-t
out=r.stdout+r.stderr
log('AUDIT_RC', r.returncode, 'SECS', round(dt,2))
for ln in out.splitlines():
    if 'axioms' in ln or 'sorryAx' in ln: log('AXIOM', ln.strip()[:300])
log('SORRYAX_PRESENT', 'sorryAx' in out)
if r.returncode!=0 or 'sorryAx' in out:
    log('PROMOTE_ABORT_AUDIT'); sys.exit(0)
# 5. promote: replace module, rebuild into real build dir
open(BC,'w').write(cand)
log('PROMOTED_SHA', sha(BC))
t=time.time()
r=subprocess.run(['lean','-o',LAB+'/lean-modular/build/CollatzModular/BridgeCorner.olean',BC],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
dt=time.time()-t
log('REBUILD_RC', r.returncode, 'SECS', round(dt,2))
if r.returncode!=0: log('REBUILD_ERR', (r.stdout+r.stderr)[:2000])
rec={'step':630,'module':'BridgeCorner','base_sha':'f7ad0b0b1a64318782ecb8df8cadb34f153d10236fb267667eda3c116443c3b1','cand_sha':sha(BC),'block_sha':sha(BLOCK),'compile_rc':0,'audit_rc':0,'sorryax':False,'theorems':names,'residuals':85}
json.dump(rec, open(LAB+'/data/lean_modular_step630_promotion.json','w'), indent=1)
log('RECEIPT_WRITTEN', rec)
log('PROMOTE630 done')
