namespace geometry_simplify_core;

import std;

inline fn remap_v(v: i64, from_v: i64, to_v: i64) -> i64 {
    return if v == from_v { to_v } else { v };
}
