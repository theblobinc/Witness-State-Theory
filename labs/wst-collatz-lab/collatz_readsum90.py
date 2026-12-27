import json
d = json.load(open('/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_076_summary.json'))
c = json.load(open('/datastore2/xavi-wg/math/wst-collatz-lab/data/collatz_witness_word_enumeration_076_summary.json'))
print(json.dumps({'promoted': d.get('promoted'), 'compile_rc': d.get('compile_rc'), 'sha': d.get('candidate_sha256_full'), 'hash_match': d.get('hash_match'), 'axioms_clean': d.get('axioms_clean'), 'no_sorry': d.get('no_sorry_admit'), 'du': d.get('du_math'), 'comp': {k: c[k] for k in ('enumeration_max_depth','prefix_extensions_visited','first_crossing_candidates_under_cap','candidates_Rg_checked','candidates_satisfying_necessary_condition_3DminusP_le_S','pruned_branches_first_cap_violating_a_prunes_all_larger','counterexamples_Rg_times_DminusP_le_S','genuine_first_crossings_odd_starts_lt_20000','genuine_Rg_counterexamples','genuine_crossings_satisfying_necessary_condition','of_those_cap_9D_le_kplus9_P_holds')}}))
st = open('/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md').read()
print('STATE LEN', len(st), 'HEAD076', '076 certified witness-word enumeration PROMOTED' in st[:3000], 'TAIL076', 'Lean 076 receipt' in st[-4000:])
