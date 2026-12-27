import json
c = json.load(open('/datastore2/xavi-wg/math/wst-collatz-lab/data/collatz_subthreshold_077_summary.json'))
print(json.dumps({k: c[k] for k in ('S_bound_3S_le_kP_checks','squeeze_2powk_le_D_le_P_checks','all_entries_ge2_subthreshold_words_of_length_ge1','genuine_subthreshold_prefix_S_bound_checks','genuine_max_subthreshold_run','genuine_max_run_start','distinct_genuine_subthreshold_words_length8')}))
print('depth18', c['subthreshold_words_per_depth'].get('18'), 'depth16', c['subthreshold_words_per_depth'].get('16'))
st = open('/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md').read()
print('STATE LEN', len(st), 'HEAD077', '077 irregular permanently sub-threshold sequences PROMOTED' in st[:3000], 'TAIL077', 'Lean 077 receipt' in st[-5000:])
