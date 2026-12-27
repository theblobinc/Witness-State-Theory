
import json, subprocess
def sh(c):
    return subprocess.run(['bash','-c',c],capture_output=True,text=True).stdout.strip()
res={}
res['listeners']=sh("ss -ltn 2>/dev/null | grep -E '18790|18791' | head -5")[:400]
res['math_grep']=sh("grep -rlE '18790|18791' /datastore2/xavi-wg/math --include='*.json' --include='*.yaml' --include='*.yml' --include='*.toml' --include='*.conf' --include='*.service' --include='*.env' 2>/dev/null | head -15")[:700]
res['router_dirs']=sh("ls -d /datastore2/xavi-wg/math/*/ 2>/dev/null | head -30")[:700]
res['valkey_mentions']=sh("grep -rliE 'valkey' /datastore2/xavi-wg/math/corpus-index/*.md /datastore2/xavi-wg/math/corpus-index/*.json 2>/dev/null | head -10")[:500]
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/valkey_router644.json','w').write(json.dumps(res))
print('VALKEY644', json.dumps(res)[:1200])
