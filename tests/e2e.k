import std;
import scene_lighting from "..";

fn main() {
    let ds: i64[3] = [0, 5, 10];
    let r = scene_lighting::collect_lights(ds[..], 10, 4);
    assert(r.ok && r.active_lights == 3 && r.total_energy == 1500);

    let e = scene_lighting::collect_lights(ds[..], 0, 4);
    assert(!e.ok && e.rc == 1);
    assert(scene_lighting::lighting_diagnostic(e.rc) == "invalid_light_radius_or_budget");
    print("E2E OK");
}
