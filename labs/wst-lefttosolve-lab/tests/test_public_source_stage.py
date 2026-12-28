import importlib.util
import subprocess
import tempfile
import unittest
from pathlib import Path
spec=importlib.util.spec_from_file_location("stage_public_sources",Path(__file__).resolve().parents[1]/"infra/stage_public_sources.py")
stage=importlib.util.module_from_spec(spec);spec.loader.exec_module(stage)
class PublicStageTests(unittest.TestCase):
    def test_missing_blob_recovered_from_tracked_bytes(self):
        with tempfile.TemporaryDirectory() as t:
            p=Path(t);src=p/"source";src.mkdir()
            subprocess.run(["git","init","-q",str(src)],check=True)
            (src/"file").write_text("public data")
            subprocess.run(["git","-C",str(src),"add","file"],check=True)
            subprocess.run(["git","-C",str(src),"-c","user.name=fixture","-c","user.email=fixture@example.invalid","commit","-qm","fixture"],check=True)
            pin=stage.git("-C",src,"rev-parse","HEAD");blob=stage.git("-C",src,"rev-parse","HEAD:file")
            (src/".git/objects"/blob[:2]/blob[2:]).unlink()
            (src/"secret-untracked").write_text("must not copy")
            stage.materialize(src,p/"dest",p/"scratch",pin,"https://example.invalid/public.git")
            self.assertEqual(stage.git("-C",p/"dest","rev-parse","HEAD"),pin)
            self.assertEqual((p/"dest/file").read_text(),"public data")
            self.assertFalse((p/"dest/secret-untracked").exists())
