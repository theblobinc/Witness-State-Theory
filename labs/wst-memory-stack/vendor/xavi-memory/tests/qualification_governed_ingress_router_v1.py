import runpy
from core.witness_semantic_router import rank_faculty
fixture=runpy.run_path("/test_ingress.py")
w=fixture["w"]
base={"capabilities":["chat"],"modalities":["text"],"execution_ready":True,"routable_in_theory":True}
models=[dict(base,model_id="coder",categories=["coding"]),dict(base,model_id="general",categories=["general_chat"]),dict(base,model_id="excluded",categories=["coding"],capabilities=["image_generation"],modalities=["image"])]
request={"query":"please help","capabilities":["chat"],"modality":"text"}
before=rank_faculty({"models":models},request)
after=rank_faculty({"models":models},dict(request,witnesses=w))
def row(plan,model):return next(x for x in plan["selected"] if x["model_id"]==model)
assert row(before,"coder")["routing_factors"]["witness_fit"]==0
assert row(after,"coder")["routing_factors"]["witness_fit"]>0
assert row(after,"coder")["routing_score"]>row(before,"coder")["routing_score"]
assert any(x["model_id"]=="excluded" for x in after["excluded"])
assert after["authority"]=="candidate-routing-only"
print("PASS: actual Router witness-aware ranking consumes governed ingress fixture evidence; hard capability and modality gates retained")
