<?php defined('C5_EXECUTE') or die('Access Denied.'); ?>
<style>
.wsl{font-family:system-ui,-apple-system,"Segoe UI",sans-serif;color:#e8e6df;background:#14151a;border-radius:12px;padding:20px 22px;max-width:1060px;margin:0 auto}
.wsl h1{font-size:24px;margin:0 0 4px;color:#f4f1e8}
.wsl h2{font-size:15px;margin:18px 0 8px;color:#cdbf9a;text-transform:uppercase;letter-spacing:.06em}
.wsl p{line-height:1.45;color:#b9b6ac}
.wsl .sub{color:#8f8c82;margin:0 0 8px}
.wsl .grid{display:flex;gap:18px;flex-wrap:wrap}
.wsl .card{background:#1d1f26;border:1px solid #33363f;border-radius:10px;padding:14px 16px;flex:1 1 300px;min-width:290px}
.wsl label{display:block;font-size:12px;color:#9d9a8e;margin:8px 0 3px}
.wsl input[type=text],.wsl input[type=number]{width:100%;box-sizing:border-box;background:#101116;border:1px solid #3a3d47;color:#f0eee6;border-radius:6px;padding:6px 8px;font-size:14px}
.wsl .wrow{display:flex;gap:6px;flex-wrap:wrap}
.wsl .wrow div{flex:1 1 52px}
.wsl button{background:#8a6d2f;color:#fff;border:0;border-radius:6px;padding:7px 12px;font-size:13px;cursor:pointer;margin:6px 6px 0 0}
.wsl button:hover{background:#a5823a}
.wsl button.ghost{background:#2a2d36;color:#d8d5cb}
.wsl .val{font-size:20px;color:#f4f1e8}
.wsl .mono{font-family:ui-monospace,Menlo,Consolas,monospace;font-size:12.5px;word-break:break-all;color:#cfd3c0}
.wsl .ok{color:#9ec49a}.wsl .bad{color:#e0a19a}
.wsl svg{display:block;margin:4px auto}
.wsl .note{font-size:12.5px;color:#8f8c82}
.wsl select{background:#101116;color:#f0eee6;border:1px solid #3a3d47;border-radius:6px;padding:6px}
</style>
<div class="wsl">
<h1>Witness State Lab</h1>
<p class="sub">WSQIT weighted-polygon explorer &mdash; exact rational arithmetic, in the browser. Package v0.2.0.</p>
<p>A weighted polygon <span class="mono">P = (n, c, w&#8321;&hellip;w&#8346;, &delta;)</span> decodes to the single number
<span class="mono">Z = c + &Sigma;w&#7522; &minus; &delta;</span>. That number is the <em>collapsed observable</em>: many different
witnesses share it. The Lab keeps the typed record next to the number, so you can watch exactly what a collapse keeps &mdash; and what it throws away.</p>

<div class="grid">
<div class="card">
<h2>Witness A</h2>
<svg id="svgA" width="240" height="240" viewBox="0 0 240 240"></svg>
<label>Preset</label>
<select id="presetA"></select>
<label>Vertices n</label>
<input type="number" id="nA" min="3" max="10" step="1">
<label>Centre weight c</label>
<input type="text" id="cA">
<label>Defect &delta;</label>
<input type="text" id="dA">
<label>Vertex weights w&#7522; (integers, decimals, or fractions like 3/2)</label>
<div class="wrow" id="wA"></div>
<div>
<button id="rotA">Rotate labelling +1</button>
<button id="canA" class="ghost">Canonical rotation</button>
</div>
<p>Decoded observable <span class="mono">Z&#8336;</span>: <span class="val" id="zA"></span></p>
<p>Witness record:<br><span class="mono" id="recA"></span></p>
<p>SHA-256 identity:<br><span class="mono" id="hashA"></span></p>
<p>Canonical form:<br><span class="mono" id="canonA"></span></p>
</div>

<div class="card">
<h2>Witness B</h2>
<svg id="svgB" width="240" height="240" viewBox="0 0 240 240"></svg>
<label>Preset</label>
<select id="presetB"></select>
<label>Vertices n</label>
<input type="number" id="nB" min="3" max="10" step="1">
<label>Centre weight c</label>
<input type="text" id="cB">
<label>Defect &delta;</label>
<input type="text" id="dB">
<label>Vertex weights w&#7522;</label>
<div class="wrow" id="wB"></div>
<div>
<button id="rotB">Rotate labelling +1</button>
<button id="canB" class="ghost">Canonical rotation</button>
</div>
<p>Decoded observable <span class="mono">Z&#8345;</span>: <span class="val" id="zB"></span></p>
<p>Witness record:<br><span class="mono" id="recB"></span></p>
<p>SHA-256 identity:<br><span class="mono" id="hashB"></span></p>
<p>Canonical form:<br><span class="mono" id="canonB"></span></p>
</div>
</div>

<div class="card" style="margin-top:18px">
<h2>Comparison &mdash; similarity is not identity</h2>
<p id="cmpZ"></p>
<p id="cmpId"></p>
<p id="cmpCan"></p>
<div><button id="mkCollapse">Make B a collapse of A</button></div>
<p class="note">The collapse button permutes B&rsquo;s weights and adjusts B&rsquo;s defect so that Z&#8345; = Z&#8336; exactly,
while B&rsquo;s witness record &mdash; and its SHA-256 identity &mdash; stay different. Equal observable, different witness.
Rotating a labelling changes the record but neither Z nor the canonical form: the basepoint is witness data, not observable data.</p>
</div>

<p class="note" style="margin-top:14px">Arithmetic is exact (BigInt rationals), matching the WSQIT engine&rsquo;s discipline on
prod4 (<span class="mono">/datastore2/xavi-wg/math/wst-quantum-information</span>), where the same records are verified by the
Python suites and Lean kernels. This page is the interactive front end; the engine remains the source of truth.</p>
</div>

<script>
(function(){
"use strict";
function bgcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){var t=a%b;a=b;b=t}return a||1n}
function F(n,d){d=d||1n;if(d<0n){n=-n;d=-d}var g=bgcd(n,d);return{n:n/g,d:d/g}}
function parseF(s){s=String(s).trim();if(!s)return F(0n);
  if(s.indexOf('/')>=0){var p=s.split('/');return F(BigInt(p[0]),BigInt(p[1]||'1'))}
  if(s.indexOf('.')>=0){var q=s.split('.');var neg=q[0].startsWith('-');var ip=BigInt(q[0]||'0');var fr=(q[1]||'');var den=10n**BigInt(fr.length);var num=ip*den+(neg?-1n:1n)*BigInt(fr||'0');return F(num,den)}
  return F(BigInt(s))}
function addF(a,b){return F(a.n*b.d+b.n*a.d,a.d*b.d)}
function subF(a,b){return F(a.n*b.d-b.n*a.d,a.d*b.d)}
function eqF(a,b){return a.n===b.n&&a.d===b.d}
function fmtF(f){if(f.d===1n)return f.n.toString();var dec=Number(f.n)/Number(f.d);return f.n+'/'+f.d+' ('+dec.toFixed(4).replace(/0+$/,'').replace(/\.$/,'')+')'}
function recStr(P){return 'P(n='+P.w.length+',c='+P.c.n+'/'+P.c.d+',w=['+P.w.map(function(x){return x.n+'/'+x.d}).join(',')+'],d='+P.d.n+'/'+P.d.d+')'}
function decode(P){var z=P.c;for(var i=0;i<P.w.length;i++)z=addF(z,P.w[i]);return subF(z,P.d)}
function rotations(w){var out=[];for(var k=0;k<w.length;k++){out.push(w.slice(k).concat(w.slice(0,k)))}return out}
function canonW(w){var rs=rotations(w).map(function(r){return r.map(function(x){return x.n+'/'+x.d}).join(',')});rs.sort();var s=rs[0];return s}
async function sha(s){var b=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(s));return Array.from(new Uint8Array(b)).map(function(x){return x.toString(16).padStart(2,'0')}).join('')}
var PRESETS={
 'Triangle (3,1,1,1,1;0)':{c:'1',d:'0',w:['1','1','1']},
 'Square balanced (4,2,..;0)':{c:'2',d:'0',w:['1','1','1','1']},
 'Pronic hexagon':{c:'1',d:'1',w:['2','6','12','20','30','42']},
 'Weighted pentagon':{c:'3/2',d:'1/2',w:['1','2','3','4','5']},
 'Defect square':{c:'0',d:'2',w:['3','1','4','1']}
};
function W(id){return document.getElementById(id)}
function buildWeights(side,P){var box=W('w'+side);box.innerHTML='';P.w.forEach(function(_,i){var dv=document.createElement('div');var inp=document.createElement('input');inp.type='text';inp.value=P.w[i].n+'/'+P.w[i].d;if(P.w[i].d===1n)inp.value=P.w[i].n.toString();inp.dataset.idx=i;inp.addEventListener('input',function(){read(side)});dv.appendChild(inp);box.appendChild(dv)})}
function read(side){var P=state[side];P.c=parseF(W('c'+side).value);P.d=parseF(W('d'+side).value);var ins=W('w'+side).querySelectorAll('input');P.w=Array.from(ins).map(function(x){return parseF(x.value)});render(side)}
function draw(side){var P=state[side];var svg=W('svg'+side);var cx=120,cy=120,R=86;var pts=[];var n=P.w.length;for(var i=0;i<n;i++){var a=-Math.PI/2+2*Math.PI*i/n;pts.push([cx+R*Math.cos(a),cy+R*Math.sin(a)])}
  var s='<polygon points="'+pts.map(function(p){return p[0].toFixed(1)+','+p[1].toFixed(1)}).join(' ')+'" fill="rgba(138,109,47,.15)" stroke="#cdbf9a" stroke-width="1.5"/>';
  s+='<circle cx="'+cx+'" cy="'+cy+'" r="17" fill="#2a2d36" stroke="#cdbf9a"/><text x="'+cx+'" y="'+(cy+4)+'" fill="#f4f1e8" font-size="11" text-anchor="middle">'+P.c.n+(P.c.d===1n?'':'/'+P.c.d)+'</text>';
  pts.forEach(function(p,i){var wv=Number(P.w[i].n)/Number(P.w[i].d);var r=9+Math.min(9,Math.abs(wv));s+='<circle cx="'+p[0].toFixed(1)+'" cy="'+p[1].toFixed(1)+'" r="'+r.toFixed(1)+'" fill="#1d1f26" stroke="#8a6d2f" stroke-width="2"/><text x="'+p[0].toFixed(1)+'" y="'+(p[1]+4).toFixed(1)+'" fill="#f4f1e8" font-size="10.5" text-anchor="middle">'+P.w[i].n+(P.w[i].d===1n?'':'/'+P.w[i].d)+'</text>'});
  svg.innerHTML=s}
async function render(side){var P=state[side];draw(side);var z=decode(P);W('z'+side).textContent=fmtF(z);var rec=recStr(P);W('rec'+side).textContent=rec;W('hash'+side).textContent=await sha(rec);var cn='w=['+canonW(P.w)+']';W('canon'+side).textContent=cn;P._z=z;P._canon=cn;compare()}
function compare(){var A=state.A,B=state.B;if(!A._z||!B._z)return;
  W('cmpZ').innerHTML=eqF(A._z,B._z)?'<span class="ok">Z&#8336; = Z&#8345; = '+fmtF(A._z)+'</span> &mdash; the collapsed observables agree.':'<span class="bad">Z&#8336; = '+fmtF(A._z)+' &ne; Z&#8345; = '+fmtF(B._z)+'</span> &mdash; the observables differ.';
  W('cmpId').innerHTML=(recStr(A)===recStr(B))?'<span class="ok">The witness records are identical.</span>':'<span class="bad">The witness records differ</span> &mdash; different typed witnesses, whatever the numbers say.';
  W('cmpCan').innerHTML=(A._canon===B._canon)?'<span class="ok">Canonical forms agree</span> &mdash; the two records are the same up to choice of basepoint.':'Canonical forms differ &mdash; not even a relabelling identifies them.'}
var state={A:{c:F(1n),d:F(0n),w:[F(1n),F(1n),F(1n)]},B:{c:F(2n),d:F(0n),w:[F(1n),F(1n),F(1n),F(1n)]}};
function loadPreset(side,key){var pr=PRESETS[key];state[side]={c:parseF(pr.c),d:parseF(pr.d),w:pr.w.map(parseF)};syncInputs(side)}
function syncInputs(side){var P=state[side];W('n'+side).value=P.w.length;W('c'+side).value=fmtPlain(P.c);W('d'+side).value=fmtPlain(P.d);buildWeights(side,P);render(side)}
function fmtPlain(f){return f.d===1n?f.n.toString():(f.n+'/'+f.d)}
['A','B'].forEach(function(side){var sel=W('preset'+side);Object.keys(PRESETS).forEach(function(k){var o=document.createElement('option');o.value=k;o.textContent=k;sel.appendChild(o)});sel.addEventListener('change',function(){loadPreset(side,sel.value)});
  W('n'+side).addEventListener('change',function(){var n=Math.max(3,Math.min(10,parseInt(W('n'+side).value)||3));var P=state[side];while(P.w.length<n)P.w.push(F(1n));P.w=P.w.slice(0,n);syncInputs(side)});
  W('c'+side).addEventListener('input',function(){read(side)});W('d'+side).addEventListener('input',function(){read(side)});
  W('rot'+side).addEventListener('click',function(){var P=state[side];P.w=P.w.slice(1).concat(P.w.slice(0,1));syncInputs(side)});
  W('can'+side).addEventListener('click',function(){var P=state[side];var target=canonW(P.w);for(var k=0;k<P.w.length;k++){var r=P.w.slice(k).concat(P.w.slice(0,k));if(r.map(function(x){return x.n+'/'+x.d}).join(',')===target){P.w=r;break}}syncInputs(side)})});
W('presetA').value='Triangle (3,1,1,1,1;0)';W('presetB').value='Square balanced (4,2,..;0)';
syncInputs('A');syncInputs('B');
W('mkCollapse').addEventListener('click',function(){var A=state.A;var perm=A.w.slice().reverse();var B={c:A.c,d:A.d,w:perm};var zA=decode(A),zB=decode(B);B.d=addF(B.d,subF(zB,zA));state.B=B;W('presetB').selectedIndex=-1;syncInputs('B')});
})();
</script>
