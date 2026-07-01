#version 460 compatibility

#include "/lib/common.glsl"
#include "/lib/lighting.glsl"

uniform sampler2D gtexture;
uniform vec4 entityColor;
uniform vec3 sunPosition;
uniform vec3 moonPosition;
uniform vec3 upPosition;

layout(location = 0) in vec2 texcoord;
layout(location = 1) in vec2 lmcoord;
layout(location = 2) in vec4 glcolor;
layout(location = 3) in vec3 normal;

layout(location = 0) out vec4 color;

void main() {
    vec4 diffuse = texture(gtexture, texcoord) * glcolor;
    if (diffuse.a < ALPHA_TEST_REF) discard;

    diffuse.rgb = mix(diffuse.rgb, entityColor.rgb, entityColor.a);

    vec3 sunDir  = normalize(sunPosition);
    vec3 moonDir = normalize(moonPosition);
    vec3 upDir   = normalize(upPosition);

    vec3 lighting = calculateLighting(normalize(normal), lmcoord, sunDir, moonDir, upDir, 1.0);
    color = vec4(diffuse.rgb * lighting, diffuse.a);
}
