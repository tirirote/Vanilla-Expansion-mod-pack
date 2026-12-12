#version 330

const bool VEXP_POSTERIZE_ENABLED = true; // Master switch for texel-level color posterization.
const int VEXP_POSTERIZE_LEVELS = 24; // Shades per channel after quantizing; 2 is harshest, 256 is neutral.
const float VEXP_POSTERIZE_MIX = 1.0; // Blend with the unquantized color; 0 is off, 1 is full posterization.

vec3 vexp_posterize_color(vec3 color) {
    if (!VEXP_POSTERIZE_ENABLED) {
        return color;
    }
    float steps = float(max(VEXP_POSTERIZE_LEVELS, 2)) - 1.0;
    vec3 posterized = floor(color * steps + 0.5) / steps;
    return mix(color, posterized, clamp(VEXP_POSTERIZE_MIX, 0.0, 1.0));
}
