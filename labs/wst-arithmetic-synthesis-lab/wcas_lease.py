# SPDX-License-Identifier: MIT
"""Narrow Valkey lease adjunct. SQLite/WAL and Router admission remain authoritative."""
import argparse, contextlib, hashlib, json, os, secrets, socket, ssl, subprocess, tempfile, time
from pathlib import Path
ROOT=Path(__file__).resolve().parent
STATE=ROOT/'recursive-state'
CLIENT=Path.home()/'.config/xavi-compute-fabric-v1/wcas-lease-v1'
USER='wcas_prod4_lease_v1'
class ProtocolError(RuntimeError):pass
class Resp:
    def __init__(self,sock):
        self.sock=sock;self.f=sock.makefile('rb')
    def close(self):
        self.f.close(); self.sock.close()
    def __enter__(self):return self
    def __exit__(self,*_):self.close()
    def read(self):
        l=self.f.readline(65536)
        if not l.endswith(b'\r\n'):raise ProtocolError('incomplete RESP')
        t,v=l[:1],l[1:-2]
        if t==b'+':return v.decode()
        if t==b'-':raise ProtocolError(v.decode(errors='replace')[:180])
        if t==b':':return int(v)
        if t==b'$':
            n=int(v)
            if n==-1:return None
            if n<0 or n>65536:raise ProtocolError('RESP size')
            b=self.f.read(n)
            if len(b)!=n or self.f.read(2)!=b'\r\n':raise ProtocolError('incomplete bulk')
            return b
        if t==b'*':
            n=int(v)
            if n==-1:return None
            if n<0 or n>16:raise ProtocolError('RESP array size')
            return [self.read() for _ in range(n)]
        raise ProtocolError('unexpected RESP type')
    def cmd(self,*args):
        a=[str(x).encode() if not isinstance(x,bytes) else x for x in args]
        self.sock.sendall(b'*'+str(len(a)).encode()+b'\r\n'+b''.join(b'$'+str(len(x)).encode()+b'\r\n'+x+b'\r\n' for x in a))
        return self.read()
def tls_connection(host,port=18790):
    ctx=ssl.create_default_context(cafile=str(CLIENT/'ca.crt'))
    ctx.minimum_version=ssl.TLSVersion.TLSv1_2
    ctx.load_cert_chain(str(CLIENT/'client.crt'),str(CLIENT/'client.key'))
    sock=socket.create_connection((host,port),timeout=4)
    try:return Resp(ctx.wrap_socket(sock,server_hostname=host))
    except Exception:sock.close();raise
def keys(name):
    if not name or len(name)>100 or not all(c.isalnum() or c in '-_' for c in name):raise ValueError('invalid lease name')
    return '{wcas}:lease:'+name,'{wcas}:fence:'+name
def acquire(r,name,ttl_ms=900000):
    if not 50<=ttl_ms<=900000:raise ValueError('TTL outside bound')
    key,fence=keys(name); token=secrets.token_hex(32)
    assert r.cmd('WATCH',key)=='OK'
    if r.cmd('GET',key) is not None:r.cmd('UNWATCH');return None
    assert r.cmd('MULTI')=='OK'
    assert r.cmd('SET',key,token,'NX','PX',ttl_ms)=='QUEUED'
    assert r.cmd('INCR',fence)=='QUEUED'
    res=r.cmd('EXEC')
    if res is None:return None
    if not isinstance(res,list) or len(res)!=2 or res[0]!='OK' or not isinstance(res[1],int) or res[1]<1:raise ProtocolError('lease transaction failed')
    return {'token':token,'fence':res[1],'ttl_ms':ttl_ms}
def update(r,name,token,ttl_ms=None):
    key,_=keys(name)
    r.cmd('WATCH',key)
    if r.cmd('GET',key)!=token.encode():r.cmd('UNWATCH');return False
    r.cmd('MULTI')
    if ttl_ms is None:r.cmd('DEL',key)
    else:
        if not 50<=ttl_ms<=900000:raise ValueError('TTL outside bound')
        r.cmd('SET',key,token,'XX','PX',ttl_ms)
    res=r.cmd('EXEC')
    return res==([1] if ttl_ms is None else ['OK'])
def connect(host):
    r=tls_connection(host)
    try:
        secret=(CLIENT/'lease.secret').read_text().strip()
        if len(secret)!=64:raise ValueError('invalid dedicated secret')
        r.cmd('AUTH',USER,secret);return r
    except Exception:r.close();raise
def discover_primary():
    # Existing read-only discovery role; WCAS data permissions remain separate.
    # Require a quorum of matching answers and each sentinel's CKQUORUM.
    profile=CLIENT.parent/'client'
    ctx=ssl.create_default_context(cafile=str(profile/'ca.crt'))
    ctx.minimum_version=ssl.TLSVersion.TLSv1_2
    ctx.load_cert_chain(str(profile/'client.crt'),str(profile/'client.key'))
    hosts=('10.77.0.1','10.77.0.2','10.77.0.3'); answers=[]
    for h in hosts:
        try:
            with Resp(ctx.wrap_socket(socket.create_connection((h,18791),timeout=4),server_hostname=h)) as r:
                r.cmd('AUTH','discovery',(profile/'discovery.secret').read_text().strip())
                m=r.cmd('SENTINEL','GET-MASTER-ADDR-BY-NAME','xavi-compute-fabric-v1')
                q=r.cmd('SENTINEL','CKQUORUM','xavi-compute-fabric-v1')
                if len(m)==2 and m[0].decode() in hosts and m[1]==b'18790' and q.startswith('OK'):answers.append(m[0].decode())
        except (OSError,ProtocolError,ValueError):pass
    if len(answers)<2 or len(set(answers))!=1:raise RuntimeError('no consistent Sentinel quorum; defer WCAS work')
    return answers[0]
@contextlib.contextmanager
def worker_guard():
    # Explicit enable only after qualified ACL rollout and operator admission.
    cfg=ROOT/'lease_backend.json'
    c=json.loads(cfg.read_text()) if cfg.exists() else {'mode':'sqlite-only'}
    if c['mode']=='sqlite-only':yield {'backend':'sqlite-only'};return
    if c['mode']!='valkey-adjunct' or not c.get('operator_activation_receipt'):raise RuntimeError('Valkey activation not approved')
    # Never automatically fall back once enabled. Failure/uncertain transaction defers work.
    receipt=STATE/'valkey-production-activation.json'
    if c.get('operator_activation_receipt')!=receipt.name or hashlib.sha256(receipt.read_bytes()).hexdigest()!=c.get('activation_receipt_sha256'):raise RuntimeError('activation receipt missing or changed')
    q=json.loads(receipt.read_text())
    if q.get('live_lease_qualified') is not True or q.get('scope')!='WCAS lease adjunct only':raise RuntimeError('live lease qualification absent')
    host=discover_primary()
    with connect(host) as r:
        lease=acquire(r,'crosslab-worker')
        if lease is None:raise RuntimeError('lease busy')
        try:yield {'backend':'valkey-adjunct','server_fence':lease['fence'],'scope':'lease advisory; SQLite durable claims and Router admission still required'}
        finally:
            if not update(r,'crosslab-worker',lease['token']):raise RuntimeError('lease no longer owned; do not claim distributed authority')
def sandbox():
    image='docker.io/valkey/valkey@sha256:1b1fa1fe42441ae9e9a48bfec1d12509371657d3e8a4384eb883becf2b099592'
    name='wcas-lease-qual-'+secrets.token_hex(5)
    with tempfile.TemporaryDirectory(prefix='wcas-lease-qual-') as d:
        p=Path(d);secret=secrets.token_hex(32)
        (p/'users.acl').write_text('user default off\nuser '+USER+' on >'+secret+' ~{wcas}:lease:* ~{wcas}:fence:* -@all +ping +get +set +del +pttl +incr +watch +unwatch +multi +exec +discard\n')
        uid=f'{os.getuid()}:{os.getgid()}'
        cmd=['podman','run','--rm','-d','--pull=never','--name',name,'--network=none','--userns=keep-id','--user',uid,'--cap-drop=all','--security-opt=no-new-privileges','--memory=96m','--cpus=0.5','-v',d+':/qualification:rw',image,'valkey-server','--port','0','--unixsocket','/qualification/valkey.sock','--unixsocketperm','700','--aclfile','/qualification/users.acl','--save','','--appendonly','no']
        try:
            subprocess.run(cmd,check=True,capture_output=True,text=True,timeout=45)
            for _ in range(60):
                if (p/'valkey.sock').exists():break
                time.sleep(.1)
            def get():
                s=socket.socket(socket.AF_UNIX);s.settimeout(4);s.connect(str(p/'valkey.sock'));r=Resp(s);r.cmd('AUTH',USER,secret);return r
            with get() as a,get() as b:
                assert a.cmd('PING')=='PONG'
                l=acquire(a,'smoke',500);assert l and acquire(b,'smoke',500) is None
                assert update(a,'smoke',l['token'],500)
                assert not update(b,'smoke','not-owner')
                assert update(a,'smoke',l['token'])
                nxt=acquire(b,'smoke',100);assert nxt and nxt['fence']>l['fence']
                assert not update(a,'smoke',l['token'])
                time.sleep(.2)
                last=acquire(a,'smoke',500);assert last and last['fence']>nxt['fence']
                assert not update(b,'smoke',nxt['token'])
                assert update(a,'smoke',last['token'])
                for args in [('GET','{evidence-prepare}:test'),('FLUSHALL',),('ACL','LIST')]:
                    try:a.cmd(*args)
                    except ProtocolError as e:assert 'NOPERM' in str(e)
                    else:raise AssertionError('forbidden command accepted')
            out={'sandbox':'isolated same-image rootless Valkey, no network','checked':['auth','exclusive lease','renew','stale release rejection','expiration','monotonic fences within same primary','cross-namespace denial','admin denial'],'production_acl_active':False,'authority':'none','limitation':'Valkey asynchronous failover cannot guarantee durable monotonic fencing; Router/SQLite authoritative'}
            (STATE/'valkey-lease-qualification.json').write_text(json.dumps(out,indent=2));print(json.dumps(out))
        finally:subprocess.run(['podman','rm','-f',name],capture_output=True,timeout=25)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--sandbox',action='store_true');a.add_argument('--tls-probe',action='store_true');v=a.parse_args()
    if v.sandbox:sandbox()
    elif v.tls_probe:
        with tls_connection('10.77.0.2'):print('strict mTLS handshake verified; AUTH not attempted')
