#ifndef FOG_GLSL
#define FOG_GLSL

float fogify(float x, float weight) {
    return weight / (x * x + weight);
}

vec3 calculateSkyColor(vec3 position, vec3 skyColor, vec3 fogColor, mat4 modelView) {
    float upDot = dot(position, modelView[1].xyz);
    return mix(skyColor, fogColor, fogify(max(upDot, 0.0), FOG_BLEND_FACTOR));
}

vec3 screenToView(vec3 screenPos, mat4 projectionInverse) {
    vec4 ndcPos = vec4(screenPos, 1.0) * 2.0 - 1.0;
    vec4 tmp = projectionInverse * ndcPos;
    return tmp.xyz / tmp.w;
}

#endif
