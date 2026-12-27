"""Independent subprocess gates, bounded single-thread execution and audit manifest."""
import os,sys,json,subprocess,hashlib,datetime,pathlib,platform,importlib.metadata,argparse
root=pathlib.Path(__file__).resolve().parent
stamp=datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
out=root/"evidence"/stamp; out.mkdir(parents=True,exist_ok=False)
env=dict(os.environ,PYTHONPATH=str(root),OPENBLAS_NUM_THREADS="1",OMP_NUM_THREADS="1",MKL_NUM_THREADS="1",PYTHONDONTWRITEBYTECODE="1")
sources={str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for d in ["wsqit","verification","formal","manuscript","geometry","simulations","benchmarks"] for p in (root/d).rglob("*") if p.is_file() and "__pycache__" not in p.parts and ".backup-dev-rpc-" not in p.name}
for p in [root/"run_harness.py",root/"requirements.txt",root/"README.md",root/"lean-toolchain"]: sources[p.name]=hashlib.sha256(p.read_bytes()).hexdigest()
meta={"time_utc":stamp,"python":sys.version,"platform":platform.platform(),"packages":{},"source_sha256":sources,"results":[]}
for p in ["numpy","sympy","mpmath"]:
    try: meta["packages"][p]=importlib.metadata.version(p)
    except importlib.metadata.PackageNotFoundError: meta["packages"][p]=None
jobs=[(p.name,[sys.executable,str(p)]) for p in sorted((root/"verification").glob("verify_*.py"))]
jobs += [("lean_version",["lean","--version"])]
jobs += [(p.name,["lean",str(p)]) for p in sorted((root/"formal").glob("*.lean"))]
parser=argparse.ArgumentParser()
parser.add_argument('--only',nargs='+',help='Run named gates only; not a full qualification')
args=parser.parse_args()
meta['scope']='targeted' if args.only else 'full'
if args.only:
    unknown=set(args.only)-{name for name,_ in jobs}
    if unknown: parser.error('unknown gates: '+str(sorted(unknown)))
    jobs=[(name,cmd) for name,cmd in jobs if name in args.only]
for name,cmd in jobs:
    try:
        r=subprocess.run(cmd,cwd=root,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
        rc=r.returncode; data=r.stdout
    except (OSError,subprocess.TimeoutExpired) as e: rc=124 if isinstance(e,subprocess.TimeoutExpired) else 127; data=str(e).encode()
    (out/(name+".out")).write_bytes(data); (out/(name+".exit")).write_text(str(rc)+"\n")
    meta["results"].append({"name":name,"exit":rc,"output_sha256":hashlib.sha256(data).hexdigest()})
    print(name,rc,flush=True)
meta["passed"]=all(x["exit"]==0 for x in meta["results"])
meta['full_pass']=meta['scope']=='full' and meta['passed']
(out/"manifest.json").write_text(json.dumps(meta,indent=2,sort_keys=True)+"\n")
print("EVIDENCE",out,"PASS",meta["passed"])
sys.exit(0 if meta["passed"] else 1)
