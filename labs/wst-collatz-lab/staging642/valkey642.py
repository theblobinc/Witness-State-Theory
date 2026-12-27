
import json, subprocess
res={}
res['grep']=subprocess.run(['bash','-c','grep -rilE "valkey|18790|18791" /datastore2/xavi-wg/math/corpus-index/wgate/ 2>/dev/null | head -20'],capture_output=True,text=True).stdout.strip().split('\n')
res['grep_content']=subprocess.run(['bash','-c','grep -rhoE "(tls|cert|ca|key)[^ ,\\\"]{0,80}" /datastore2/xavi-wg/math/corpus-index/wgate/proto* 2>/dev/null | head -25'],capture_output=True,text=True).stdout.strip()[:700]
res['env_files']=subprocess.run(['bash','-c','ls -la /datastore2/xavi-wg/math/corpus-index/ 2>/dev/null | head -25'],capture_output=True,text=True).stdout.strip()[:700]
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/valkey_certs642.json','w').write(json.dumps(res))
print('VALKEY642', json.dumps(res)[:950])
