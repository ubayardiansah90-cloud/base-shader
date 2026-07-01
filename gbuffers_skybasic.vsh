#version 460 compatibility

#include "/lib/vertex_transform.glsl"

layout(location = 0) out vec4 glcolor;

void main() {
    gl_Position = transformVertex();
    glcolor = getVertexColor();
}
