import sys,tempfile,unittest,json
from pathlib import Path
from unittest.mock import patch
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from answer_workflow import qualify,verified_stage
from challenge_tracks import intake,digest
from lean_adapt import adapt
from test_lean_adapt import BRIEF
class WorkflowTests(unittest.TestCase):
    def fixture(self,p):
        class C:
            def brief(self,ident):return BRIEF
        b=intake("catalogue","fixture",p,C())
        s=p/"source.txt";s.write_text("exact True.intro")
        x=adapt("catalogue","fixture",p,s,b["brief_sha256"],digest(s.read_bytes()))
        return b,x
    def test_no_unreviewed_run_or_wrong_hash(self):
        with tempfile.TemporaryDirectory() as t:
            p=Path(t);b,s=self.fixture(p)
            with self.assertRaises(ValueError):qualify(p,"fixture",p,"0"*40,s["proof_sha256"],b["brief_sha256"],False)
            with self.assertRaises(ValueError):verified_stage(p,"fixture","bad",b["brief_sha256"])
    def test_no_handoff_when_rejected(self):
        with tempfile.TemporaryDirectory() as t:
            p=Path(t);b,s=self.fixture(p)
            co=p/"checkout";co.mkdir()
            with patch("answer_workflow.approved_checkout",return_value=co),patch("answer_workflow.toolchain_path"),patch("answer_workflow.check",return_value={"accepted":False}),patch("answer_workflow.prepare") as prepare:
                x=qualify(p,"fixture",co,"0"*40,s["proof_sha256"],b["brief_sha256"],True)
                self.assertFalse(x["accepted"]);prepare.assert_not_called()
    def test_accepted_workflow_makes_handoff_only(self):
        with tempfile.TemporaryDirectory() as t:
            p=Path(t);b,s=self.fixture(p)
            co=p/"checkout";co.mkdir()
            with patch("answer_workflow.approved_checkout",return_value=co),patch("answer_workflow.toolchain_path"),patch("answer_workflow.check",return_value={"accepted":True}),patch("answer_workflow.prepare") as prepare:
                x=qualify(p,"fixture",co,"0"*40,s["proof_sha256"],b["brief_sha256"],True)
                self.assertTrue(x["accepted"]);prepare.assert_called_once();self.assertIn("not submitted",x["state"])
if __name__=="__main__":unittest.main()
