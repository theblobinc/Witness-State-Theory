
import os, json, re
LAB2='/datastore2/xavi-wg/math/wst-collatz-lab'
prev=json.load(open(LAB2+'/data/band9_split641.json'))
cand=prev['candidate']; lines=open(cand).read().split('\n')
thms=[]
for i,l in enumerate(lines,1):
    m=re.match(r'\s*(theorem|lemma)\s+(\S+)', l)
    if m: thms.append((i,m.group(2)))
target='band9_classify633'
ti=[t for t in thms if t[1]==target]
res={'candidate':cand,'target_found':bool(ti)}
if ti:
    start=ti[0][0]; idx=thms.index(ti[0])
    end=(thms[idx+1][0]-1) if idx+1<len(thms) else len(lines)
    body='\n'.join(lines[start-1:end])
    refs=sorted(set(re.findall(r'\b(band\d+_\w+|bridge\w*|corner\w*)\b', body, flags=re.I)))
    res.update({'start_line':start,'end_line':end,'span_lines':end-start+1,'body_sha_hint':body[:80],
      'sorry_in_body':body.count('sorry'),'internal_refs_sample':refs[:40],
      'prev_theorem':thms[idx-1] if idx>0 else None,'next_theorem':thms[idx+1] if idx+1<len(thms) else None,
      'extraction_plan':'Standalone file: header imports from BridgeCorner637.lean preamble (lines 1..first theorem-1) + prev/next dependency theorems if referenced + target theorem alone; compile alone; if rc0 with same axioms, band-9 promotion proceeds theorem-by-theorem for remaining timeouts (all inside this one theorem per run641, so this extraction IS the repair).'})
open(LAB2+'/data/band9_extract642.json','w').write(json.dumps(res))
print('BAND9EXTRACT642', json.dumps(res)[:950])
