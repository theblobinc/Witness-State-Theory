
import json
g=json.load(open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab/results/geometry-lean-latest.json"))
sb=g["modules"].get("HodgeSchemeBridge",{})
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab/results/claude-schemebridge-err-0308.txt","w").write(str(sb.get("output",""))[:3500])
rd=g["modules"].get("HodgeRankData",{})
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab/results/claude-rankdata-0308.txt","w").write(str(rd)[:1500])
print("ok")
