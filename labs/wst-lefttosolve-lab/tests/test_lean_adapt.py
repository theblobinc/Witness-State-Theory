import sys,unittest,tempfile,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from lean_adapt import contract,source_body,render,adapt
from challenge_tracks import intake,digest
BRIEF=b"""== THE EXACT LEAN TARGET (this, and nothing weaker) =================
theorem main : True
== YOUR FILE ===========================================================
import OMAStatements.S_fixture
-- credit header
theorem OMA.solution : type_of% @OMA.S_fixture.main := by
  sorry
To refute use another declaration.
"""
class AdaptTests(unittest.TestCase):
    def test_extract(self):
        c=contract(BRIEF)
        self.assertEqual(c["upstream_declaration"],"OMA.S_fixture.main")
        self.assertIn(b"exact True.intro",render(c,source_body(b"exact True.intro"),"theblobinc"))
    def test_fail_closed_template(self):
        for b in (b"untrusted",BRIEF.replace(b"import OMAStatements.S_fixture",b"#eval IO.println 42"),BRIEF+BRIEF):
            with self.assertRaises(ValueError):contract(b)
    def test_source_theorem(self):
        self.assertEqual(source_body(b"theorem my_result : True := by\n  exact True.intro\n","my_result"),"  exact True.intro")
        for b in (b"sorry",b"native_decide",b"#eval IO.println 42"):
            with self.assertRaises(ValueError):source_body(b)
    def test_staging_and_source_binding(self):
        class Fixture:
            def brief(self,ident):return BRIEF
        with tempfile.TemporaryDirectory() as t:
            p=Path(t);b=intake("catalogue","fixture",p,Fixture())
            f=p/"source.lean";f.write_text("theorem original : True := by\n  exact True.intro\n")
            with self.assertRaises(ValueError):adapt("catalogue","fixture",p,f,b["brief_sha256"],"wrong","original")
            out=adapt("catalogue","fixture",p,f,b["brief_sha256"],digest(f.read_bytes()),"original")
            self.assertIn("NOT checked",out["status"])
            self.assertTrue((p/out["file"]).is_file())
if __name__=="__main__":unittest.main()
