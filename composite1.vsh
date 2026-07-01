#version 460 compatibility

#include "/lib/vertex_transform.glsl"

layout(location = 0) out vec2 texcoord;

void main() {
    gl_Position = transformVertex();
    texcoord = getTexCoord();
}
