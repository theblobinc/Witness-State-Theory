
import hashlib, pathlib, sys
L = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
def sha(p):
    try: return hashlib.sha256(p.read_bytes()).hexdigest()
    except Exception: return ""
flags = 0
if sha(L/"duo_step177b.b64") == "81d540decd62e8289815d75a3732ddafea887f559d812ac434ea75bfa5363386": flags |= 1
if sha(L/"duo_step177b_new.b64") == "81d540decd62e8289815d75a3732ddafea887f559d812ac434ea75bfa5363386": flags |= 2
if sha(L/"step177b_segment.b64") == "7b26ed994fa68753d8632fe4a8da862bd5f2da0f9dae1af93be1e98c769a3d18": flags |= 4
if sha(L/"duo_step177b.b64") == "e9d800b1833d48ee33b2567fff54fe5f9bde6fc089dd827ddb4a248a5ede0cbe": flags |= 8
sys.exit(flags if flags else 200)
