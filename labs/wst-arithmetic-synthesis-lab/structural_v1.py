# SPDX-License-Identifier: MIT
"""Local quotient diagnostics and register-orbit retrieval from the shared index.
No new motif library; every transplant is a proposed exact arithmetic edit.
"""
import json,re,itertools
from pathlib import Path
from functools import lru_cache
from collections import defaultdict,deque
import pilot
INDEX=pilot.ROOT.parent.parent/'corpus'/'corpus-index'/'store'

@lru_cache(maxsize=16)
def op_table(m):
    # Relax bounded positive exact arithmetic to residue classes. Division
    # uses a relation, including non-units, not a modular inverse assumption.
    return [[sum(1<<z for z in ({(a+b)%m,(a-b)%m,(a*b)%m}|{z for z in range(m) if b*z%m==a})) for b in range(m)] for a in range(m)]

def quotient_one(s,t,m,cap=1500):
    start=sum(1<<x for x in {v%m for v in s})
    goal=sum(1<<x for x in {v%m for v in t})
    trivial=(goal&~start).bit_count()
    if not trivial:return {'modulus':m,'bound':0,'exact_relaxed':True,'states':1}
    table=op_table(m);q=deque([(start,0)]);seen={start}
    while q:
        A,d=q.popleft()
        if goal&A==goal:return {'modulus':m,'bound':d,'exact_relaxed':True,'states':len(seen)}
        vals=[x for x in range(m) if A>>x&1];outputs=0
        for a in vals:
            for b in vals:outputs|=table[a][b]
        new=outputs&~A
        while new:
            bit=new&-new;new^=bit;B=A|bit
            if B in seen:continue
            if len(seen)>=cap:
                # Fully safe fallback; never mistake cutoff for infeasibility.
                return {'modulus':m,'bound':trivial,'exact_relaxed':False,'states':len(seen)}
            seen.add(B);q.append((B,d+1))
    return {'modulus':m,'bound':trivial,'exact_relaxed':False,'states':len(seen)}

def quotient(s,t,L,p):
    rows=[quotient_one(s,t,m) for m in (7,11,12,13,16,17,19)]
    base=len(set(t)-set(s))
    # Combine by max because arithmetic operations are shared, never sum.
    return {'bound':max([base]+[x['bound'] for x in rows]),'target_base':base,
            'projections':rows,'pruning_enabled':False,'cost':len(p)}

def canon(p):
    reg={};shape=[]
    for o,a,b,d in p:
        shape.append((o,*[reg.setdefault(x,len(reg)) for x in (a,b,d)]))
    return tuple(shape),reg

def motif_rows():
    # Read exact candidate records from the existing shared corpus only.
    manifest='witnesses/prize_programs_motif_handoff/meta.jsonl'
    docs=str(pilot.ROOT/'recursive-state')+'/motif-'
    import hashlib
    pats=defaultdict(list);count=0;seen=set()
    if (INDEX/'.cycle.lock').exists():return pats,0
    with (INDEX/'chunks_meta.jsonl').open() as f:
        for line in f:
            m=json.loads(line)
            if m.get('corpus')!='wcas-motifs' or m.get('kind')!='first-party-replay-candidate-motif':continue
            path=m.get('source_path','');text=m['text']
            if hashlib.sha256(text.strip().encode()).hexdigest()!=m['chunk_id']:continue
            pairs=[]
            if path.endswith(manifest):
                match=re.search(r'Before (\[.*?\]), after (\[.*?\])\.',text)
                if match:pairs.append(tuple(map(json.loads,match.groups())))
            elif path.startswith(docs):
                # Existing recursive witness Markdown emits one JSON object per patch.
                for line in text.splitlines():
                    i=line.find('{')
                    if i<0:continue
                    try: obj,_=json.JSONDecoder().raw_decode(line[i:])
                    except (ValueError,TypeError):continue
                    if isinstance(obj,dict) and 'before' in obj and 'after' in obj:
                        pairs.append((obj['before'],obj['after']))
            for before,after in pairs:
                if not before or len(after)>=len(before):continue
                if any(not isinstance(ins,list) or len(ins)!=4 or ins[0] not in '+-*/' or any(type(x)!=int or not 0<=x<48 for x in ins[1:]) for ins in before+after):continue
                k,reg=canon(before);count+=1
                if any(x not in reg for ins in after for x in ins[1:]):continue
                normalized=(k,tuple((ins[0],*(reg[x] for x in ins[1:])) for ins in after))
                if normalized in seen:continue
                seen.add(normalized);pats[k].append((before,after,m['chunk_id']))
    if (INDEX/'.cycle.lock').exists():return defaultdict(list),0
    return pats,count

def orbit(s,t,L,p):
    pats,count=motif_rows()
    if not count:return p,[],{'index_ready':False,'retrieved':0}
    t=set(t);st,cv,live=pilot.analyze(s,t,p);out=[];witness=[];i=0
    matches=attempts=0
    widths=sorted({len(x) for x in pats},reverse=True)
    while i<len(p):
        found=False
        for width in widths:
            j=i+width
            if j>len(p):continue
            k,to=canon(p[i:j])
            for before,after,cid in pats.get(k,()):
                matches+=1
                _,fr=canon(before);rev={v:k for k,v in to.items()}
                mapping={x:rev[v] for x,v in fr.items()}
                cand=[[o,mapping[a],mapping[b],mapping[d]] for o,a,b,d in after]
                inputs=set();written=set()
                for o,a,b,d in cand:
                    inputs|={a,b}-written;written.add(d)
                if not inputs<=live[i]:continue
                attempts+=1;r=st[i].copy();seen=set()
                try:
                    for ins in cand:
                        z=pilot.step(r,ins)
                        if not 1<=z<=L:raise ValueError()
                        seen.add(z)
                except (ValueError,TypeError):continue
                if any(r[d]!=st[j][d] for d in live[j]) or not cv[j]-cv[i]<=seen:continue
                out+=cand;witness.append({'index':i,'before':p[i:j],'after':cand,'new_targets':sorted(cv[j]-cv[i]),'live_out':sorted(live[j]),'motif_chunk_id':cid})
                i=j;found=True;break
            if found:break
        if not found:out.append(p[i]);i+=1
    return out,witness,{'index_ready':True,'retrieved':count,'transferable_templates':sum(map(len,pats.values())),'orbit_matches':matches,'attempts':attempts}
