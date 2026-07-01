#version 460 compatibility

#include "/lib/common.glsl"

uniform sampler2D gtexture;

layout(location = 0) in vec2 texcoord;
layout(location = 1) in vec4 glcolor;

layout(location = 0) out vec4 color;

void main() {
    color = texture(gtexture, texcoord) * glcolor;
    if (color.a < ALPHA_TEST_REF) discard;
}