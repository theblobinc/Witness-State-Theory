# SPDX-License-Identifier: MIT
"""WCAS v2: guarded one/two-step inverse synthesis on live-out windows."""
import pilot, csv, json, io, time, math, multiprocessing, concurrent.futures
from pathlib import Path
ROOT=Path(__file__).resolve().parent
OUT=ROOT/'v2-benchmark'
def inverse(z,vals,limit):
    # All x giving z=x+y, x-y, y-x, x*y, x/y, y/x, x*x or x+x.
    candidates=set()
    for y in vals:
        candidates.update((z-y,z+y,y-z,z*y))
        if z%y==0:candidates.add(z//y)
        if y%z==0:candidates.add(y//z)
    q=math.isqrt(z)
    if q*q==z:candidates.add(q)
    if z%2==0:candidates.add(z//2)
    return sorted(x for x in candidates if 0<x<=limit)
def search(r,end,live,required,observed,limit,deep):
    changed=[(d,end[d]) for d in sorted(live) if r[d]!=end[d]]
    if len(changed)>2 or len(required)>2 or any(z is None for d,z in changed):return None
    # scratch candidates: prefer undefined/dead registers; do not overwrite live-out except explicitly assigned.
    dead=[d for d in range(48) if d not in live]
    dead.sort(key=lambda d:(r[d] is not None,d))
    def accept(seq):
        a=r.copy(); produced=set()
        try:
            for ins in seq:
                z=pilot.step(a,ins)
                if not 0<z<=limit:return False
                produced.add(z)
        except (ValueError,TypeError,ZeroDivisionError):return False
        return all(a[d]==end[d] for d in live) and required<=produced
    if not changed and not required:return []  # redundant computation only
    if len(changed)==1 and required<={changed[0][1]}:
        d,z=changed[0]; q=pilot.synth(r,z,d,limit)
        if q and accept([q]):return [q]
    elif not changed and len(required)==1 and dead:
        q=pilot.synth(r,next(iter(required)),dead[0],limit)
        if q and accept([q]):return [q]
    # Determine terminal values not already assigned to a live-out register.
    goals=changed[:]
    for z in sorted(required-{v for _,v in changed}):
        if not dead:return None
        goals.append((dead[0],z))
    if len(goals)>2:return None
    if len(goals)==2:
        for first,second in (goals,goals[::-1]):
            d,z=first;e,y=second
            a=pilot.synth(r,z,d,limit)
            if a is None:continue
            rr=r.copy();pilot.step(rr,a)
            b=pilot.synth(rr,y,e,limit)
            if b and accept([a,b]):return [a,b]
        return None
    if len(goals)!=1:return None
    d,z=goals[0]
    # First try intermediates already observed in the original local trace,
    # then solve the inverse equations for the second instruction.
    vals={v for v in r if v is not None}
    guesses=list(dict.fromkeys(x for x in observed if x is not None and x not in vals))
    if deep:
        guesses+= [x for x in inverse(z,vals,limit) if x not in vals and x not in guesses]
    scratch=list(dict.fromkeys(dead[:2]+[d]))
    for x in guesses:
        for k in scratch:
            a=pilot.synth(r,x,k,limit)
            if not a:continue
            rr=r.copy();pilot.step(rr,a)
            b=pilot.synth(rr,z,d,limit)
            if b and accept([a,b]):return [a,b]
    return None
def sweep(s,t,l,p,widths,deep):
    t=set(t); now=p[:]; witnesses=[]
    for rnd in range(2):
        st,cv,live=pilot.analyze(s,t,now)
        r=s+[None]*(48-len(s));seen=set(s)&t; out=[]; i=0;saved=0
        while i<len(now):
            found=False
            for w in widths:
                j=i+w
                if j>len(now):continue
                required=cv[j]-seen
                observed=[st[k+1][now[k][3]] for k in range(i,j)]
                q=search(r,st[j],live[j],required,observed,l,deep)
                if q is None or len(q)>=w:continue
                witnesses.append({'round':rnd,'index':i,'before':now[i:j],'after':q,'live_out':sorted(live[j]),'new_targets':sorted(required)})
                for ins in q:
                    z=pilot.step(r,ins)
                    if z in t:seen.add(z)
                out.extend(q);saved+=w-len(q);i=j;found=True;break
            if not found:
                z=pilot.step(r,now[i])
                if z in t:seen.add(z)
                out.append(now[i]);i+=1
        if not pilot.okay(s,list(t),l,out):raise RuntimeError('whole-program replay failed')
        now=out
        if not saved:break
    return now,witnesses
def lane(name,widths,deep,rows,h):
    begin=time.monotonic(); report={'lane':name,'widths':widths,'deep':deep,'tested':0,'improved_over_seed':0,'saved_over_seed':0,'total_saved_vs_incumbent':0,'invalid':0}
    results=[]
    for pid,s,t,l,orig,seed in rows:
        if not pilot.okay(s,t,l,orig) or not pilot.okay(s,t,l,seed):raise ValueError('bad seed '+pid)
        p,w=sweep(s,t,l,seed,widths,deep)
        assert pilot.okay(s,t,l,p) and len(p)<=len(seed)
        report['tested']+=1
        if len(p)<len(seed):report['improved_over_seed']+=1;report['saved_over_seed']+=len(seed)-len(p)
        if len(p)<len(orig):
            report['total_saved_vs_incumbent']+=len(orig)-len(p)
            results.append({'id':pid,'source_sha256':h,'old_steps':len(orig),'seed_steps':len(seed),'new_steps':len(p),'program':p,'witnesses':w})
    report['seconds']=round(time.monotonic()-begin,3)
    (OUT/f'{name}.json').write_text(json.dumps(results,separators=(',',':')))
    (OUT/f'{name}_receipt.json').write_text(json.dumps(report,indent=2))
    return report
def main():
    OUT.mkdir(exist_ok=False)
    raw=(pilot.PRIZE/'submissions/submission_best.csv').read_bytes();h=pilot.digest(raw)
    praw=(pilot.PRIZE/'data/puzzles.csv').read_bytes()
    ps={r['id']:r for r in csv.DictReader(io.StringIO(praw.decode()))}
    programs={r['id']:json.loads(r['program']) for r in csv.DictReader(io.StringIO(raw.decode()))}
    assert len(programs)==1000 and set(ps)==set(programs)
    prior=json.loads((ROOT/'full-benchmark/prize-candidates/best_of_full.json').read_text())
    seeds={z['id']:z['program'] for z in prior if z['source_sha256']==h}
    rows=[(i,json.loads(ps[i]['starting_values']),json.loads(ps[i]['targets']),int(ps[i]['value_limit']),programs[i],seeds.get(i,programs[i])) for i in sorted(programs)]
    (OUT/'snapshot.json').write_text(json.dumps({'source_sha256':h,'puzzles_sha256':pilot.digest(praw),'verifier_sha256':pilot.digest((pilot.PRIZE/'src/verifier.py').read_bytes()),'baseline':sum(map(len,programs.values())),'seed_savings':sum(len(q)-len(seeds.get(i,q)) for i,q in programs.items()),'scope':'isolated; no incumbent promotion'},indent=2))
    with concurrent.futures.ProcessPoolExecutor(max_workers=2,mp_context=multiprocessing.get_context('fork')) as pool:
        jobs=[pool.submit(lane,'observed',(6,5,4,3),False,rows,h),pool.submit(lane,'inverse',(4,3),True,sorted(rows,key=lambda row:(-len(row[5]),row[0]))[:40],h)]
        print(json.dumps([j.result() for j in jobs]))
if __name__=='__main__':main()
