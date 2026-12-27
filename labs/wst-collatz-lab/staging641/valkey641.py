
import os, json, subprocess, socket
res={}
res['ss']=subprocess.run(['bash','-c','ss -ltn 2>/dev/null | grep -E "18790|18791"'],capture_output=True,text=True).stdout.strip()
res['cert_files']=subprocess.run(['bash','-c','find /datastore2/xavi-wg/math /datastore4/xavi-wg -maxdepth 6 \( -name "*.pem" -o -name "*valkey*" -o -name "*wgate*" \) 2>/dev/null | head -30'],capture_output=True,text=True).stdout.strip().split('\n')
# plain (non-TLS) probe: valkey on 18790 is mTLS per run640; a plain PING should fail/refuse TLS -- record signature only
try:
    s=socket.create_connection(('10.77.0.1',18790),timeout=5); s.sendall(b'PING\r\n'); res['plain_ping']=s.recv(200).decode(errors='replace')[:120]; s.close()
except Exception as e: res['plain_ping']='ERR '+str(e)[:120]
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/valkey_inventory641.json','w').write(json.dumps(res))
print('VALKEY641', json.dumps(res)[:900])
