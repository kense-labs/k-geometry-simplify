import std;
import geometry_simplify from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for v0 in 0..4 {
        for v1 in 0..4 {
            var m = geometry_simplify::SimpleMesh { vert_count: 4, face_count: 2, .. };
            m.f0[0] = 0; m.f1[0] = 1; m.f2[0] = 2;
            m.f0[1] = 1; m.f1[1] = 2; m.f2[1] = 3;
            let exp = v0 != v1;
            let r = geometry_simplify::collapse_edge(m, v0, v1);
            let post = if exp {
                r.rc == 0 && (r.remaining_faces + r.removed_faces == 2)
            } else {
                r.rc == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
