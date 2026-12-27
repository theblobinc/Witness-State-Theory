import json
import threading
import time

from xavi_memory.faculty import ObserverFaculty, ObserverProfile


def test_router_profiles_merge_with_static_override(monkeypatch):
    class Response:
        def __enter__(self): return self
        def __exit__(self,*a): return False
        def read(self): return b''
    payload={'observers':[{'observer_id':'router:p4:qwen','endpoint':'http://10.77.0.1:11436','protocol':'ollama-generate','model':'qwen','modalities':['text'],'tasks':['observe'],'capabilities':['chat']}]}
    class JsonResponse(Response): pass
    monkeypatch.setenv('XAVI_MEMORY_ROUTER_URL','http://10.77.0.1:18780')
    monkeypatch.delenv('XAVI_MEMORY_OBSERVERS_JSON',raising=False); monkeypatch.delenv('XAVI_MEMORY_OBSERVERS_FILE',raising=False)
    monkeypatch.setattr('urllib.request.urlopen',lambda *a,**k: JsonResponse())
    monkeypatch.setattr(json,'load',lambda response: payload)
    f=ObserverFaculty.from_env()
    assert 'router:p4:qwen' in f.profiles
    assert 'chat' in f.profiles['router:p4:qwen'].capabilities


def test_observe_many_runs_concurrently(monkeypatch):
    profiles=[ObserverProfile(observer_id=f'm{i}',endpoint=f'http://m{i}',protocol='openai-chat') for i in range(4)]
    f=ObserverFaculty(profiles)
    lock=threading.Lock(); active=0; peak=0
    def fake(profile,**kwargs):
        nonlocal active,peak
        with lock: active+=1; peak=max(peak,active)
        time.sleep(.05)
        with lock: active-=1
        return {'stance':'uncertain','confidence':.5,'value':profile.observer_id}
    monkeypatch.setattr(f,'observe',fake)
    result=f.observe_many(base_object={'source_digest':'x'},modality='text',limit=4)
    assert peak >= 2
    assert result['selected']==['m0','m1','m2','m3']
    assert [x['value'] for x in result['outputs']]==['m0','m1','m2','m3']
