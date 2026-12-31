//! Prooffinder core, compiled to WebAssembly.
//!
//! Input:  the reduction-graph JSON exactly as exported by the Python
//!         scaffold (REDUCTION-GRAPH-*.json): a `nodes` object mapping
//!         node names to {has_proof, reductions, route, state}, and a
//!         `hyperedges` list of {from, reduction, to[]} records. A node
//!         is an OR over its reductions; each reduction is an AND over
//!         its children.
//! Output: a JSON object with the recomputed closure fixpoint and node
//!         states, the frontier-leaf counts by route, the cheapest
//!         closing leaf set of every open node (unit leaf cost; the
//!         AND-OR generalisation of Dijkstra's algorithm, evaluated in
//!         decreasing name-depth order exactly as the Python layer
//!         does), the per-route cheapest root closures, and the R3
//!         shared-obstruction leverage ranking (for every open node,
//!         how many of the 28 R3 frontier leaves have that node on
//!         their dependency chain to R3.H2).
//!
//! Sizing: every set is a heap-allocated bitset whose word count is
//! derived from the number of nodes in the input graph. There is NO
//! fixed node cap (the 442-node Hodge graph is the reference input,
//! and larger graphs work unchanged).
//!
//! Host interface (deliberately minimal, in the pattern of a
//! payload-in / JSON-out WASM worker):
//!   pf_alloc(len)        -> pointer to a writable input buffer
//!   pf_run(ptr, len)     -> 0 on success, negative on error; the
//!                           result JSON is placed in the output buffer
//!   pf_out_ptr()         -> pointer to the output buffer
//!   pf_out_len()         -> length of the output JSON in bytes
//!   pf_free(ptr, len)    -> release an input buffer from pf_alloc

use std::collections::HashMap;
use std::slice;
use std::str;

// ---------------------------------------------------------------------
// Minimal JSON parser (objects, arrays, strings, numbers, bools, null).
// The prooffinder core has no external crates so the WASM build needs
// nothing beyond a Rust toolchain with the wasm32 target.
// ---------------------------------------------------------------------

#[derive(Debug, Clone)]
enum Json {
    Null,
    Bool(bool),
    Num(f64),
    Str(String),
    Arr(Vec<Json>),
    Obj(Vec<(String, Json)>),
}

impl Json {
    fn get(&self, key: &str) -> Option<&Json> {
        match self {
            Json::Obj(pairs) => pairs.iter().rev().find(|(k, _)| k == key).map(|(_, v)| v),
            _ => None,
        }
    }
    fn as_str(&self) -> Option<&str> {
        match self {
            Json::Str(s) => Some(s),
            _ => None,
        }
    }
    fn as_bool(&self) -> Option<bool> {
        match self {
            Json::Bool(b) => Some(*b),
            _ => None,
        }
    }
    fn as_arr(&self) -> Option<&Vec<Json>> {
        match self {
            Json::Arr(a) => Some(a),
            _ => None,
        }
    }
    fn as_obj(&self) -> Option<&Vec<(String, Json)>> {
        match self {
            Json::Obj(o) => Some(o),
            _ => None,
        }
    }
}

struct Parser<'a> {
    bytes: &'a [u8],
    pos: usize,
}

impl<'a> Parser<'a> {
    fn new(s: &'a str) -> Self {
        Parser { bytes: s.as_bytes(), pos: 0 }
    }
    fn ws(&mut self) {
        while self.pos < self.bytes.len() && matches!(self.bytes[self.pos], b' ' | b'\t' | b'\n' | b'\r') {
            self.pos += 1;
        }
    }
    fn peek(&self) -> Option<u8> {
        self.bytes.get(self.pos).copied()
    }
    fn value(&mut self) -> Result<Json, String> {
        self.ws();
        match self.peek() {
            Some(b'{') => self.object(),
            Some(b'[') => self.array(),
            Some(b'"') => Ok(Json::Str(self.string()?)),
            Some(b't') => self.lit("true", Json::Bool(true)),
            Some(b'f') => self.lit("false", Json::Bool(false)),
            Some(b'n') => self.lit("null", Json::Null),
            Some(c) if c == b'-' || c.is_ascii_digit() => self.number(),
            other => Err(format!("unexpected byte {:?} at {}", other, self.pos)),
        }
    }
    fn lit(&mut self, word: &str, val: Json) -> Result<Json, String> {
        if self.bytes[self.pos..].starts_with(word.as_bytes()) {
            self.pos += word.len();
            Ok(val)
        } else {
            Err(format!("bad literal at {}", self.pos))
        }
    }
    fn number(&mut self) -> Result<Json, String> {
        let start = self.pos;
        while self.pos < self.bytes.len()
            && matches!(self.bytes[self.pos], b'-' | b'+' | b'.' | b'e' | b'E' | b'0'..=b'9')
        {
            self.pos += 1;
        }
        let text = str::from_utf8(&self.bytes[start..self.pos]).map_err(|e| e.to_string())?;
        text.parse::<f64>().map(Json::Num).map_err(|e: std::num::ParseFloatError| e.to_string())
    }
    fn string(&mut self) -> Result<String, String> {
        if self.peek() != Some(b'"') {
            return Err(format!("expected string at {}", self.pos));
        }
        self.pos += 1;
        let mut out = String::new();
        loop {
            let c = *self.bytes.get(self.pos).ok_or("unterminated string")?;
            self.pos += 1;
            match c {
                b'"' => return Ok(out),
                b'\\' => {
                    let e = *self.bytes.get(self.pos).ok_or("bad escape")?;
                    self.pos += 1;
                    match e {
                        b'"' => out.push('"'),
                        b'\\' => out.push('\\'),
                        b'/' => out.push('/'),
                        b'b' => out.push('\u{0008}'),
                        b'f' => out.push('\u{000C}'),
                        b'n' => out.push('\n'),
                        b'r' => out.push('\r'),
                        b't' => out.push('\t'),
                        b'u' => {
                            let hex = |p: &mut Parser| -> Result<u32, String> {
                                let s = p.bytes.get(p.pos..p.pos + 4).ok_or("bad \\u escape")?;
                                let t = str::from_utf8(s).map_err(|e| e.to_string())?;
                                p.pos += 4;
                                u32::from_str_radix(t, 16).map_err(|e| e.to_string())
                            };
                            let mut cp = hex(self)?;
                            if (0xD800..0xDC00).contains(&cp) {
                                if self.bytes.get(self.pos) == Some(&b'\\')
                                    && self.bytes.get(self.pos + 1) == Some(&b'u')
                                {
                                    self.pos += 2;
                                    let lo = hex(self)?;
                                    cp = 0x10000 + ((cp - 0xD800) << 10) + (lo - 0xDC00);
                                }
                            }
                            out.push(char::from_u32(cp).unwrap_or('\u{FFFD}'));
                        }
                        _ => return Err("unknown escape".into()),
                    }
                }
                _ => {
                    // Consume one full UTF-8 scalar starting at c.
                    let extra = if c < 0x80 { 0 } else if c >> 5 == 0b110 { 1 } else if c >> 4 == 0b1110 { 2 } else { 3 };
                    let start = self.pos - 1;
                    self.pos += extra;
                    let s = str::from_utf8(&self.bytes[start..self.pos]).map_err(|e| e.to_string())?;
                    out.push_str(s);
                }
            }
        }
    }
    fn array(&mut self) -> Result<Json, String> {
        self.pos += 1; // [
        let mut items = Vec::new();
        self.ws();
        if self.peek() == Some(b']') {
            self.pos += 1;
            return Ok(Json::Arr(items));
        }
        loop {
            items.push(self.value()?);
            self.ws();
            match self.peek() {
                Some(b',') => self.pos += 1,
                Some(b']') => {
                    self.pos += 1;
                    return Ok(Json::Arr(items));
                }
                other => return Err(format!("expected , or ] got {:?} at {}", other, self.pos)),
            }
        }
    }
    fn object(&mut self) -> Result<Json, String> {
        self.pos += 1; // {
        let mut pairs = Vec::new();
        self.ws();
        if self.peek() == Some(b'}') {
            self.pos += 1;
            return Ok(Json::Obj(pairs));
        }
        loop {
            self.ws();
            let key = self.string()?;
            self.ws();
            if self.peek() != Some(b':') {
                return Err(format!("expected : at {}", self.pos));
            }
            self.pos += 1;
            let val = self.value()?;
            pairs.push((key, val));
            self.ws();
            match self.peek() {
                Some(b',') => self.pos += 1,
                Some(b'}') => {
                    self.pos += 1;
                    return Ok(Json::Obj(pairs));
                }
                other => return Err(format!("expected , or }} got {:?} at {}", other, self.pos)),
            }
        }
    }
}

fn json_escape(s: &str) -> String {
    let mut out = String::with_capacity(s.len() + 2);
    for ch in s.chars() {
        match ch {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            c if (c as u32) < 0x20 => out.push_str(&format!("\\u{:04x}", c as u32)),
            c => out.push(c),
        }
    }
    out
}

fn name_list(names: &[String], set: &[u64], words: usize) -> String {
    let mut parts: Vec<&str> = Vec::new();
    for i in 0..names.len() {
        if set[i / 64] >> (i % 64) & 1 == 1 {
            parts.push(names[i].as_str());
        }
        let _ = words;
    }
    parts.sort_unstable();
    let body: Vec<String> = parts.iter().map(|n| format!("\"{}\"", json_escape(n))).collect();
    format!("[{}]", body.join(","))
}

// ---------------------------------------------------------------------
// Core computation.
// ---------------------------------------------------------------------

fn compute(input: &str) -> Result<String, String> {
    let root_json = {
        let mut p = Parser::new(input);
        let v = p.value()?;
        v
    };
    // Accept either the graph object itself or a payload wrapping it
    // under "graph" (the orchestrator payload shape).
    let graph = match root_json.get("nodes") {
        Some(_) => &root_json,
        None => root_json
            .get("graph")
            .ok_or("input has no 'nodes' object and no 'graph' payload")?,
    };
    let nodes_obj = graph
        .get("nodes")
        .and_then(|n| n.as_obj())
        .ok_or("graph.nodes is not an object")?;
    let n = nodes_obj.len();

    let mut names: Vec<String> = Vec::with_capacity(n);
    let mut index: HashMap<String, usize> = HashMap::with_capacity(n);
    let mut has_proof: Vec<bool> = Vec::with_capacity(n);
    let mut route: Vec<String> = Vec::with_capacity(n);
    for (name, data) in nodes_obj {
        index.insert(name.clone(), names.len());
        names.push(name.clone());
        has_proof.push(data.get("has_proof").and_then(|b| b.as_bool()).unwrap_or(false));
        route.push(data.get("route").and_then(|r| r.as_str()).unwrap_or("").to_string());
    }

    // Hyperedges grouped by source node, in input order.
    let mut edges: Vec<Vec<(String, Vec<usize>)>> = vec![Vec::new(); n];
    let mut parent: Vec<Option<usize>> = vec![None; n];
    let mut edge_total = 0usize;
    if let Some(arr) = graph.get("hyperedges").and_then(|h| h.as_arr()) {
        for e in arr {
            let from = e.get("from").and_then(|f| f.as_str()).ok_or("hyperedge without from")?;
            let red = e.get("reduction").and_then(|f| f.as_str()).unwrap_or("").to_string();
            let fi = *index.get(from).ok_or("hyperedge from unknown node")?;
            let mut children = Vec::new();
            if let Some(tos) = e.get("to").and_then(|t| t.as_arr()) {
                for t in tos {
                    let tn = t.as_str().ok_or("hyperedge child not a string")?;
                    let ci = *index.get(tn).ok_or("hyperedge to unknown node")?;
                    children.push(ci);
                    if parent[ci].is_none() {
                        parent[ci] = Some(fi);
                    }
                }
            }
            edges[fi].push((red, children));
            edge_total += 1;
        }
    }

    // Closure fixpoint: proved nodes are closed; a node closes when
    // one of its reductions has every child closed.
    let mut closed: Vec<bool> = has_proof.clone();
    loop {
        let mut changed = false;
        for i in 0..n {
            if closed[i] {
                continue;
            }
            for (_, children) in &edges[i] {
                if children.iter().all(|&c| closed[c]) {
                    closed[i] = true;
                    changed = true;
                    break;
                }
            }
        }
        if !changed {
            break;
        }
    }
    // Recomputed states: proved / closed (by reduction) / leaf (open,
    // no reductions) / open.
    let mut state: Vec<&str> = vec!["open"; n];
    let mut counts = (0usize, 0usize, 0usize, 0usize); // proved, closed, leaf, open
    for i in 0..n {
        state[i] = if has_proof[i] {
            counts.0 += 1;
            "proved"
        } else if closed[i] {
            counts.1 += 1;
            "closed"
        } else if edges[i].is_empty() {
            counts.2 += 1;
            "leaf"
        } else {
            counts.3 += 1;
            "open"
        };
    }
    let closed_total: usize = closed.iter().filter(|&&c| c).count();

    // Frontier leaves by route.
    let mut frontier_by_route: HashMap<String, usize> = HashMap::new();
    let mut frontier_total = 0usize;
    for i in 0..n {
        if state[i] == "leaf" {
            *frontier_by_route.entry(route[i].clone()).or_insert(0) += 1;
            frontier_total += 1;
        }
    }

    // Cheapest closing sets. Bitsets are sized from the graph: one
    // bit per node, words = ceil(n / 64). No fixed cap.
    let words = (n + 63) / 64;
    let mut sets: Vec<Vec<u64>> = vec![vec![0u64; words]; n];
    let mut cost: Vec<usize> = vec![0; n];
    let mut via: Vec<Option<String>> = vec![None; n];
    let mut order: Vec<usize> = (0..n).collect();
    order.sort_by_key(|&i| std::cmp::Reverse(names[i].matches('.').count()));
    for &i in &order {
        match state[i] {
            "proved" => {
                cost[i] = 0;
            }
            "leaf" => {
                sets[i][i / 64] |= 1u64 << (i % 64);
                cost[i] = 1;
            }
            _ => {
                // closed or open internal node: OR over reductions,
                // AND (set union) within each; first minimum wins,
                // matching the Python layer's strict-improvement scan.
                let mut best: Option<(Vec<u64>, usize, String)> = None;
                for (red, children) in &edges[i] {
                    let mut s = vec![0u64; words];
                    for &c in children {
                        for w in 0..words {
                            s[w] |= sets[c][w];
                        }
                    }
                    let cnt: usize = s.iter().map(|w| w.count_ones() as usize).sum();
                    let better = match &best {
                        None => true,
                        Some((_, bc, _)) => cnt < *bc,
                    };
                    if better {
                        best = Some((s, cnt, red.clone()));
                    }
                }
                if let Some((s, cnt, red)) = best {
                    sets[i] = s;
                    cost[i] = if state[i] == "closed" { 0 } else { cnt };
                    via[i] = Some(red);
                }
            }
        }
    }

    // Root and per-route closures.
    let root_name = graph
        .get("root")
        .and_then(|r| r.get("node"))
        .and_then(|v| v.as_str())
        .unwrap_or("wp-hodge-conjecture");
    let root_idx = *index.get(root_name).ok_or("root node not in graph")?;
    let mut routes_out: Vec<(String, usize, String, usize)> = Vec::new(); // label, cost, leaves json, frontier count
    for (red, children) in &edges[root_idx] {
        let mut s = vec![0u64; words];
        for &c in children {
            for w in 0..words {
                s[w] |= sets[c][w];
            }
        }
        let cnt: usize = s.iter().map(|w| w.count_ones() as usize).sum();
        let fr = frontier_by_route.get(red).copied().unwrap_or(0);
        routes_out.push((red.clone(), cnt, name_list(&names, &s, words), fr));
    }

    // R3 leverage: for each R3 frontier leaf, the dependency set is
    // the set of not-yet-closed nodes on its unique parent chain up
    // to and including R3.H2. A node's leverage is the number of R3
    // leaves whose dependency set contains it.
    let target_name = format!("{}.R3.H2", root_name);
    let mut leverage: Vec<usize> = vec![0; n];
    let mut r3_leaf_total = 0usize;
    if let Some(&target) = index.get(&target_name) {
        for i in 0..n {
            if state[i] != "leaf" || route[i] != "R3" {
                continue;
            }
            r3_leaf_total += 1;
            let mut cur = i;
            let mut seen: Vec<bool> = vec![false; n];
            loop {
                if (state[cur] == "leaf" || state[cur] == "open") && !seen[cur] {
                    leverage[cur] += 1;
                    seen[cur] = true;
                }
                if cur == target {
                    break;
                }
                match parent[cur] {
                    Some(p) => cur = p,
                    None => break,
                }
            }
        }
    }
    let mut ranking: Vec<usize> = (0..n).filter(|&i| leverage[i] > 0).collect();
    ranking.sort_by(|&a, &b| leverage[b].cmp(&leverage[a]).then(names[a].cmp(&names[b])));
    // Emit JSON.
    let mut out = String::new();
    out.push_str("{\n");
    out.push_str(&format!("\"problem\": \"{}\",\n", json_escape(graph.get("problem").and_then(|p| p.as_str()).unwrap_or(""))));
    out.push_str(&format!("\"nodes\": {},\n", n));
    out.push_str(&format!("\"hyperedges\": {},\n", edge_total));
    out.push_str(&format!("\"closed\": {},\n", closed_total));
    out.push_str(&format!("\"open\": {},\n", n - closed_total));
    out.push_str(&format!(
        "\"states_recomputed\": {{\"proved\": {}, \"closed\": {}, \"leaf\": {}, \"open\": {}}},\n",
        counts.0, counts.1, counts.2, counts.3
    ));
    out.push_str(&format!("\"frontier_leaves\": {},\n", frontier_total));
    {
        let mut keys: Vec<&String> = frontier_by_route.keys().collect();
        keys.sort();
        let parts: Vec<String> = keys
            .iter()
            .map(|k| format!("\"{}\": {}", json_escape(k), frontier_by_route[*k]))
            .collect();
        out.push_str(&format!("\"frontier_by_route\": {{{}}},\n", parts.join(",")));
    }
    out.push_str(&format!(
        "\"root\": {{\"node\": \"{}\", \"state\": \"{}\", \"cost\": {}, \"cheapest_leaves\": {}, \"cheapest_via\": {}}},\n",
        json_escape(root_name),
        state[root_idx],
        cost[root_idx],
        name_list(&names, &sets[root_idx], words),
        via[root_idx].as_ref().map(|v| format!("\"{}\"", json_escape(v))).unwrap_or_else(|| "null".into())
    ));
    {
        let parts: Vec<String> = routes_out
            .iter()
            .map(|(red, cnt, leaves, fr)| {
                format!(
                    "\"{}\": {{\"cost\": {}, \"leaves\": {}, \"frontier_leaves_in_route\": {}}}",
                    json_escape(red),
                    cnt,
                    leaves,
                    fr
                )
            })
            .collect();
        out.push_str(&format!("\"routes\": {{{}}},\n", parts.join(",")));
    }
    {
        let parts: Vec<String> = ranking
            .iter()
            .map(|&i| format!("{{\"node\": \"{}\", \"chains\": {}}}", json_escape(&names[i]), leverage[i]))
            .collect();
        out.push_str(&format!("\"leverage_ranking_r3\": [{}],\n", parts.join(",")));
        out.push_str(&format!("\"r3_leaves_total\": {},\n", r3_leaf_total));
    }
    {
        // Cheapest closing set of every open or leaf node (the same
        // population the Python layer exports as open_nodes_cheapest).
        let mut parts: Vec<String> = Vec::new();
        for i in 0..n {
            if state[i] == "proved" || state[i] == "closed" {
                continue;
            }
            parts.push(format!(
                "\"{}\": {{\"cost\": {}, \"leaves\": {}, \"via\": {}}}",
                json_escape(&names[i]),
                cost[i],
                name_list(&names, &sets[i], words),
                via[i].as_ref().map(|v| format!("\"{}\"", json_escape(v))).unwrap_or_else(|| "null".into())
            ));
        }
        parts.sort();
        out.push_str(&format!("\"cheapest\": {{{}}}\n", parts.join(",")));
    }
    out.push_str("}\n");
    Ok(out)
}

// ---------------------------------------------------------------------
// Host interface.
// ---------------------------------------------------------------------

static mut OUTPUT: Vec<u8> = Vec::new();

#[no_mangle]
pub extern "C" fn pf_alloc(len: usize) -> *mut u8 {
    let mut buf = Vec::<u8>::with_capacity(len);
    let ptr = buf.as_mut_ptr();
    std::mem::forget(buf);
    ptr
}

#[no_mangle]
pub extern "C" fn pf_free(ptr: *mut u8, len: usize) {
    if !ptr.is_null() {
        unsafe {
            let _ = Vec::from_raw_parts(ptr, 0, len);
        }
    }
}

#[no_mangle]
pub extern "C" fn pf_run(ptr: *const u8, len: usize) -> i32 {
    let input = unsafe {
        let bytes = slice::from_raw_parts(ptr, len);
        match str::from_utf8(bytes) {
            Ok(s) => s.to_string(),
            Err(e) => {
                set_output(&format!("{{\"error\": \"input is not valid UTF-8: {}\"}}", e));
                return -1;
            }
        }
    };
    match compute(&input) {
        Ok(text) => {
            set_output(&text);
            0
        }
        Err(msg) => {
            set_output(&format!("{{\"error\": \"{}\"}}", json_escape(&msg)));
            -2
        }
    }
}

fn set_output(text: &str) {
    unsafe {
        OUTPUT.clear();
        OUTPUT.extend_from_slice(text.as_bytes());
    }
}

#[no_mangle]
pub extern "C" fn pf_out_ptr() -> *const u8 {
    unsafe { OUTPUT.as_ptr() }
}

#[no_mangle]
pub extern "C" fn pf_out_len() -> usize {
    unsafe { OUTPUT.len() }
}
