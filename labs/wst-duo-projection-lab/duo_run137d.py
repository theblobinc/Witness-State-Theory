import base64, gzip
data = gzip.decompress(base64.b64decode(open('/datastore2/xavi-wg/math/duo_step137_fixed2.b64').read()))
open('/datastore2/xavi-wg/math/duo_step137.py','wb').write(data)
import subprocess, sys
sys.exit(subprocess.call([sys.executable, '/datastore2/xavi-wg/math/duo_step137.py'], cwd='/datastore2/xavi-wg/math/wst-duo-projection-lab'))
