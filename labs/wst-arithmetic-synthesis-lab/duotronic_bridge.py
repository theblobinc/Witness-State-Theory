# SPDX-License-Identifier: MIT
"""WCAS development evidence bridge to native Duotronic 5.3.18 identities/edges.

No gate IDs, signatures, trust activation, or production eligibility are fabricated.
This is a local non-authoritative graph overlay; original WCAS files are immutable.
"""
import sys,json,hashlib,os,time,uuid
from pathlib import Path
from datetime import datetime,timezone
ROOT=Path(__file__).resolve().parent;STATE=ROOT/'recursive-state'
CORPUS=Path('/datastore2/xavi-wg/corpus/witness_contract/v1.6 - Draft 5.3.18')
sys.path.insert(0,str(CORPUS/'executable/runtime'))
import evidence_graph_v5318 as g
from identity import canonical_bytes,duoid
OUT=STATE/'duotronic-overlay';OUT.mkdir(exist_ok=True)
def now():return datetime.now(timezone.utc).isoformat()
def cid(label,obj):return duoid('WCAS/LOCAL/'+label+'/v1',canonical_bytes(obj))
def atomic(p,data):
    raw=canonical_bytes(data)
    if p.exists():
        if p.read_bytes()!=raw:raise ValueError('immutable evidence mismatch')
        return
    tmp=p.with_name('.'+p.name+'.'+uuid.uuid4().hex+'.tmp')
    with tmp.open('wb') as f:f.write(raw);f.flush();os.fsync(f.fileno())
    try:os.link(tmp,p)
    finally:tmp.unlink(missing_ok=True)
# This is a stub local registry declaration, explicitly not a trust root.
registry={'profile':'WCAS-local-unsigned-development-registry/v1','authority':'disabled','trusted_principals':[],'production_eligible':False,
          'contract_descriptor_sha256':hashlib.sha256((CORPUS/'CANONICAL_CORPUS_v1_6_draft_5_3_18.json').read_bytes()).hexdigest()}
domain={'authority_namespace':'duotronic://authority/sandbox/wcas-local-development',
        'authority_profile':'sandbox-test-only','production_eligible':False,'trust_registry_snapshot_id':cid('REGISTRY',registry)}
rels=json.loads((CORPUS/'RELATION_REGISTRY_v1_6_draft_5_3_18.json').read_text())['relations']
safe={x['relation_type'] for x in rels if not x['authoritative']}
assert 'supports' in safe
def bridge(path):
    raw=path.read_bytes();r=json.loads(raw)
    if r.get('schema')!='wcas-local-crosslab-evidence-v1' or r.get('authority')!='none' or r.get('production_eligible') is not False:raise ValueError('source scope')
    if not r.get('fresh_revalidation_passed'):raise ValueError('not revalidated')
    m=r['measurement'];legacy=hashlib.sha256(json.dumps(m,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()
    if legacy!=r['measurement_sha256'] or legacy!=r['fresh_revalidation_sha256']:raise ValueError('legacy digest mismatch')
    source_sha=hashlib.sha256(raw).hexdigest();dest=OUT/(r['job']+'-'+source_sha[:12]+'.json')
    if dest.exists():return json.loads(dest.read_text())
    subject={**domain,'schema_version':'wcas-local-subject/v1','source_path':str(path),'source_sha256':source_sha,'job':r['job'],'domain':r['domain'],'source_hashes':r['source_hashes']}
    subject['content_id']=cid('SUBJECT',subject)
    result_id=cid('RESULT',m)
    # Legacy records do not retain separate fresh result bytes/times; identify
    # the recorded equal digest and explicitly do not claim a new invocation.
    original={**domain,'schema_version':'wcas-local-measurement/v1','subject_content_id':subject['content_id'],
              'comparison_policy_id':'wcas-exact-result/v1','stability_class':'artifact-reproducible',
              'exact_result_content_id':result_id,'stable_projection_content_id':result_id,
              'volatile_fields':[],'successful':True,'legacy_measurement_sha256':legacy,
              'source_observation':'recorded local measurement; not an activation gate'}
    original['measurement_id']=g.measurement_content_id(original)
    fresh={**domain,'schema_version':'wcas-local-revalidation/v1','original_measurement_id':original['measurement_id'],
           'comparison_policy_id':original['comparison_policy_id'],'fresh_exact_result_content_id':result_id,
           'fresh_stable_projection_content_id':result_id,'stable_projection_matches':True,
           'revalidation_successful':True,'legacy_fresh_revalidation_sha256':legacy,
           'source_observation':'recorded local deterministic revalidation; no new probe or gate claimed'}
    fresh['revalidation_id']=g.revalidation_content_id(fresh)
    g.validate_measurement_pair(original,fresh)
    edges=[]
    for src,tgt in [(original,subject),(fresh,original)]:
        e={**domain,'schema_version':'evidence_graph_edge/v1','source_content_id':src.get('measurement_id') or src['revalidation_id'],
           'target_content_id':tgt.get('content_id') or tgt['measurement_id'],'relation_type':'supports',
           'policy_id':'wcas-local-development-only/v1','created_at':now(),'supersedes_edge_id':None}
        e['edge_content_id']=g.evidence_edge_content_id(e);g.validate_edge(e,src,tgt,safe);edges.append(e)
    checkpoint={'schema_version':'wcas-local-unsigned-checkpoint/v1','ordered_leaf_count':len(edges),
                'merkle_root_id':g.merkle_root([e['edge_content_id'] for e in edges]),'signature_present':False,'authority':'disabled'}
    value={'profile':'wcas-local-duotronic-overlay/v1','authority':'disabled','production_eligible':False,
           'environment':'local-research-not-isolated-activation-harness','registry_declaration':registry,
           'subject':subject,'measurement':original,'revalidation':fresh,'edges':edges,'checkpoint':checkpoint}
    atomic(dest,value);return value
def negative_tests(v):
    m=v['measurement'];r=v['revalidation'];e=v['edges'][0]
    for fn in [lambda:g.validate_measurement_pair(m,{**r,'production_eligible':True}),
               lambda:g.validate_measurement_pair(m,{**r,'fresh_exact_result_content_id':cid('BAD',{})}),
               lambda:g.validate_edge({**e,'relation_type':'supersedes'},m,v['subject'],safe),
               lambda:g.validate_gate_set(['gate-01'])]:
        try:fn()
        except (g.EvidenceError,ValueError):pass
        else:raise ValueError('negative contract test accepted')
def main():
    rows=[]
    deferred=[]
    for p in sorted((STATE/'crosslab-evidence').glob('*.json')):
        # Directory also contains manifests, live-feed records and cross-lab graphs.
        # They are not local measurement/revalidation receipts and must never be
        # converted to supports edges by this bridge. Record exact deferrals.
        raw=p.read_bytes()
        record=json.loads(raw)
        if record.get('schema')!='wcas-local-crosslab-evidence-v1':
            deferred.append({'path':p.name,'schema':record.get('schema'),
                             'source_sha256':hashlib.sha256(raw).hexdigest(),
                             'reason':'separate-schema-consumer-required'})
            continue
        # Same-schema records remain subject to the existing strict authority,
        # production eligibility, revalidation, and measurement digest checks.
        v=bridge(p);negative_tests(v);rows.append(v)
    receipt={'time':now(),'source_receipts':len(rows),'non_authoritative_edges':2*len(rows),
             'deferred_source_count':len(deferred),'deferred_sources':deferred,
             'native_identity_and_edge_checks':True,'negative_tests_per_receipt':4,'authority':'disabled',
             'production_eligible':False,'activation_gates_completed':0,'local_registry_only':True}
    tmp=STATE/'.duotronic-overlay-status.tmp';tmp.write_text(json.dumps(receipt,indent=2));os.replace(tmp,STATE/'duotronic-overlay-status.json')
    print(json.dumps(receipt),flush=True)
if __name__=='__main__':main()
