"""Planar or isometric SVG view of an integer polygon grid.
Higher-dimensional grids require an explicit slice on all undisplayed axes.
A view is not the mathematical identity. Connections join declared ports.
"""
import math,sys
from pathlib import Path
from html import escape
from wsqit.polygon_grid import decode

def render(g,axes=(0,1),fixed=None):
    axes=tuple(axes);fixed=dict(fixed or {})
    if len(axes) not in (2,3) or len(set(axes))!=len(axes) or any(type(i) is not int or not 0<=i<g.axes for i in axes):raise ValueError("display axes")
    if set(fixed)!=set(range(g.axes))-set(axes):raise ValueError("explicit slice required")
    nodes=[n for n in g.nodes if all(n.position[i]==v for i,v in fixed.items())]
    if not nodes:raise ValueError("empty slice")
    if len(nodes)>256 or any(n.sides>128 for n in nodes):raise ValueError("SVG view resource limit")
    centers={}
    for n in nodes:
        p=[n.position[i] for i in axes]
        centers[n.position]=(100*p[0],100*p[1]) if len(p)==2 else (90*(p[0]-p[1]),45*(p[0]+p[1])-100*p[2])
    xmin=min(x for x,y in centers.values()); ymin=min(y for x,y in centers.values())
    centers={p:(x-xmin+55,y-ymin+65) for p,(x,y) in centers.items()}
    width=max(x for x,y in centers.values())+55; height=max(y for x,y in centers.values())+55
    if width>20000 or height>20000:raise ValueError("SVG extent limit")
    points={}
    for n in nodes:
        x,y=centers[n.position]
        for i in range(1,n.sides+1):
            a=2*math.pi*(i-1)/n.sides
            points[(n.position,i)]=(x+26*math.sin(a),y-26*math.cos(a))
    out=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}">','<rect width="100%" height="100%" fill="white"/>',f'<text x="12" y="20" font-family="sans-serif" font-size="12">{g.axes}D grid / {len(axes)}D view / {len(nodes)} polygons</text>']
    for e in g.links:
        a=points.get((e.a.position,e.a.vertex));b=points.get((e.b.position,e.b.vertex))
        if a is not None and b is not None:
            out.append(f'<line x1="{a[0]:.3f}" y1="{a[1]:.3f}" x2="{b[0]:.3f}" y2="{b[1]:.3f}" stroke="#7b899e" stroke-width="1.5"'+(' stroke-dasharray="4 3"' if e.kind=="explicit" else '')+'/>')
    for n in nodes:
        ps=[points[(n.position,i)] for i in range(1,n.sides+1)];x,y=centers[n.position]
        out.append('<polygon points="'+' '.join(f'{a:.3f},{b:.3f}' for a,b in ps)+'" fill="#e9f1ff" stroke="#2463a9" stroke-width="1.5"/>')
        for a,b in ps:out.append(f'<circle cx="{a:.3f}" cy="{b:.3f}" r="2.5" fill="#2463a9"/>')
        out.append(f'<text x="{x}" y="{y+3}" text-anchor="middle" font-family="sans-serif" font-size="9">{escape(str(n.position))}</text>')
    return "\n".join(out+["</svg>"])
if __name__=="__main__":
    g=decode(Path(sys.argv[1]).read_bytes())
    axes=tuple(map(int,sys.argv[3].split(","))) if len(sys.argv)>3 else (0,1)
    fixed=dict(tuple(map(int,x.split(":"))) for x in sys.argv[4].split(",")) if len(sys.argv)>4 else {}
    Path(sys.argv[2]).write_text(render(g,axes,fixed))
