import std;
import graph_layout from "..";

fn main() {
    var adj: bool[16] = [false; 16];
    adj[0 * 4 + 1] = true;
    var xs: i64[2] = [0, 10];
    let r = graph_layout::place_nodes(adj[..], 2, xs[..], 10);
    assert(r.ok && r.placed == 2 && xs[0] == 1 && xs[1] == 9);

    let bad = graph_layout::place_nodes(adj[..], 2, xs[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_layout::layout_diagnostic(bad.rc) == "invalid node count or non-positive layout box");
    // edge coverage
    var xs_eq: i64[2] = [5, 5];
    let r_eq = graph_layout::place_nodes(adj[..], 2, xs_eq[..], 10);
    assert(r_eq.ok && xs_eq[0] == 5 && xs_eq[1] == 5);
    print("E2E OK");
}
