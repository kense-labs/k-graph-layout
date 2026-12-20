import std;
import graph_layout from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for box_s in 0..3 {
        let bx = box_s * 4;
        for linked in 0..2 {
            for x0 in 0..3 {
                var adj: bool[16] = [false; 16];
                if linked == 1 { adj[0 * 4 + 1] = true; }
                var xs: i64[2] = [x0 * 2, bx];
                let exp = bx > 0;
                let r = graph_layout::place_nodes(adj[..], 2, xs[..], bx);
                let in_box = xs[0] >= 0 && xs[0] <= bx && xs[1] >= 0 && xs[1] <= bx;
                let post = if exp { r.rc == 0 && r.placed == 2 && in_box && r.max_coord <= bx } else { r.rc > 0 && r.placed == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
