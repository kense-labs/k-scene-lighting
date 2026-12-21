namespace scene_lighting_core;

import std;

inline fn atten_milli(dist: i64, radius: i64) -> i64 {
    let rem = radius - dist;
    return (rem * 1000) / radius;
}
