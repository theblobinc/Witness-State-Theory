import hashlib, pathlib
L = pathlib.Path('/datastore2/xavi-wg/math/wst-duo-projection-lab')
for f in ['duo_step177b.b64','duo_step177b_new.b64','step177b_segment.b64']:
    p = L/f
    print(f, hashlib.sha256(p.read_bytes()).hexdigest()[:12] if p.exists() else 'ABSENT', p.stat().st_size if p.exists() else 0)
