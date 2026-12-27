import json,unittest
from pathlib import Path
from divisor_line_components import run
W=Path(__file__).resolve().parents[1]/'witnesses'
class LineComponentsTests(unittest.TestCase):
    def test_line_components_excluded(self):
        r=run(json.loads((W/'divisor-equation-target.json').read_bytes()))
        self.assertEqual(json.loads(json.dumps(r)),json.loads((W/'divisor-line-components.json').read_bytes()))
        for v in r['results'].values():
            self.assertEqual(v['admissible_counts'],{0:1})
            self.assertEqual(v['rejected_extensions'],88)
            self.assertEqual(len(v['initial_closures']),88)
            self.assertTrue(all(t['failure'] is not None for t in v['initial_closures']))
    def test_lean_export_matches_source(self):
        from export_line_component_lean import lean_source
        w=json.loads((W/'divisor-line-components.json').read_bytes())
        t=json.loads((W/'divisor-equation-target.json').read_bytes())
        self.assertEqual(lean_source(w,t),(W.parent/'lean'/'HodgeLineComponentData.lean').read_text())
