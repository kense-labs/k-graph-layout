namespace graph_layout;

import std;
import .internal.graph_layout_core;

struct LayoutReport {
    ok:        bool = false,
    rc:        i64  = 0,
    placed:    i64  = 0,
    max_coord: i64  = 0,
}

inline fn layout_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid node count or non-positive layout box";
}

inline fn place_nodes(adj: const bool[:], n: i64, x: i64[:], box_size: i64) -> LayoutReport {
    if n <= 0 || n > 4 || box_size <= 0 || adj.len < 16 || x.len < n {
        return LayoutReport { ok: false, rc: 1, placed: 0, max_coord: 0 };
    }
    var next_x: i64[4] = [0; 4];
    for u in 0..n {
        var fx: i64 = 0;
        for v in 0..n {
            if u == v { continue; }
            let dx = x[v] - x[u];
            if adj[u * 4 + v] || adj[v * 4 + u] {
                fx += graph_layout_core::sign_i64(dx);
            } else {
                fx -= graph_layout_core::sign_i64(dx);
            }
        }
        let nx = graph_layout_core::clamp(x[u] + fx, 0, box_size);
        next_x[u] = nx;
    }
    var mx: i64 = 0;
    for u in 0..n {
        x[u] = next_x[u];
        if x[u] > mx { mx = x[u]; }
    }
    return LayoutReport { ok: true, rc: 0, placed: n, max_coord: mx };
}
