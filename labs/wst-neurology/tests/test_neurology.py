import importlib.util, sys, unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'src'))
from neural_codes import mask,faces,link,collapse_path,verify_collapse,interval_order_valid
spec=importlib.util.spec_from_file_location('n01', ROOT/'problems/N01-neural-code-four-maximal-codewords-convex/check.py')
n01=importlib.util.module_from_spec(spec); spec.loader.exec_module(n01)
class ExactChecks(unittest.TestCase):
    @classmethod
    def setUpClass(cls): cls.result=n01.run()
    def test_complete_counts(self):
        self.assertEqual(self.result['missing_nonempty_faces'],17)
        self.assertEqual(self.result['nonempty_faces'],27)
        self.assertEqual(self.result['wheels']['face_empty_spoke'],49224)
        self.assertEqual(self.result['wheels']['total'],181884)
    def test_reject_invalid_collapse(self):
        k=faces([mask('12')])
        self.assertTrue(verify_collapse(k,collapse_path(k)))
        self.assertFalse(verify_collapse(k,((0,mask('12')),)))
    def test_reject_invalid_order(self):
        code=[mask(s) for s in ('1','12','13','123')]
        self.assertFalse(interval_order_valid(code,mask('1'),3,[mask(s) for s in ('12','13','123','1')]))
        self.assertFalse(interval_order_valid(code,mask('1'),3,[mask('12')]))
    def test_invalid_neuron(self):
        with self.assertRaises(ValueError): mask('11')
if __name__=='__main__': unittest.main()
