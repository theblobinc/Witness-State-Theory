
import os, json, re, hashlib, subprocess, time
LAB2='/datastore2/xavi-wg/math/wst-collatz-lab'; ST2=LAB2+'/staging645'
cand=LAB2+'/lean-modular/CollatzModular/BridgeCorner637.lean'
src=open(cand).read(); lines=src.split('\n')
# declaration index: name -> start line idx
decl={}
decl_re=re.compile(r'^(theorem|lemma|def|instance|structure|abbrev)\s+([A-Za-z0-9_\.\']+)')
for i,l in enumerate(lines):
    m=decl_re.match(l)
    if m: decl[m.group(2)]=i
def block(name):
    i=decl[name]
    j=i+1
    while j<len(lines) and not decl_re.match(lines[j]): j+=1
    return lines[i:j]
start,end=10033,12061
body=lines[start-1:end]
needed=set()
frontier=set(re.findall(r'[A-Za-z_][A-Za-z0-9_\.\']*', '\n'.join(body))) & set(decl)
frontier={n for n in frontier if not (start-1 <= decl[n] < end)}
closure=set()
rounds=[]
for rd in range(6):
    new=frontier-closure
    if not new: break
    rounds.append(sorted(new))
    closure|=new
    txt='\n'.join('\n'.join(block(n)) for n in new)
    frontier=(set(re.findall(r'[A-Za-z_][A-Za-z0-9_\.\']*', txt)) & set(decl)) - closure
    frontier={n for n in frontier if not (start-1 <= decl[n] < end)}
# preamble: lines before first decl + harvested set_option lines
first_thm=min(decl.values())
preamble=lines[:first_thm]
opts=[l for l in lines[:10032] if l.strip().startswith('set_option')]
if not any('maxRecDepth' in l for l in opts): opts.append('set_option maxRecDepth 8192')
parts=preamble+['-- harvested set_option lines (run645)']+opts+['']
# emit closure blocks in file order
for n in sorted(closure, key=lambda n: decl[n]):
    parts+=block(n)+['']
parts+=body+['','#print axioms band9_classify633','']
os.makedirs(ST2+'/build',exist_ok=True)
extpath=LAB2+'/lean-modular/CollatzModular/Band9Dep645.lean'
ext='\n'.join(parts)
open(extpath,'w').write(ext)
sha=hashlib.sha256(ext.encode()).hexdigest()
env=dict(os.environ); env['LEAN_PATH']=LAB2+'/lean-modular/build'
t0=time.time()
try:
    r=subprocess.run(['lean','-o',ST2+'/build/Band9Dep645.olean',extpath],capture_output=True,text=True,env=env,timeout=3300,cwd=LAB2+'/lean-modular')
    rc=r.returncode; out=(r.stdout or '')[-1800:]; err=(r.stderr or '')[-1800:]
except subprocess.TimeoutExpired:
    rc=-9; out=''; err='TIMEOUT 3300s'
res={'candidate':cand,'extraction':extpath,'ext_sha256':sha,'closure_names':sorted(closure),'rounds':rounds,
     'body_lines':[start,end],'rc':rc,'elapsed_s':round(time.time()-t0,1),'stdout_tail':out,'stderr_tail':err}
open(LAB2+'/data/band9_dep645.json','w').write(json.dumps(res))
print('BAND9DEP645 rc=%s elapsed=%.0fs closure=%s sha=%s'%(rc,time.time()-t0,sorted(closure),sha[:16]))
print('OUT', out[-800:]); print('ERR', err[-800:])
