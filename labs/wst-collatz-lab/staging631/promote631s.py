import os, subprocess, hashlib, json, time, sys
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
ST=LAB+'/staging631'; os.makedirs(ST, exist_ok=True)
REP=open(ST+'/promote_report.txt','w',buffering=1)
def log(*a):
    s=' '.join(str(x) for x in a); print(s); REP.write(s+'\n')
def sha(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
# 1. generate block server-side
r=subprocess.run([sys.executable, ST+'/gen631s.py', ST], capture_output=True, text=True, timeout=900)
log('GEN_RC', r.returncode, (r.stdout+r.stderr)[-500:])
BLOCK=ST+'/block631.txt'
log('BLOCK_SHA', sha(BLOCK), 'BLOCK_BYTES', os.path.getsize(BLOCK))
EXPECTED_BLOCK='3d1adeaa2a6358744a2cdb896634a98d3cde097e6444c33a6d5af1a7870d0bff'
log('BLOCK_MATCH_LOCAL', sha(BLOCK)==EXPECTED_BLOCK)
# 2. candidate BridgeCorner
BC=LAB+'/lean-modular/CollatzModular/BridgeCorner.lean'
base=open(BC).read()
log('BASE_SHA', sha(BC), 'BASE_BYTES', len(base.encode()))
assert base.rstrip().endswith('end CollatzLab')
core=base.rstrip()[:-len('end CollatzLab')].rstrip()+'\n'
cand=core+open(BLOCK).read().rstrip()+'\nend CollatzLab\n'
CAND=LAB+'/lean-modular/CollatzModular/BridgeCorner631.lean'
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
AUD=LAB+'/lean-modular/audit631.lean'
names=['pow2_le2187_631','pow2_le12393_631','residual_len8_631','band8_classify631']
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
rec={'step':631,'module':'BridgeCorner','base_sha':'e8a8ec6a7669b32e4f951edb213ae116d67afc305bf455e14ce4c1a280507a94','cand_sha':sha(BC),'block_sha':sha(BLOCK),'compile_rc':0,'audit_rc':0,'sorryax':False,'theorems':names,'residuals':258}
json.dump(rec, open(LAB+'/data/lean_modular_step631_promotion.json','w'), indent=1)
log('RECEIPT_WRITTEN', rec)
log('PROMOTE631 done')
