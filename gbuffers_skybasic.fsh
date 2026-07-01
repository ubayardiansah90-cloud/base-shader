#version 460 compatibility

#include "/lib/common.glsl"
#include "/lib/fog.glsl"

uniform int renderStage;
uniform float viewWidth;
uniform float viewHeight;
uniform mat4 gbufferModelView;
uniform mat4 gbufferProjectionInverse;
uniform vec3 skyColor;
uniform vec3 fogColor;

layout(location = 0) in vec4 glcolor;

layout(location = 0) out vec4 color;

void main() {
    if (renderStage == 0) {
        color = glcolor;
    } else {
        vec2 screenCoord = gl_FragCoord.xy / vec2(viewWidth, viewHeight);
        vec3 viewPos = screenToView(vec3(screenCoord, 1.0), gbufferProjectionInverse);
        vec3 skyCol = calculateSkyColor(normalize(viewPos), skyColor, fogColor, gbufferModelView);
        color = vec4(skyCol, 1.0);
    }
}
