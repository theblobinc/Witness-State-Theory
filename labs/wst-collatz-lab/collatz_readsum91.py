import json
d = json.load(open('/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_077_summary.json'))
c = json.load(open('/datastore2/xavi-wg/math/wst-collatz-lab/data/collatz_subthreshold_077_summary.json'))
print(json.dumps({'promoted': d.get('promoted'), 'compile_rc': d.get('compile_rc'), 'sha': d.get('candidate_sha256_full'), 'hash_match': d.get('hash_match'), 'axioms_clean': d.get('axioms_clean'), 'du': d.get('du_math'), 'comp': c}))
st = open('/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md').read()
print('STATE LEN', len(st), 'HEAD077', '077 irregular permanently sub-threshold sequences PROMOTED' in st[:3000], 'TAIL077', 'Lean 077 receipt' in st[-5000:])
