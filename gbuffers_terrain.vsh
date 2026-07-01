#version 460 compatibility

#include "/lib/vertex_transform.glsl"

layout(location = 0) out vec2 texcoord;
layout(location = 1) out vec2 lmcoord;
layout(location = 2) out vec4 glcolor;
layout(location = 3) out vec3 normal;

void main() {
    gl_Position = transformVertex();
    texcoord = getTexCoord();
    lmcoord = getLightmapCoord();
    glcolor = getVertexColor();
    normal = getViewSpaceNormal();
}
