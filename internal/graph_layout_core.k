namespace graph_layout_core;

import std;

inline fn clamp(v: i64, lo: i64, hi: i64) -> i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}

inline fn sign_i64(d: i64) -> i64 {
    if d > 0 { return 1; }
    if d < 0 { return -1; }
    return 0;
}
