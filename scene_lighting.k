namespace scene_lighting;

import std;
import .internal.scene_lighting_core;

struct LightCluster {
    ok:            bool = false,
    rc:            i64  = 0,
    active_lights: i64  = 0,
    total_energy:  i64  = 0,
}

inline fn lighting_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_light_radius_or_budget"; }
    if rc == 2 { return "negative_light_distance"; }
    return "unknown_error";
}

inline fn collect_lights(dists: const i64[:], radius: i64, max_lights: i64) -> LightCluster {
    if radius <= 0 || max_lights <= 0 || max_lights > 16 {
        return LightCluster { ok: false, rc: 1, .. };
    }
    var active: i64 = 0;
    var energy: i64 = 0;
    for i in 0..dists.len {
        if dists[i] < 0 {
            return LightCluster { ok: false, rc: 2, .. };
        }
        if dists[i] <= radius && active < max_lights {
            active += 1;
            energy += scene_lighting_core::atten_milli(dists[i], radius);
        }
    }
    return LightCluster { ok: true, rc: 0, active_lights: active, total_energy: energy };
}
