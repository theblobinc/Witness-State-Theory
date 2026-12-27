# SPDX-License-Identifier: MIT
"""Private same-user Unix-socket inference transport. No network listener."""
import http.client,json,os,pathlib,socket,stat,struct
from .universal_witness_stream_v1 import prepare,restore
from .witness_xwsc_envelope_v1 import CODEC,available
MAX_REQUEST=2*1024*1024
MAX_RESPONSE=48*1024*1024
def socket_path():
    root=pathlib.Path(os.environ.get("XDG_RUNTIME_DIR",f"/run/user/{os.getuid()}"))
    return root/"xavi-witness-embedding-v1"/"infer.sock"
def check_dir(p):
    s=p.lstat()
    if not stat.S_ISDIR(s.st_mode) or s.st_uid!=os.getuid() or s.st_mode&0o077:
        raise RuntimeError("private socket directory required")
def check_peer(sock):
    _,uid,_=struct.unpack("3i",sock.getsockopt(socket.SOL_SOCKET,socket.SO_PEERCRED,struct.calcsize("3i")))
    if uid!=os.getuid():raise PermissionError("unexpected socket peer")
class UnixHTTP(http.client.HTTPConnection):
    def __init__(self,path,timeout):
        super().__init__("localhost",timeout=timeout);self.path=path
    def connect(self):
        check_dir(self.path.parent)
        s=self.path.lstat()
        if not stat.S_ISSOCK(s.st_mode) or s.st_uid!=os.getuid() or s.st_mode&0o077:
            raise RuntimeError("private inference socket required")
        conn=socket.socket(socket.AF_UNIX,socket.SOCK_STREAM)
        try:
            conn.settimeout(self.timeout);conn.connect(str(self.path));check_peer(conn)
        except BaseException:
            conn.close();raise
        self.sock=conn
def infer_local(payload,*,timeout=60,compress=True,path=None,codec=None):
    if not isinstance(payload,dict) or "witness_stream" in payload:raise ValueError("request object required")
    if not 0<timeout<=120:raise ValueError("timeout bound")
    target=pathlib.Path(path) if path else socket_path()
    if codec not in (None,CODEC):raise ValueError("unknown codec")
    selected=None
    if compress and available():
        probe=UnixHTTP(target,timeout)
        try:
            probe.request("OPTIONS","/embed")
            response=probe.getresponse()
            if response.status==204 and response.getheader("X-Xavi-Witness-Codecs")==CODEC: selected=CODEC
        finally:probe.close()
    if len(json.dumps(payload,separators=(",",":"),allow_nan=False).encode())>MAX_REQUEST:raise ValueError("decoded request size")
    wire=prepare(payload,peer_codec=selected,max_raw=MAX_REQUEST)
    encoded="witness_stream" in wire
    data=json.dumps(wire,separators=(",",":"),allow_nan=False).encode()
    if len(data)>MAX_REQUEST:raise ValueError("request size")
    conn=UnixHTTP(target,timeout)
    try:
        headers={"Content-Type":"application/json","Content-Length":str(len(data))}
        if selected:headers["X-Xavi-Accept-Witness-Codec"]=selected
        conn.request("POST","/embed",body=data,headers=headers)
        response=conn.getresponse()
        n=response.getheader("Content-Length")
        if n is None or not 0<=int(n)<=MAX_RESPONSE:raise RuntimeError("response size")
        raw=response.read(int(n)+1)
        if len(raw)!=int(n):raise RuntimeError("incomplete response")
        if response.status!=200:raise RuntimeError(f"local inference HTTP {response.status}")
        result=json.loads(raw)
        return restore(result,peer_codec=selected,max_raw=MAX_RESPONSE),{"request_bytes":len(data),"response_bytes":len(raw),"encoded_request":encoded,"encoded_response":"witness_stream" in result,"codec":selected}
    finally:conn.close()
