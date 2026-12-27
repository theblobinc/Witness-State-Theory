"""Render verified edge bundles, with coincident boundaries and seam diagnostics.
2D exact lattice display; no projection of higher-dimensional faces is implied.
"""
import json,sys
from pathlib import Path
from html import escape
from wsqit.edge_witness import verify,_mesh,_uz

def render(raw):
    verify(raw); o=json.loads(raw); m=o["mesh"]
    g=_mesh(m["mode"],tuple(_uz(x) for x in m["shape"]))
    if g.dimension!=2:raise ValueError("2D view only; higher dimensional mesh requires explicit projection")
    if len(g.faces)>256:raise ValueError("view limit")
    fs=[g.display_vertices(f) for f in g.faces]
    coords={p:tuple(v) for f,vs in zip(g.faces,fs) for p,v in zip(f.vertices,vs)}
    xmin=min(x for x,y in coords.values()); ymin=min(y for x,y in coords.values())
    xmax=max(x for x,y in coords.values()); ymax=max(y for x,y in coords.values())
    scale=min(100,1000/max(1,xmax-xmin,ymax-ymin))
    def point(p):
        x,y=coords[p];return (24+(x-xmin)*scale,48+(ymax-y)*scale)
    w=(xmax-xmin)*scale+48;h=(ymax-ymin)*scale+80
    lines=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{w:.2f}" height="{h:.2f}" viewBox="0 0 {w:.2f} {h:.2f}">','<rect width="100%" height="100%" fill="white"/>','<text x="12" y="20" font-family="sans-serif" font-size="12">Shared-edge witness mesh</text>']
    for i,f in enumerate(g.faces,1):
        ps=[point(p) for p in f.vertices]; cx=sum(x for x,y in ps)/len(ps);cy=sum(y for x,y in ps)/len(ps)
        lines.append('<polygon points="'+' '.join(f'{x:.4f},{y:.4f}' for x,y in ps)+'" fill="'+("#e6f0ff" if i%2 else "#e5f6ee")+'" stroke="#64748b" stroke-width="1.2"/>')
        lines.append(f'<text x="{cx:.4f}" y="{cy:.4f}" font-family="sans-serif" font-size="10" text-anchor="middle">W{i}</text>')
    for seam in o["seams"]:
        rel=[e["relation"] for c in seam["comparisons"] for e in c["endpoints"]]
        if any(r["kind"]=="incompatible-domain" for r in rel):color="#64748b"; label="Incompatible domain"
        elif all(r["kind"]=="identical-function" for r in rel):color="#16834a";label="Identical endpoint functions"
        elif all(r["reference_agreement"]=="agrees" for r in rel):color="#b7791f";label="Reference agreement; distinct functions"
        else:color="#b83232";label="Reference disagreement"
        a,b=[point(tuple(_uz(x) for x in p)) for p in seam["edge"]]
        lines.append(f'<line x1="{a[0]:.4f}" y1="{a[1]:.4f}" x2="{b[0]:.4f}" y2="{b[1]:.4f}" stroke="{color}" stroke-width="3"><title>{escape(label)}</title></line>')
    return "\n".join(lines+["</svg>"])
if __name__=="__main__":
    Path(sys.argv[2]).write_text(render(Path(sys.argv[1]).read_bytes()))
