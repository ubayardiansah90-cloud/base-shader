#version 460 compatibility

// Final fragment shader: tone mapping + gamma correction.
// Input: colortex0 (hasil komposit HDR/linear dari pass sebelumnya).

uniform sampler2D colortex0;

// Tuning uniforms
uniform float exposure = 1.0; // tingkat eksposur HDR sebelum tone-mapping
uniform float gamma = 2.2;    // nilai gamma untuk koreksi akhir

layout(location = 0) in vec2 texcoord;
layout(location = 0) out vec4 color;

void main() {
    vec4 src = texture(colortex0, texcoord); // linear/HDR color

    // Reinhard tone-mapping (simple and stable)
    vec3 hdr = src.rgb * exposure;
    vec3 mapped = hdr / (hdr + vec3(1.0));

    // Gamma correction -> output sRGB-like
    mapped = pow(mapped, vec3(1.0 / gamma));

    color = vec4(mapped, src.a);
}
