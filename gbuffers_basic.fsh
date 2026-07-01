#version 460 compatibility

#include "/lib/common.glsl"

uniform sampler2D lightmap;

layout(location = 0) in vec2 lmcoord;
layout(location = 1) in vec4 glcolor;

layout(location = 0) out vec4 color;

void main() {
    vec4 lighting = texture(lightmap, lmcoord);
    color = glcolor * lighting;
    
    if (color.a < ALPHA_TEST_REF) discard;
}