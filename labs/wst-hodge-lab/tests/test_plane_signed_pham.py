import unittest
import numpy as np
from pathlib import Path
from plane_signed_pham import (
  geometric_row,descriptor,residue_descriptor,all_planes,bind_minors,BASE,FULL
)
class SignedPlanePham(unittest.TestCase):
    def test_base_and_known_orientation(self):
        row=geometric_row(BASE,(0,0,0))
        self.assertEqual(int(row[0]),1)
        self.assertEqual(int(row[1]),-1)
        self.assertEqual(int(np.count_nonzero(row)),288)
    def test_reversed_pair_descriptor(self):
        m,t=descriptor([1,0,2,3,4,5],[0,0,0,0,0])
        self.assertEqual(m,BASE)
        self.assertEqual(t,(5,0,0))
        p,s=residue_descriptor(m,t)
        self.assertEqual(descriptor(p,s),(m,t))
    def test_all_signed_periods(self):
        r=all_planes()
        self.assertEqual(r["entries"],25194240)
        self.assertEqual(r["value_counts"],{-1:466560,0:24261120,1:466560})
    def test_actual_minors(self):
        w=Path(__file__).resolve().parents[1]/"witnesses"
        # Override only to permit reproducing from a source-bound checkout
        # in a separate scratch directory.
        import os
        w=Path(os.environ.get("WST_HODGE_WITNESSES",str(w)))
        manifest=Path(os.environ.get("WST_HODGE_EXACT_MANIFEST",str(w/"exact-minor-binding-manifest.json")))
        import json
        r=bind_minors(w,json.loads(manifest.read_bytes()))
        self.assertEqual(r["linear_rows_in_source"],1003)
        self.assertEqual(r["minor_comparisons"]["2"]["selected_plane_rows"],997)
        self.assertEqual(r["minor_comparisons"]["3"]["selected_plane_rows"],839)
