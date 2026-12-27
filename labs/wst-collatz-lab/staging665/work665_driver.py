
import os, json, hashlib, subprocess, time, re, glob, shutil
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
CM=LAB+'/lean-modular/CollatzModular'
env=dict(os.environ); env['LEAN_PATH']=LAB+'/lean-modular/build'
batch=json.load(open(LAB+'/data/band9_batch664.json'))
ok=sorted(k for k,v in batch.items() if v['rc']==0)
receipt={}
for cand in ok:
    candp=os.path.join(CM,cand)
    txt=open(candp).read()
    m=re.search(r'^theorem\s+(\S+)', txt, re.M)
    thm=m.group(1) if m else None
    csha=hashlib.sha256(open(candp,'rb').read()).hexdigest()
    chk=os.path.join(LAB+'/staging665','axchk_'+cand)
    open(chk,'w').write(txt+'\n#print axioms '+thm+'\n')
    body=re.sub(r'--.*','',txt); body=re.sub(r'/-.*?-/','',body,flags=re.S)
    nosorry=('sorry' not in body) and ('admit' not in body)
    t0=time.time()
    try:
        q=subprocess.run(['lean',chk],capture_output=True,text=True,env=env,timeout=3000,cwd=LAB+'/lean-modular')
        out=(q.stdout or '')+(q.stderr or ''); rc=q.returncode
    except subprocess.TimeoutExpired:
        out='TIMEOUT'; rc=-9
    axok=(rc==0) and ('sorryAx' not in out) and nosorry
    entry={'candidate':cand,'candidate_sha256':csha,'theorem':thm,'axiom_rc':rc,'elapsed':round(time.time()-t0,1),'sorryAx_present':'sorryAx' in out,'nosorry_token':nosorry,'axiom_tail':out[-400:],'axiom_pass':axok}
    if axok:
        orig=cand.replace('_664.lean','.lean'); origp=os.path.join(CM,orig)
        before=hashlib.sha256(open(origp,'rb').read()).hexdigest() if os.path.exists(origp) else None
        bak=origp+'.orig665'
        if os.path.exists(origp) and not os.path.exists(bak): shutil.copyfile(origp,bak)
        shutil.copyfile(candp,origp)
        after=hashlib.sha256(open(origp,'rb').read()).hexdigest()
        entry.update({'promoted_to':orig,'orig_sha_before':before,'promoted_sha256':after,'hash_match':after==csha,'backup':os.path.basename(bak)})
    receipt[cand]=entry
    open(LAB+'/data/band9_promotion665.json','w').write(json.dumps(receipt,indent=1))
# completeness audit across Band9 residual files
audit={}
for p in sorted(glob.glob(CM+'/Band9Residual*.lean')):
    if '_66' in os.path.basename(p): continue
    lines=open(p).read().split('\n')
    nonempty=[l for l in lines if l.strip()]
    last=nonempty[-1] if nonempty else ''
    trunc = last.strip()=='|' or (last.lstrip().startswith('|') and last.rstrip().endswith('=>'))
    audit[os.path.basename(p)]={'lines':len(lines),'truncated_tail':bool(trunc),'last_line':last[:90]}
open(LAB+'/data/band9_audit665.json','w').write(json.dumps(audit,indent=1))
# emitter location
emitters=[x for x in glob.glob(LAB+'/**/*.py',recursive=True) if 'emit' in os.path.basename(x).lower() or 'band9dep' in os.path.basename(x)]
open(LAB+'/data/band9_emitters665.json','w').write(json.dumps(emitters,indent=1))
open(LAB+'/staging665/work665.done','w').write('done')
