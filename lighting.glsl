#ifndef LIGHTING_GLSL
#define LIGHTING_GLSL

// Shared forward-lighting function used by every gbuffers program that
// needs directional light (terrain, water, entities, block, hand,
// hand_water, textured_lit). Kept in one place so the model only has to
// be tuned once instead of 7 times.
//
// No shadow map yet, so shadowFactor is always passed in as 1.0 for now:
// surfaces facing the sun/moon light up evenly with no self-shadowing.
// That's expected until the shadow pass exists.
//
// colortex0 is still 8-bit (not upgraded to RGBA16F), so these constants
// are kept close to 1.0 on purpose to avoid hard clipping in bright spots.
// Revisit once a shadow map + a real tonemap in final.fsh exist.

const vec3 SUN_COLOR_DAY     = vec3(1.00, 0.98, 0.92);
const vec3 SUN_COLOR_DUSK    = vec3(1.05, 0.55, 0.25);
const vec3 MOON_COLOR        = vec3(0.20, 0.28, 0.45);
const vec3 AMBIENT_SKY_DAY   = vec3(0.40, 0.46, 0.55);
const vec3 AMBIENT_SKY_NIGHT = vec3(0.05, 0.06, 0.09);
const vec3 BLOCKLIGHT_COLOR  = vec3(1.00, 0.60, 0.28);

const float HORIZON_FADE = 0.12; // width of the smooth day/night crossfade band

// 0 = below horizon, 1 = fully risen, smoothly interpolated in between.
float horizonFactor(vec3 lightDir, vec3 upDir) {
    return smoothstep(-HORIZON_FADE, HORIZON_FADE, dot(lightDir, upDir));
}

// normal        : view-space fragment normal (see getViewSpaceNormal())
// lightmapCoord : raw lightmap texcoord, x = blocklight, y = skylight exposure
// sunDir/moonDir/upDir : normalized sunPosition/moonPosition/upPosition
// shadowFactor  : 1.0 until the shadow map pass exists (no occlusion yet)
vec3 calculateLighting(vec3 normal, vec2 lightmapCoord, vec3 sunDir, vec3 moonDir, vec3 upDir, float shadowFactor) {
    float sunHeight  = horizonFactor(sunDir, upDir);
    float moonHeight = horizonFactor(moonDir, upDir);

    // Crossfade sunlight colour smoothly from dusk-orange to daylight
    // instead of snapping the instant it clears the horizon.
    vec3 sunColor = mix(SUN_COLOR_DUSK, SUN_COLOR_DAY, smoothstep(0.0, 0.5, sunHeight));

    float NdotSun  = max(dot(normal, sunDir), 0.0)  * sunHeight;
    float NdotMoon = max(dot(normal, moonDir), 0.0) * moonHeight * 0.35; // moon is dimmer

    vec3 direct = (sunColor * NdotSun + MOON_COLOR * NdotMoon) * shadowFactor;

    vec3 ambientColor = mix(AMBIENT_SKY_NIGHT, AMBIENT_SKY_DAY, sunHeight);
    vec3 ambient = ambientColor * lightmapCoord.y;

    // Quadratic falloff so torches are punchy up close and fade out further away.
    vec3 blocklight = BLOCKLIGHT_COLOR * (lightmapCoord.x * lightmapCoord.x);

    return direct + ambient + blocklight;
}

#endif
