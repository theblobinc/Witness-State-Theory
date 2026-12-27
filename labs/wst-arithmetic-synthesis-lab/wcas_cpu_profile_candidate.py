# SPDX-License-Identifier: MIT
"""Candidate fixed WCAS CPU profile; no signer, client or deployment authority."""
from pathlib import Path
import base64,gzip,hashlib,json,sys
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent.parent/'ops_agent'))
import cpu_job_admission_v1 as base
SCHEMA='xavi.wg.wcas-cpu-intent/v1'
SOURCES={'wst-arithmetic-synthesis-lab/crosslab_adapters.py':'399b7e5cb02aa4dcf5f3ac38cf9aa3d33d68cd725c3705c48e0b9332634f5831','wst-collatz-lab/src/collatz_witness.py':'0a1c225827ed52ec460cf68d84fb39bf990ef8f1c372232fe0942a224bf53e64'}
EXPECTED='ac8537f1352fd59e615104cdf515800ca555e53aed090b0162d7c1900067c145'
def sha(b):return hashlib.sha256(b).hexdigest()
def canonical(x):return json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
def source():
    items={}
    for rel,h in SOURCES.items():
        b=(ROOT.parent/rel).read_bytes()
        if sha(b)!=h:raise ValueError('source drift '+rel)
        items[rel]=base64.b64encode(gzip.compress(b,mtime=0)).decode()
    return """from pathlib import Path
import base64,gzip,hashlib,json,sys,tempfile,os
items="""+repr(items)+"""
expected="""+repr(SOURCES)+"""
with tempfile.TemporaryDirectory(dir='/tmp') as d:
 root=Path(d)
 for rel,encoded in items.items():
  b=gzip.decompress(base64.b64decode(encoded,validate=True));assert hashlib.sha256(b).hexdigest()==expected[rel]
  p=root/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
 sys.path.insert(0,str(root/'wst-arithmetic-synthesis-lab'))
 import crosslab_adapters as a
 def stable(x):return json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
 x=stable(a.local(77));y=stable(a.local(77));assert x==y
 for rel,h in expected.items():assert hashlib.sha256((root/rel).read_bytes()).hexdigest()==h
 digest=hashlib.sha256(x).hexdigest();assert digest=="""+repr(EXPECTED)+"""
 print(json.dumps({'schema':'wcas-cpu-observation/v1','case':77,'node':os.environ['XAVI_NODE_NAME'],'source_sha256':expected,'measurement_sha256':digest,'fresh_revalidation_sha256':digest,'authority':'none','production_eligible':False}))
"""
def intent():
    b={'schema':SCHEMA,'workload':'wcas-pinned-quotient-replay-v1','controller_scope':'wcas-only-new-enrollment-required','target_node':'vm1.theblobinc.com','source_sha256':SOURCES,'code_sha256':sha(source().encode()),'expected_measurement_sha256':EXPECTED,'cpu_millis':250,'memory_mib':128,'deadline_seconds':40,'image':base.IMAGE,'namespace':base.NAMESPACE,'external_submission':False,'production_eligible':False,'authority':'none'}
    return {**b,'intent_sha256':sha(canonical(b))}
def validate(s):
    if canonical(s)!=canonical(intent()):raise ValueError('WCAS profile not exact allowlisted intent')
def manifest(s):
    validate(s);m=base.manifest(base.intent('vm1','wcas-profile-v1',250,128,40));record,job=m['items'];ident=s['intent_sha256']
    record['metadata']['name']='xavi-wcas-intent-'+ident[:21];job['metadata']['name']='xavi-wcas-cpu-'+ident[:22]
    for obj in (record,job,job['spec']['template']):
        obj['metadata']['labels']['xavi.wg/intentsha']=ident[:32];obj['metadata']['annotations']['xavi.wg/intent-sha256']=ident;obj['metadata']['annotations']['xavi.wg/schema']=SCHEMA
        if 'xavi.wg/code-sha256' in obj['metadata']['annotations']:obj['metadata']['annotations']['xavi.wg/code-sha256']=s['code_sha256']
    record['data']['intent.json']=canonical(s).decode()
    job['spec']['template']['spec']['containers'][0]['command']=['python','-I','-B','-c',source()]
    return m
def test():
    s=intent();validate(s)
    for k,v in [('target_node','tbi-production-3'),('code_sha256','0'*64),('deadline_seconds',3600),('production_eligible',True),('controller_scope','wgsfm')]:
        bad={**s,k:v};bad['intent_sha256']=sha(canonical({x:y for x,y in bad.items() if x!='intent_sha256'}))
        try:validate(bad)
        except ValueError:pass
        else:raise AssertionError('mutated intent accepted '+k)
    m=manifest(s);p=m['items'][1]['spec']['template']['spec']
    assert p['automountServiceAccountToken'] is False and p['containers'][0]['securityContext']['readOnlyRootFilesystem']
    assert p['nodeSelector']=={'kubernetes.io/hostname':'vm1.theblobinc.com'}
    (ROOT/'recursive-state/wcas-cpu-profile-candidate.json').write_text(json.dumps({'intent':s,'manifest':m,'authority':'none','status':'candidate-not-deployed'},indent=2)+'\n')
    print('PASS pinned profile five mutations rejected native restricted template retained',s['intent_sha256'])
if __name__=='__main__':test()
