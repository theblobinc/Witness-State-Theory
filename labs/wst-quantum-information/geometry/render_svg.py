"""Render polygon records as separate convex planar panels. No sphere.
Edges are layout; fill color of each vertex encodes sign, labels show value.
Run: python3 geometry/render_svg.py geometry/examples/bell-plus.json output.svg
"""
import sys,json,html,math
from pathlib import Path
def render(record):
    panels=record["layers"]; cols=min(3,len(panels)); rows=math.ceil(len(panels)/cols)
    pw,ph=360,300
    lines=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{cols*pw}" height="{rows*ph+50}" viewBox="0 0 {cols*pw} {rows*ph+50}">',
           '<rect width="100%" height="100%" fill="#fff"/>',
           '<text x="16" y="24" font-family="sans-serif" font-size="16">Witness polygon complex — separate subsystem supports</text>']
    for i,p in enumerate(panels):
        ox=(i%cols)*pw; oy=(i//cols)*ph+40
        vertices=p["vertices"]; m=len(vertices)
        # Affine scaling of the exact moment-curve layout; retain convexity.
        pts=[(ox+40+280*v["xy"][0]/(m-1),oy+220-160*v["xy"][1]/((m-1)**2)) for v in vertices]
        lines.append(f'<text x="{ox+16}" y="{oy+20}" font-family="sans-serif" font-size="13">Support {html.escape(str(p["support"]))} | {m} vertices</text>')
        lines.append('<polygon points="'+' '.join(f'{x:.3f},{y:.3f}' for x,y in pts)+'" fill="#eef2ff" stroke="#345caa" stroke-width="1.5"/>')
        for j,(v,(x,y)) in enumerate(zip(vertices,pts)):
            z=v["value"]; val=z[0]/z[1] if isinstance(z,list) else z
            color="#245bb0" if val>1e-12 else "#b64c31" if val< -1e-12 else "#8190a4"
            label=html.escape('/'.join(v["term"])+f' = {val:.4g}')
            lines.append(f'<circle cx="{x:.3f}" cy="{y:.3f}" r="4" fill="{color}"><title>{label}</title></circle>')
            if m<=12: lines.append(f'<text x="{x:.3f}" y="{y+(-10 if j%2 else 15):.3f}" text-anchor="middle" font-family="sans-serif" font-size="9">{label}</text>')
    lines.append('</svg>')
    return '\n'.join(lines)
if __name__=="__main__":
    Path(sys.argv[2]).write_text(render(json.loads(Path(sys.argv[1]).read_text())))
