"""Tests for triage graph bookkeeping and source-attestation modes."""
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
import hashlib
import json
import subprocess
import oma_leaf_triage_v3 as t

class TriageTests(unittest.TestCase):
    def test_nested_derived_sibling(self):
        steps = {"a":"root","b":"root","c":"a.R1","d":"b.R1"}
        reds={"a":["a.R1"],"b":["b.R1"],"top":["root"]}
        self.assertEqual(t.closure(steps,{"c"},reds),{"a","c"})
        self.assertEqual(t.cascade("d",steps,{"c"},reds),2)
        self.assertEqual(t.closure(steps,{"c","d"},reds),{"a","b","c","d","top"})

    def test_alternative_and_empty_reduction(self):
        steps={"x":"a.R1","y":"a.R1","z":"a.R2"}
        reds={"a":["a.R1","a.R2","a.R3"]}
        self.assertEqual(t.closure(steps,{"x"},reds),{"x"})
        self.assertEqual(t.closure(steps,{"z"},reds),{"a","z"})
        self.assertEqual(t.closure(steps,set(),reds),set())

    def test_comment_and_theorem_parser(self):
        b=t.strip_comments('lemma/- hide /- nested -/ end -/ H1 : True := by trivial\n-- lemma H2 : False\ndef H3 : Prop := True\n')
        self.assertEqual(set(t.H_STEP_RE.findall(b)),{"H1","H3"})
        self.assertIn("H1 : True",t.extract_statement("x.H1",{"x.H1":"x"},{"x":b}))

    def test_evidence_revision_and_hash(self):
        with TemporaryDirectory() as tmp:
            p=Path(tmp)
            git=lambda *a: subprocess.check_output(['git',*a],cwd=tmp,text=True,stderr=subprocess.DEVNULL)
            git('init','-q');git('config','user.email','test@example.invalid');git('config','user.name','test')
            def w(name,s):
                x=p/name;x.parent.mkdir(exist_ok=True);x.write_text(s);return hashlib.sha256(x.read_bytes()).hexdigest()
            r=w('reductions/wp.R3.lean','def H1 : Prop := True\n')
            q=w('reductions/wp.R3.H1.R1.lean','def H1 : Prop := True\n')
            h=w('proofs/wp.R3.H1.R1.H1.lean','theorem main : True := True.intro\n')
            git('add','.');git('commit','-qm','fixture')
            step,content,proved,reds=t.load_tree(tmp,'wp','HEAD',False)
            f=p/'evidence.json'
            data={'problem':'wp','commit':git('rev-parse','HEAD').strip(),'proofs':{'R3.H1.R1.H1':h},'reductions':{'R3.H1.R1':q}}
            f.write_text(json.dumps(data))
            good,allowed=t.evidence_manifest(tmp,'wp','HEAD',str(f),step,content)
            self.assertEqual(t.closure(step,good,allowed),{'R3.H1.R1.H1','R3.H1'})
            data['proofs']['R3.H1.R1.H1']='0'*64;f.write_text(json.dumps(data))
            with self.assertRaisesRegex(ValueError,'hash mismatch'):
                t.evidence_manifest(tmp,'wp','HEAD',str(f),step,content)

if __name__=='__main__':
    unittest.main()
