namespace geometry_simplify;

import std;
import .internal.geometry_simplify_core;

struct SimpleMesh {
    vert_count: i64     = 0,
    face_count: i64     = 0,
    f0:         i64[16] = [0; 16],
    f1:         i64[16] = [0; 16],
    f2:         i64[16] = [0; 16],
}

struct CollapseResult {
    ok:              bool = false,
    rc:              i64  = 0,
    remaining_faces: i64  = 0,
    removed_faces:   i64  = 0,
}

fn simplify_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_collapse_edge_vertices"; }
    return "empty_mesh";
}

fn collapse_edge(m: SimpleMesh&, v0: i64, v1: i64) -> CollapseResult {
    let vert_count = m.vert_count;
    if m.face_count <= 0 || m.face_count > 16 || vert_count < 3 {
        return CollapseResult { ok: false, rc: 2, .. };
    }
    if v0 == v1 || v0 < 0 || v1 < 0 || v0 >= vert_count || v1 >= vert_count {
        return CollapseResult { ok: false, rc: 1, .. };
    }
    var kept:    i64 = 0;
    var removed: i64 = 0;
    for i in 0..m.face_count {
        let a = geometry_simplify_core::remap_v(m.f0[i], v1, v0);
        let b = geometry_simplify_core::remap_v(m.f1[i], v1, v0);
        let c = geometry_simplify_core::remap_v(m.f2[i], v1, v0);
        if a == b || b == c || a == c {
            removed += 1;
        } else {
            m.f0[kept] = a; m.f1[kept] = b; m.f2[kept] = c;
            kept += 1;
        }
    }
    m.face_count = kept;
    return CollapseResult { ok: true, rc: 0, remaining_faces: kept, removed_faces: removed };
}
