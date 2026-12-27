
import os, json, re
LAB2='/datastore2/xavi-wg/math/wst-collatz-lab'
cand=None
for root,dirs,files in os.walk(LAB2+'/staging637'):
    for f in files:
        if '637' in f and f.endswith('.lean'): cand=os.path.join(root,f)
print('CAND', cand)
res={'candidate':cand}
if cand:
    lines=open(cand).read().split('\n')
    res['total_lines']=len(lines)
    thms=[]
    for i,l in enumerate(lines,1):
        m=re.match(r'\s*(theorem|lemma)\s+(\S+)', l)
        if m: thms.append((i,m.group(2)))
    res['n_theorems']=len(thms)
    timeout_lines=[10874,10875,12055]
    res['timeout_context']=[]
    for tl in timeout_lines:
        near=[t for t in thms if t[0]<=tl]
        res['timeout_context'].append({'line':tl,'enclosing':near[-1] if near else None,'text':lines[tl-1][:120] if tl<=len(lines) else ''})
    # split plan: partition theorems into 3 sequential chunks by line count thirds, timeout-enclosing theorems isolated in their own chunk
    iso=set(tc['enclosing'][1] for tc in res['timeout_context'] if tc['enclosing'])
    res['isolated_timeout_theorems']=sorted(iso)
    res['split_plan']='chunk A: theorems before first timeout-enclosing; chunk B: each timeout-enclosing theorem alone; chunk C: remainder. Compile B chunks individually first.'
open(LAB2+'/data/band9_split641.json','w').write(json.dumps(res))
print('BAND9SPLIT641', json.dumps(res)[:900])
