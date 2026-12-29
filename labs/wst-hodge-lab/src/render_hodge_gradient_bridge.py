#!/usr/bin/env python3
"""Render a self-contained, offline interactive real-patch control viewer."""
import argparse
import json
from pathlib import Path

HTML = r"""<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Hodge tensor–gradient bridge | control viewer</title>
<style>
:root{color-scheme:light dark;font-family:system-ui,sans-serif}body{max-width:1200px;margin:auto;padding:24px;background:#111827;color:#e5e7eb}h1{font-size:clamp(22px,3vw,32px);margin:0 0 8px}p{line-height:1.5;color:#cbd5e1}.panels{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:16px}article{border:1px solid #374151;background:#172033;border-radius:12px;padding:16px}h2{font-size:19px;margin:0 0 8px}.controls{display:flex;flex-wrap:wrap;gap:24px;margin:22px 0}label{display:grid;gap:4px;min-width:160px}canvas{width:100%;height:auto;background:#0f172a;border-radius:8px;display:block}output{font-variant-numeric:tabular-nums;font-family:monospace}.positive{color:#6ee7b7}.negative{color:#fbbf24}small{color:#94a3b8}button{border:1px solid #64748b;border-radius:8px;background:#273449;color:white;padding:8px 12px}
</style></head><body><h1>Tensor × gradient: geometric bridge tests</h1>
<p>Rotate the two real patches. Both possess rank-two tangent distributions; only the Kalmár control has the displayed polynomial first integral. The exponential control has no algebraic leaf of the indicated dimension.</p>
<div class="controls"><label>Azimuth <input id="yaw" type="range" min="-180" max="180" value="-42"></label><label>Elevation <input id="pitch" type="range" min="5" max="75" value="28"></label><label>Sample position <input id="sample" type="range" min="0" max="100" value="45"></label><label><span>Vectors</span><input id="vectors" type="checkbox" checked></label><button id="reset">Reset view</button></div>
<div class="panels"><article><h2 class="positive">Algebraic Kalmár leaf (degree index 114)</h2><p>H(x,y,w) = w² − G(x,y) = 0</p><canvas id="left" width="660" height="470" aria-label="Algebraic surface with tangent directions"></canvas><p>Normalized polynomial residual: <output id="leftres"></output></p><small>Coordinates: x,y ∈ [0,0.22]; vertical axis is w/√G(0,0). Display axes independently scaled.</small></article>
<article><h2 class="negative">Transcendental Poisson leaf</h2><p>Y = exp(X), Z free</p><canvas id="right" width="660" height="470" aria-label="Exponential surface with tangent directions"></canvas><p>Analytic equation residual: <output id="rightres"></output></p><small>Coordinates: X,Z ∈ [−1,1]. The analytic residual vanishes, but the leaf is Zariski dense in affine three-space.</small></article></div>
<p><strong>Scope:</strong> real-patch visualization and mathematical controls, not a proof of global algebraic cycle realization or the Hodge conjecture. Display residuals are floating-point diagnostics; exact symbolic certificates are replayed separately.</p>
<script>
"use strict";
const T=__TABLE__, n=25, norm=Math.sqrt(T[0][0]);
const by=id=>document.getElementById(id);
function G(x,y){let g=0;for(let i=0;i<5;i++)for(let j=0;j<5;j++)g+=T[i][j]*x**i*y**j;return g}
function deriv(x,y,a){let g=0;for(let i=0;i<5;i++)for(let j=0;j<5;j++){if(a===0&&i)g+=i*T[i][j]*x**(i-1)*y**j;if(a===1&&j)g+=j*T[i][j]*x**i*y**(j-1)}return g}
const zmax=Math.sqrt(G(.22,.22))/norm;
function positive(u,v){let x=.22*u,y=.22*v,z=Math.sqrt(G(x,y))/norm;return [2*u-1,2*v-1,2*(z-1)/(zmax-1)-1]}
function negative(u,v){let x=2*u-1;return [x,2*(Math.exp(x)-Math.exp(-1))/(Math.E-Math.exp(-1))-1,2*v-1]}
function project(p){let a=Number(by("yaw").value)*Math.PI/180,b=Number(by("pitch").value)*Math.PI/180;let x=p[0]*Math.cos(a)-p[1]*Math.sin(a),y=p[0]*Math.sin(a)+p[1]*Math.cos(a);return [330+154*x,225-154*(p[2]*Math.cos(b)-y*Math.sin(b)),y*Math.cos(b)+p[2]*Math.sin(b)]}
function path(c,pts,fill,stroke){c.beginPath();pts.forEach((p,i)=>i?c.lineTo(p[0],p[1]):c.moveTo(p[0],p[1]));if(fill){c.closePath();c.fillStyle=fill;c.fill()}if(stroke){c.strokeStyle=stroke;c.stroke()}}
function arrow(c,p,q,color){let a=project(p),b=project(q),theta=Math.atan2(b[1]-a[1],b[0]-a[0]);c.lineWidth=2.4;path(c,[a,b],null,color);path(c,[b,[b[0]-9*Math.cos(theta-.5),b[1]-9*Math.sin(theta-.5)],[b[0]-9*Math.cos(theta+.5),b[1]-9*Math.sin(theta+.5)]],color,null)}
function add(p,v,s){return p.map((x,i)=>x+s*v[i])}
function unit(v){let l=Math.hypot(...v);return v.map(x=>x/l)}
function draw(id,f,pos){const c=by(id).getContext("2d");c.clearRect(0,0,660,470);
let cells=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++){let pts=[f(i/n,j/n),f((i+1)/n,j/n),f((i+1)/n,(j+1)/n),f(i/n,(j+1)/n)].map(project);cells.push({pts,d:pts.reduce((s,p)=>s+p[2],0)/4,t:(i+j)/(2*n)})}cells.sort((a,b)=>a.d-b.d);c.lineWidth=.5;for(let q of cells){let hue=pos?165+30*q.t:20+35*q.t;path(c,q.pts,"hsla("+hue+",63%,"+(29+23*q.t)+"%,.92)","#ffffff14")}
let origin=[-1,-1,-1];c.lineWidth=1;for(let i=0;i<3;i++){let end=origin.slice();end[i]=1.25;arrow(c,origin,end,"#94a3b8");let pp=project(end);c.fillStyle="#e2e8f0";c.font="14px system-ui";c.fillText((pos?["x","y","w/√G₀"]:["X","Y","Z"])[i],pp[0]+5,pp[1]-5)}
let u=Number(by("sample").value)/100,v=.5,p=f(u,v),d1,d2;
if(pos){let x=.22*u,y=.22*v,g=G(x,y),w=Math.sqrt(g);d1=[2,0,.22*deriv(x,y,0)/(w*norm*(zmax-1))];d2=[0,2,.22*deriv(x,y,1)/(w*norm*(zmax-1))];by("leftres").value=((w*w-g)/g).toExponential(2)}
else{let x=2*u-1,y=Math.exp(x);d1=[2,4*y/(Math.E-Math.exp(-1)),0];d2=[0,0,2];by("rightres").value=(y-Math.exp(x)).toExponential(2)}
let k=project(p);c.beginPath();c.arc(k[0],k[1],5,0,2*Math.PI);c.fillStyle="#fff";c.fill();if(by("vectors").checked){arrow(c,p,add(p,unit(d1),.42),"#fbbf24");arrow(c,p,add(p,unit(d2),.42),"#60a5fa")}}
function render(){draw("left",positive,true);draw("right",negative,false)}
for(let id of ["yaw","pitch","sample","vectors"])by(id).addEventListener("input",render);by("reset").addEventListener("click",()=>{by("yaw").value=-42;by("pitch").value=28;by("sample").value=45;by("vectors").checked=true;render()});render();
</script></body></html>"""

def render(source, out):
    data = json.loads(source.read_text())
    t = next(r for r in data["rows"] if r["degree_index"] == 114)["slices"][1]["table"]
    assert len(t) == 5 and all(len(row) == 5 for row in t)
    assert all(isinstance(c, int) and 0 < c < 2**53 for row in t for c in row)
    out.write_text(HTML.replace("__TABLE__", json.dumps(t)), encoding="utf-8")

if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    render(a.input, a.out)
