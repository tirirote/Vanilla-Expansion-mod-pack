#version 330

#moj_import <minecraft:fog.glsl>
#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:globals.glsl>
#moj_import <minecraft:projection.glsl>
#moj_import <minecraft:sample_lightmap.glsl>

const float VEXP_PARTICLE_WAVE_SPEED = 0.2; // Sway cycles per normalized world-time unit.
const float VEXP_PARTICLE_WAVE_AMP_X = 0.06; // Maximum horizontal sway on X, in blocks.
const float VEXP_PARTICLE_WAVE_AMP_Z = 0.06; // Maximum horizontal sway on Z, in blocks.

const vec3 VEXP_PARTICLE_WAVE_MARKER_COLOR = vec3(1.0, 0.0, 1.0); // Transparent sprite-corner marker RGB.
const float VEXP_PARTICLE_WAVE_MARKER_TOLERANCE = 0.08; // RGB distance allowed when matching the marker.

const vec3 VEXP_PARTICLE_EMISSIVE_MARKER_COLOR = vec3(0.0, 1.0, 1.0); // Transparent sprite-corner marker RGB that makes a particle emissive.
const float VEXP_PARTICLE_EMISSIVE_MARKER_TOLERANCE = 0.08; // RGB distance allowed when matching the emissive marker.
const float VEXP_PARTICLE_EMISSIVE_LIGHT = 0.15; // 0..1 how much of the lightmap emissive particles ignore.

in vec3 Position;
in vec2 UV0;
in vec4 Color;
in ivec2 UV2;

uniform sampler2D Sampler2;
uniform sampler2D Sampler0;

out float sphericalVertexDistance;
out float cylindricalVertexDistance;
out vec2 texCoord0;
out vec4 vertexColor;
out float particleEmissive;

float vexp_particle_marker(vec2 uv, vec3 markerColor, float tolerance) {
    ivec2 atlasSize = textureSize(Sampler0, 0);
    ivec2 atlasPixel = clamp(ivec2(floor(uv * vec2(atlasSize))), ivec2(0), atlasSize - ivec2(1));
    vec4 markerPixel = texelFetch(Sampler0, atlasPixel, 0);
    float transparentPixel = 1.0 - step(0.05, markerPixel.a);
    float markerColorMatch = step(distance(markerPixel.rgb, markerColor), tolerance);
    return transparentPixel * markerColorMatch;
}

void main() {
    float swayMask = vexp_particle_marker(UV0, VEXP_PARTICLE_WAVE_MARKER_COLOR, VEXP_PARTICLE_WAVE_MARKER_TOLERANCE);
    float emissiveMask = vexp_particle_marker(UV0, VEXP_PARTICLE_EMISSIVE_MARKER_COLOR, VEXP_PARTICLE_EMISSIVE_MARKER_TOLERANCE);
    float swayPhase = GameTime * 24000.0 * VEXP_PARTICLE_WAVE_SPEED + dot(Position.xz, vec2(0.6, 0.8));
    vec3 swayedPosition = Position;
    swayedPosition.x += sin(swayPhase) * VEXP_PARTICLE_WAVE_AMP_X * swayMask;
    swayedPosition.z += cos(swayPhase * 0.6) * VEXP_PARTICLE_WAVE_AMP_Z * swayMask;

    gl_Position = ProjMat * ModelViewMat * vec4(swayedPosition, 1.0);

    sphericalVertexDistance = fog_spherical_distance(swayedPosition);
    cylindricalVertexDistance = fog_cylindrical_distance(swayedPosition);
    texCoord0 = UV0;
    particleEmissive = emissiveMask;
    vertexColor = Color * mix(sample_lightmap(Sampler2, UV2), vec4(1.0), emissiveMask * VEXP_PARTICLE_EMISSIVE_LIGHT);
}
