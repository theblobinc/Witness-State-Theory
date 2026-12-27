# SPDX-License-Identifier: MIT
"""Concrete value e-class / shared-hub extraction pilot. Not symbolic e-graph saturation."""
import synthesis_v2 as v2,pilot,csv,json,io,time
from pathlib import Path
ROOT=Path(__file__).resolve().parent
original=v2.search
def joint(r,end,live,required,observed,limit,deep):
    changed=[(d,end[d]) for d in sorted(live) if r[d]!=end[d]]
    if len(changed)>2 or len(required)>2 or any(z is None for d,z in changed):return original(r,end,live,required,observed,limit,False)
    dead=[d for d in range(48) if d not in live];dead.sort(key=lambda d:(r[d] is not None,d))
    goals=changed[:]
    for z in sorted(required-{v for _,v in changed}):
        free=next((d for d in dead if d not in {a for a,_ in goals}),None)
        if free is None:return original(r,end,live,required,observed,limit,False)
        goals.append((free,z))
    fast=original(r,end,live,required,observed,limit,False)
    if fast is not None or len(goals)!=2:return fast
    vals={x for x in r if x is not None}; (d,a),(e,b)=goals
    if not a or not b:return None
    # Intersection of inverse neighborhoods: both outputs can be produced
    # directly using the same intermediate and a live input, or hub twice.
    hubs=set(v2.inverse(a,vals,limit)) & set(v2.inverse(b,vals,limit))
    hubs-=vals
    for h in sorted(hubs,key=lambda x:(x not in observed,x)):
        for k in [x for x in dead if x not in (d,e)][:2]:
            x=pilot.synth(r,h,k,limit)
            if not x:continue
            rr=r.copy();pilot.step(rr,x)
            for out1,out2 in ((goals[0],goals[1]),(goals[1],goals[0])):
                z=rr.copy();y=pilot.synth(z,out1[1],out1[0],limit)
                if not y:continue
                v=pilot.step(z,y)
                u=pilot.synth(z,out2[1],out2[0],limit)
                if not u:continue
                w=pilot.step(z,u)
                if all(0<n<=limit for n in (h,v,w)) and required<={h,v,w} and all(z[j]==end[j] for j in live):
                    return [x,y,u]
    return None
def smoke():
    r=[2,3,5]+[None]*45;end=r.copy();end[3]=14;end[4]=21
    q=joint(r,end,{0,1,2,3,4},{14,21},[7],100,False)
    assert q and len(q)==3
    z=r.copy();assert all(0<pilot.step(z,i)<=100 for i in q)
    assert z[3:5]==[14,21]
    assert joint(r,end,{0,1,2,3,4},{14,21},[7],20,False) is None
def main():
    smoke();v2.search=joint
    out=ROOT/'joint-hub-pilot';out.mkdir(exist_ok=False);v2.OUT=out
    raw=(pilot.PRIZE/'submissions/submission_best.csv').read_bytes();h=pilot.digest(raw)
    ps={x['id']:x for x in csv.DictReader((pilot.PRIZE/'data/puzzles.csv').open())}
    orig={x['id']:json.loads(x['program']) for x in csv.DictReader(io.StringIO(raw.decode()))}
    # Use latest authoritative snapshot, select deterministic highest cost cohort.
    ids=sorted(orig,key=lambda i:(-len(orig[i]),i))[:20]
    rows=[(i,json.loads(ps[i]['starting_values']),json.loads(ps[i]['targets']),int(ps[i]['value_limit']),orig[i],orig[i]) for i in ids]
    (out/'snapshot.json').write_text(json.dumps({'source_sha256':h,'puzzle_ids':ids,'scope':'concrete bounded two-output hub pilot; no automatic promotion'},indent=2))
    print(json.dumps(v2.lane('joint',(7,6,5,4),False,rows,h)))
if __name__=='__main__':main()
