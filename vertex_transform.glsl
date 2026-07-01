#ifndef VERTEX_TRANSFORM_GLSL
#define VERTEX_TRANSFORM_GLSL

vec4 transformVertex() {
    return gl_ModelViewProjectionMatrix * gl_Vertex;
}

vec2 getTexCoord() {
    return (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
}

vec2 getLightmapCoord() {
    return (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
}

vec4 getVertexColor() {
    return gl_Color;
}

vec3 getViewSpaceNormal() {
    return normalize(gl_NormalMatrix * gl_Normal);
}

#endif
