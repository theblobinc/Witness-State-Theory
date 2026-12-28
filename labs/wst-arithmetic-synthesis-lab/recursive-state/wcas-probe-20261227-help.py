import subprocess, json
outs={}
for name,argv in [("help",["/usr/bin/python3","/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py","--help"]),("runext_help",["/bin/sh","/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/run-ext.sh","--help"])]:
    try:
        p=subprocess.run(argv,capture_output=True,text=True,timeout=120)
        outs[name]={"rc":p.returncode,"out":p.stdout[-1500:],"err":p.stderr[-1500:]}
    except Exception as e:
        outs[name]={"exc":str(e)}
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/wcas-probe-20261227-help.json","w").write(json.dumps(outs,indent=1))
