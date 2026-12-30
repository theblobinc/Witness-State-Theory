import sys, tempfile, pathlib, subprocess, hashlib, tarfile, io, unittest
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"infra"))
from stage_smoke_source import stage,git
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parents[1]/"src"))
from image_qualification import validate_probe, CLIENT

class SmokeStageTests(unittest.TestCase):
    def test_target_only_and_no_full_qualification(self):
        with tempfile.TemporaryDirectory() as t:
            p=pathlib.Path(t);src=p/"src";src.mkdir();ctx=p/"ctx";ctx.mkdir()
            files={"tools/oma.sh":"echo fixture","tools/check.sh":"check","tools/lint.py":"lint","data/catalog.json":"{}","proofs/fixture.lean":"theorem x : True := trivial","unrelated.txt":"not included"}
            subprocess.run(["git","init","-q",str(src)],check=True)
            for rel,b in files.items():
                f=src/rel;f.parent.mkdir(parents=True,exist_ok=True);f.write_text(b)
            subprocess.run(["git","-C",str(src),"add","."],check=True)
            subprocess.run(["git","-C",str(src),"-c","user.name=fixture","-c","user.email=fixture@example.invalid","commit","-qm","fixture"],check=True)
            pin=git("-C",src,"rev-parse","HEAD")
            rel="proofs/fixture.lean";digest=hashlib.sha256(files[rel].encode()).hexdigest()
            oid=git("-C",src,"rev-parse","HEAD:"+rel)
            (src/".git/objects"/oid[:2]/oid[2:]).unlink()
            tar=p/"partial.tar.gz"
            with tarfile.open(tar,"w:gz") as a:
                data=files[rel].encode();m=tarfile.TarInfo("repo/"+rel);m.size=len(data);a.addfile(m,io.BytesIO(data))
            scope=stage(src,ctx,tar,rel,digest,pin)
            self.assertFalse(scope["full_graph"])
            self.assertFalse((ctx/"public-source/client/unrelated.txt").exists())
            self.assertEqual((ctx/"public-source/client"/rel).read_text(),files[rel])
        self.assertFalse(validate_probe({"ready":True,"sandbox_rc":0,"uid":10001,"client_commit":CLIENT,"lean":"version 4.33.1","source_scope":"pinned-target-smoke"}))
