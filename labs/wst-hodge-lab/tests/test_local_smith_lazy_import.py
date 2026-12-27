"""The scalar exact profile does not need the optional sparse Gram backend."""
import subprocess,sys,unittest
from pathlib import Path
class LazySparseImport(unittest.TestCase):
    def test_profile_without_scipy(self):
        src=Path(__file__).resolve().parents[1]/"src"
        code="""import builtins,sys
orig=builtins.__import__
def blocked(name,*a,**kw):
    if name.startswith('scipy'):raise ModuleNotFoundError('optional SciPy blocked')
    return orig(name,*a,**kw)
builtins.__import__=blocked
sys.path.insert(0,sys.argv[1])
from local_smith import local_profile
assert local_profile([[2,0],[0,4]],2,4)['valuations']==[1,2]
"""
        r=subprocess.run([sys.executable,"-c",code,str(src)],capture_output=True,text=True)
        self.assertEqual(r.returncode,0,r.stderr)
