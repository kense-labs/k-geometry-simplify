import std;
import geometry_simplify from "..";

fn main() {
    var m = geometry_simplify::SimpleMesh { vert_count: 5, face_count: 3, .. };
    m.f0[0] = 0; m.f1[0] = 1; m.f2[0] = 2;
    m.f0[1] = 1; m.f1[1] = 2; m.f2[1] = 3;
    m.f0[2] = 2; m.f1[2] = 3; m.f2[2] = 4;
    let r = geometry_simplify::collapse_edge(m, 1, 2);
    assert(r.ok && r.removed_faces == 2 && r.remaining_faces == 1);

    let bad = geometry_simplify::collapse_edge(m, 1, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_simplify::simplify_diagnostic(bad.rc) == "invalid_collapse_edge_vertices");

    var empty_m = geometry_simplify::SimpleMesh { vert_count: 5, face_count: 0, .. };
    let b2 = geometry_simplify::collapse_edge(empty_m, 0, 1);
    assert(!b2.ok && b2.rc == 2);
    assert(geometry_simplify::simplify_diagnostic(0) == "ok");
    assert(geometry_simplify::simplify_diagnostic(2) == "empty_mesh");
    print("E2E OK");
}
