# SPDX-License-Identifier: MIT
"""Independent WCAS local witness-preserving synthesis pilot."""
import csv, json, hashlib, sys, time, concurrent.futures
from pathlib import Path
ROOT=Path(__file__).resolve().parent
PRIZE=ROOT.parent/'wst-prize-lab'
sys.path.insert(0,str(PRIZE/'src'))
from verifier import verify_program
def digest(b): return hashlib.sha256(b).hexdigest()
def okay(s,t,l,p):
    try: return verify_program(s,t,l,p)['valid']
    except Exception: return False
def step(r,ins):
    op,a,b,d=ins
    x,y=r[a],r[b]
    if op=='+': z=x+y
    elif op=='-': z=x-y
    elif op=='*': z=x*y
    elif op=='/' and y and x%y==0: z=x//y
    else: raise ValueError('invalid operation')
    r[d]=z
    return z
def analyze(s,t,p):
    r=s+[None]*(48-len(s)); states=[r.copy()]; seen=set(s)&t; coverage=[seen.copy()]
    for ins in p:
        z=step(r,ins)
        if z in t: seen.add(z)
        states.append(r.copy());coverage.append(seen.copy())
    live=[set() for _ in range(len(p)+1)]
    for i in range(len(p)-1,-1,-1):
        _,a,b,d=p[i]; live[i]=(live[i+1]-{d})|{a,b}
    return states,coverage,live
def synth(r,z,d,limit):
    if not 0<z<=limit: return None
    idx={v:i for i,v in enumerate(r) if v is not None}
    for x,a in idx.items():
        for op,y in (('+',z-x),('-',x-z),('/',x//z if x%z==0 else 0)):
            if y in idx and (op!='/' or y>0): return [op,a,idx[y],d]
        if x and z%x==0 and z//x in idx: return ['*',a,idx[z//x],d]
    return None
def optimize(s,t,l,p,w):
    t=set(t); current=p[:]; cert=[]
    for round in range(3):
        st,cv,live=analyze(s,t,current); patches=[];i=0
        while i+w<=len(current):
            j=i+w; a,b=st[i],st[j]
            changed=[d for d in live[j] if a[d]!=b[d]]
            required=cv[j]-cv[i]
            if len(changed)==1:
                d=changed[0]; z=b[d]
            elif not changed and len(required)==1:
                d=next((d for d in range(48) if d not in live[j]),None); z=next(iter(required))
                if d is None: i+=1;continue
            else: i+=1;continue
            if z is None or not required.issubset({z}): i+=1;continue
            ins=synth(a,z,d,l)
            if ins is None: i+=1;continue
            patches.append((i,j,ins));i=j
        if not patches: break
        # Compose only after validating whole program, as removing dead values may alter later synth operands.
        accepted=0
        for i,j,ins in reversed(patches):
            proposed=current[:i]+[ins]+current[j:]
            if okay(s,list(t),l,proposed):
                cert.append({'round':round,'index':i,'before':current[i:j],'after':[ins]})
                current=proposed;accepted+=1
        if not accepted: break
    return current,cert
def run_lane(w,rows,source_hash):
    started=time.monotonic();out=[]; stats={'window':w,'tested':0,'improved':0,'saved':0,'baseline_steps':0,'invalid_baseline':0,'invalid_candidate':0}
    for pid,s,t,l,p in rows:
        if not okay(s,t,l,p): stats['invalid_baseline']+=1;continue
        stats['tested']+=1;stats['baseline_steps']+=len(p)
        q,cert=optimize(s,t,l,p,w)
        if not okay(s,t,l,q):stats['invalid_candidate']+=1;continue
        if len(q)<len(p):
            stats['improved']+=1;stats['saved']+=len(p)-len(q)
            out.append({'id':pid,'source_sha256':source_hash,'old_steps':len(p),'new_steps':len(q),'program':q,'witnesses':cert})
    stats['seconds']=round(time.monotonic()-started,3);stats['source_sha256']=source_hash
    (ROOT/'prize-candidates'/f'window{w}.json').write_text(json.dumps(out,separators=(',',':')))
    (ROOT/'results'/f'window{w}.json').write_text(json.dumps(stats,indent=2))
    return stats
def main():
    raw=(PRIZE/'submissions/submission_best.csv').read_bytes(); h=digest(raw)
    puzzle_raw=(PRIZE/'data/puzzles.csv').read_bytes()
    import io
    ps={r['id']:r for r in csv.DictReader(io.StringIO(puzzle_raw.decode()))}
    programs={r['id']:json.loads(r['program']) for r in csv.DictReader(io.StringIO(raw.decode()))}
    assert len(programs)==1000 and set(ps)==set(programs)
    # fixed deterministic high-cost cohort; both lanes test identical rows
    ids=sorted(programs,key=lambda i:(-len(programs[i]),i))[:20]
    rows=[(i,json.loads(ps[i]['starting_values']),json.loads(ps[i]['targets']),int(ps[i]['value_limit']),programs[i]) for i in ids]
    meta={'source_sha256':h,'puzzles_sha256':digest(puzzle_raw),'all_programs':len(programs),'all_instruction_count':sum(map(len,programs.values())),'cohort':ids,'verifier_sha256':digest((PRIZE/'src/verifier.py').read_bytes()),'scope':'local candidates only; no promotion or network submission'}
    (ROOT/'benchmarks'/'snapshot.json').write_text(json.dumps(meta,indent=2))
    with concurrent.futures.ProcessPoolExecutor(max_workers=2) as pool:
        tasks=[pool.submit(run_lane,w,rows,h) for w in (2,3)]
        results=[f.result() for f in tasks]
    print(json.dumps({'snapshot':meta,'lanes':results},separators=(',',':')))
if __name__=='__main__': main()
