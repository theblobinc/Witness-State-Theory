import importlib.util,json,pathlib,tempfile,unittest
from unittest.mock import patch
S=importlib.util.spec_from_file_location('worker',pathlib.Path(__file__).with_name('worker.py'));w=importlib.util.module_from_spec(S);S.loader.exec_module(w)
class WorkerTests(unittest.TestCase):
    def setUp(self):
        self.t=tempfile.TemporaryDirectory();self.root=pathlib.Path(self.t.name)
        for n in ('queue','work','receipts'): (self.root/n).mkdir()
        self.lean=self.root/'lean';self.lean.write_text('#!/usr/bin/python3\nimport pathlib,sys\npathlib.Path(sys.argv[2]).write_bytes(b"test")\nprint("\'testLemma\' does not depend on any axioms")\n');self.lean.chmod(0o700)
        self.p=patch.multiple(w,ROOT=self.root,LEAN=self.lean,LEAN_SHA=w.sha(self.lean));self.p.start()
    def tearDown(self):self.p.stop();self.t.cleanup()
    def job(self,n,wrong=False):
        d=self.root/'queue'/n;d.mkdir();f=d/'Proof.lean';f.write_text('theorem testLemma : True := trivial\n#print axioms testLemma\n')
        m={'schema':'wst-hodge-research-job/v1','id':n,'sources':[{'name':f.name,'sha256':'wrong' if wrong else w.sha(f)}],'audit_names':['testLemma']}
        (d/'manifest.json').write_text(json.dumps(m));return d
    def test_one_per_tick_and_no_retry(self):
        self.job('a');self.job('b');self.assertEqual(w.main(),0)
        ra=self.root/'receipts/a.json';self.assertTrue(json.loads(ra.read_text())['qualified']);before=ra.read_bytes();self.assertFalse((self.root/'receipts/b.json').exists())
        w.main();self.assertTrue(json.loads((self.root/'receipts/b.json').read_text())['qualified']);self.assertEqual(ra.read_bytes(),before)
        w.main();self.assertEqual(json.loads((self.root/'last-run.json').read_text())['status'],'idle')
    def test_mismatched_source_rejected(self):
        self.job('bad',True);w.main();r=json.loads((self.root/'receipts/bad.json').read_text());self.assertFalse(r['qualified']);self.assertEqual(r['status'],'blocked')
    def test_axioms_parse(self):
        self.assertEqual(w.audit("'a' depends on axioms: [propext, Quot.sound]\n'b' does not depend on any axioms"),{'a':['propext','Quot.sound'],'b':[]})
if __name__=='__main__':unittest.main()
