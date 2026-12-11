#version 330

#moj_import <minecraft:vexp_bloom.glsl>
#moj_import <minecraft:vexp_screen_space.glsl>

uniform sampler2D SceneSampler;
uniform sampler2D MainDepthSampler;

layout(std140) uniform SamplerInfo {
    vec2 OutSize;
    vec2 SceneSize;
    vec2 MainDepthSize;
};

in vec2 texCoord;

out vec4 fragColor;

void main() {
    vec3 bloom = vexp_bloom_extract(texture(SceneSampler, texCoord).rgb);
    float fogWeight = vexp_bloom_distance_weight(vexp_ss_linear_depth(texture(MainDepthSampler, texCoord).r));
    fragColor = vec4(bloom * fogWeight, 1.0);
}
