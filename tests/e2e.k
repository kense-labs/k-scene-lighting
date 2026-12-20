import std;
import scene_lighting from "..";

fn main() {
    let ds: i64[3] = [0, 5, 10];
    let r = scene_lighting::collect_lights(ds[..], 10, 4);
    assert(r.ok && r.active_lights == 3 && r.total_energy == 1500);

    let e = scene_lighting::collect_lights(ds[..], 0, 4);
    assert(!e.ok && e.rc == 1);
    assert(scene_lighting::lighting_diagnostic(e.rc) == "invalid_light_radius_or_budget");
    assert(scene_lighting::lighting_diagnostic(0) == "ok");
    assert(scene_lighting::lighting_diagnostic(1) == "invalid_light_radius_or_budget");
    assert(scene_lighting::lighting_diagnostic(2) == "negative_light_distance");
    assert(scene_lighting::lighting_diagnostic(99) == "unknown_error");
    let cov_neg: i64[2] = [5, -1];
    let cov_e2 = scene_lighting::collect_lights(cov_neg[..], 10, 4);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
