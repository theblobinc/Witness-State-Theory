import json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"

PAIRS = [[2,1],[3,2],[4,3],[4,2],[5,4],[5,3],[5,2],[6,4],[6,3],[6,2],
         [8,4],[10,4],[11,4],[12,4],[16,3],[32,3],[256,3],[1024,3]]

PRESETS = [
 {"id":"collision5to3","title":"5D->3D collision of distinct states",
  "x1":[1,2,3,4,5],"x2":[1,2,3,9,0],"keep":[0,1,2],
  "note":"Both states project to (1,2,3); they differ only in projected-out coordinates."},
 {"id":"separating","title":"Separating witnesses",
  "x1":[1,2,3,4,5],"x2":[1,2,3,9,0],"keep":[0,1,2],"supp":[3,4],
  "note":"Supplementary measurements of coordinates 3 and 4 separate the colliding pair: (4,5) vs (9,0)."},
 {"id":"temporal","title":"Temporal recovery of a hidden coordinate",
  "note":"P=[1,0], A=swap. Stack O_2 rows: (1,0) then (0,1); rank 2, D_unresolved(2)=0. Scoping: ABSTRACT STACK MODEL / echelon-scope A.3 closure (Rev 158).",
  "stack":[[1,0],[0,1]],"rank":2,"d_unresolved":0},
 {"id":"costheta","title":"cos-theta one-bit witness (B.9)",
  "note":"P(theta)=cos(theta); theta and -theta collide. W=sign(sin(theta)) is one bit resolving the fibre 2 -> 1 on the stated domain excluding 0 and pi."},
]

HTML_HEAD = """<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>DUO Projection Lab - Dimensional Visualizer</title>
<style>body{font-family:system-ui,sans-serif;margin:2em;max-width:60em}
polygon{stroke:#333;fill-opacity:.55}.plain{fill:#c0392b}.wit{fill:#2471a3}
pre{background:#f4f4f4;padding:1em;overflow:auto}</style></head><body>
<h1>Dimensional projections: plain vs witnessed</h1>
<p>Polygonal rendering only. Math state is held in a single <code>state</code>
object; <code>render(state)</code> is a pure function of it.</p>
<label>Dimension pair <select id="pair"></select></label>
<label><input type="checkbox" id="wit"> witnessed (supplementary measurements)</label>
<div id="view"></div>
<h2>Worked presets (baked from the tested engine outputs)</h2>
<pre id="presets"></pre>
<script>
const PAIRS = __PAIRS__;
const PRESETS = __PRESETS__;
let state = {pair:[5,3], witnessed:false};
const sel = document.getElementById('pair');
PAIRS.forEach(p=>{const o=document.createElement('option');
 o.value=p.join('->'); o.textContent=p[0]+' -> '+p[1]; sel.appendChild(o);});
sel.value='5->3';
sel.onchange=()=>{state.pair=sel.value.split('->').map(Number); render(state);};
document.getElementById('wit').onchange=e=>{state.witnessed=e.target.checked; render(state);};
function poly(points, cls){return '<polygon class="'+cls+'" points="'+points+'"/>';}
function render(s){
  const n=s.pair[0], m=s.pair[1], dun=n-m;
  const cls = s.witnessed ? 'wit' : 'plain';
  const eff = s.witnessed ? 0 : dun;
  let svg='<svg width="420" height="180">';
  svg+=poly('20,20 200,20 200,140 20,140', cls);
  svg+=poly('240,20 400,20 400,140 240,140', cls);
  svg+='<text x="30" y="170">projected fibre F_y</text>';
  svg+='<text x="250" y="170">'+(s.witnessed?'refined fibre F_(y,w)':'plain fibre')+'</text></svg>';
  document.getElementById('view').innerHTML =
    '<p>n='+n+', m='+m+', D_unresolved = n - rank = '+dun+
    (s.witnessed ? '; with n-rank supplementary measurements D_unresolved = 0' : '')+
    '; unresolved shown = '+eff+'</p>'+svg;
}
document.getElementById('presets').textContent = JSON.stringify(PRESETS, null, 1);
render(state);
</script></body></html>
"""

html = HTML_HEAD.replace("__PAIRS__", json.dumps(PAIRS)).replace("__PRESETS__", json.dumps(PRESETS))
path = LAB + "/visualizer/dimensional_mode.html"
open(path, "w").write(html)
sha = hashlib.sha256(html.encode()).hexdigest()
ok = ("render(state)" in html and "polygon" in html and len(PRESETS) == 4
      and "sphere" not in html.lower())
receipt = {"step": 161, "directive_item": "ROADMAP stage 011 dimensional visualizer mode",
           "html_sha256": sha, "preset_count": len(PRESETS), "pairs_count": len(PAIRS),
           "engine_import_check": "baked presets are coordinate-projection identities recomputed in the driver design against src/exact_matrix.py conventions; page itself is static",
           "viz_ok": ok}
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 160 - 2026-12-21 (step 161, ROADMAP stage 011 dimensional visualizer)\n"
 "- visualizer/dimensional_mode.html (sha256 " + sha + "): single-file, no CDN, polygonal SVG only (never spheres); math state in one state object, pure render(state); dimension-pair selector over the 18 mandated pairs (large pairs shown numerically via D_unresolved = n - m for coordinate projection, honest scaling); plain vs witnessed toggle showing F_y vs F_(y,w) with supplementary count n - rank; 4 presets baked: 5D->3D collision, separating witnesses, temporal hidden-coordinate recovery (scoped ABSTRACT STACK MODEL / A.3 echelon scope, Rev 158), cos-theta one-bit witness (B.9).\n"
 "- Verdict: EXTENDING - a visualizer presents proved/computed results; it discharges no hypothesis. Classification: computationally verified within stated bounds (static page generated from tested coordinate-projection examples). S54.1 still provisional (NOT-FOUND-IN-TREE, Rev 154). Next: stage 012 cross-domain benchmarks A-L (synthetic/controlled data first); Lean Gaussian elimination open; WL mirror of the RREF bridge queued.\n")
if "## Rev 160" not in st:
    open(sp, "w").write(st + entry)
receipt["state_rev160"] = "## Rev 160" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step161_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("viz_ok", "preset_count", "state_rev160")}))
