import std;
import scene_lighting from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ds:   i64[3] = [0, 10, 20];
    let rads: i64[2] = [0, 10];
    let buds: i64[3] = [0, 1, 4];
    for ri in 0..2 {
        for bi in 0..3 {
            let rad = rads[ri];
            let bud = buds[bi];
            let res = scene_lighting::collect_lights(ds[..], rad, bud);
            let exp = (rad > 0) && (bud > 0);
            let exp_a = if bud == 1 { 1 } else { 2 };
            let post = if exp {
                res.rc == 0 && res.active_lights == exp_a
            } else {
                res.rc > 0 && res.active_lights == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
