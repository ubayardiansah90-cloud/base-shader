#version 460 compatibility

// Simple final vertex shader: pasang texcoord ke fragment shader.
// Menggunakan helper transform jika tersedia (transformVertex/getTexCoord).
// Jika repo Anda sudah punya /lib/vertex_transform.glsl, ini akan memanggilnya.

#include "/lib/vertex_transform.glsl"

layout(location = 0) out vec2 texcoord;

void main() {
    gl_Position = transformVertex();
    texcoord = getTexCoord();
}
