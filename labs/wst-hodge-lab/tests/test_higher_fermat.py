"""Compact certificate regression: no saved large matrices."""
import hashlib,json,unittest
from pathlib import Path
import numpy as np
from fermat_surface_lattice import basis,digest
from fermat_cone_frontier import census,labels,descriptor_row,LowRank
from higher_cone_comparison import run as compare
from octic_contact_completion import exact_period
from octic_product_comparison import run as product_compare
from fermat_product_frontier import push,actions
from orbit_saturation import Rank
W=Path(__file__).resolve().parents[1]/'witnesses'
def read(p):return json.loads((W/(p+'.json')).read_bytes())
def replay(m,p,R=None):
    c=read(f'fermat-cone-{m}');v,s=basis(m);g=labels(m)
    if R is None:R=LowRank(p,len(g))
    h=hashlib.sha256();rank=0
    for desc in c['selected_descriptors']:
        row=descriptor_row(m,g,v,desc);h.update(np.ascontiguousarray(row%p,dtype=np.uint8).tobytes())
        if not R.add(row):raise ValueError('selected dependency')
        rank+=1
    if rank!=R.rank or rank!=c['rank'] or h.hexdigest()!=c['selected_mod_p_sha256'] or s!=c['surface']:raise ValueError('certificate mismatch')
    return c,v,g,R
class HigherFermatTests(unittest.TestCase):
    def test_frontier_census(self):
        for m in (8,9):self.assertEqual(census(m),read(f'fermat-cone-{m}')['census'])
        self.assertEqual(census(8)['cone_deficit_orbits'],[{'multiset':[1,1,5,5,6,6],'size':90},{'multiset':[2,2,3,3,7,7],'size':90}])
        self.assertEqual(census(9)['cone_deficit_orbits'],[])
    def test_surface_lattices(self):
        for m in (8,9):
            _,s=basis(m);self.assertEqual(s,read(f'fermat-surface-{m}'))
    def test_explicit_cone_comparison(self):
        self.assertEqual([compare(m) for m in (8,9)],read('higher-cone-comparison')['degrees'])
    def test_octic_contact_and_product_rank(self):
        c,v,g,R=replay(8,2,Rank(2,7**5))
        ix=g[:,:5].astype(np.int32)@np.array([4096,512,64,8,1])
        row,meta=exact_period();o=read('octic-contact-completion')
        self.assertEqual(meta,o['seed']);self.assertFalse(R.add(row[ix]));self.assertEqual(R.rank,5701)
        pr=read('fermat-product-8');A=actions(8);h=hashlib.sha256()
        for group in pr['groups']:
            z=push(8,v[group['left']],v[group['right']]);self.assertEqual(digest(z),group['base_sha256'])
            self.assertEqual(R.rank,group['before'])
            for word in group['words']:
                rr=z
                for k in word:rr=rr[A[k]]
                t=rr[ix];self.assertTrue(R.add(t));h.update(np.ascontiguousarray(t%2,dtype=np.uint8).tobytes())
            self.assertEqual(R.rank,group['after'])
        self.assertEqual(R.rank,pr['rank']);self.assertEqual(R.rank,5881)
        self.assertEqual(h.hexdigest(),pr['added_mod_p_sha256'])
    def test_octic_residual_product_comparison(self):
        self.assertEqual(product_compare(),read('octic-product-comparison'))
    def test_nonic_cone_rank(self):
        r,_,_,R=replay(9,3,Rank(3,8**5));self.assertEqual(R.rank,r['rank'])
        self.assertEqual(R.rank,8000)
if __name__=='__main__':unittest.main()
