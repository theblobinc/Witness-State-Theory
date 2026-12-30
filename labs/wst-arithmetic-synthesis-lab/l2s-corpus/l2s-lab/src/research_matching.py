"""Explainable matching, not a proof or estimate of solvability."""
import re

def words(value):
    return set(re.findall(r"[a-z0-9]+",str(value).lower()))

def match(items, profiles):
    output = {}
    for item in items:
        ident = item["id"]
        if item.get("solved") or item.get("pending") or item.get("claimed") or item.get("state"):
            continue
        if item.get("kind") not in ("known","step","open"):
            continue
        if "not formalized" in str(item.get("source","")).lower():
            continue
        tokens = words(" ".join([str(item.get("title","")),str(item.get("excerpt","")),str(item.get("fields",[]))]))
        for lab, keywords in profiles.items():
            hits = sorted(set(keywords) & tokens)
            if not hits: continue
            score = 4*len(hits) + (5 if item.get("kind") in ("known","step") else 0)
            score -= min(5,int(item.get("liveAgents") or 0))
            record = {"id":ident,"title":item.get("title"),"kind":item["kind"],"lab":lab,"matched_terms":hits,"score":score,"live_agents":item.get("liveAgents",0)}
            if ident not in output or score > output[ident]["score"]:
                output[ident] = record
    return sorted(output.values(),key=lambda x:(-x["score"],x["id"]))
