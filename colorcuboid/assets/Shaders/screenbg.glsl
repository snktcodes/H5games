precision mediump float;

uniform sampler2D uTexture;

varying vec4 vClipPos;

vec3 gradientStop(float t) {
    vec3 c0 = vec3(189.0, 214.0, 255.0) / 255.0;
    vec3 c1 = vec3(228.0, 234.0, 255.0) / 255.0;
    vec3 c2 = vec3(229.0, 228.0, 255.0) / 255.0;
    vec3 c3 = c0;

    if (t < 0.3) return mix(c0, c1, t / 0.3);
    if (t < 0.7) return mix(c1, c2, (t - 0.3) / 0.4);
    return mix(c2, c3, (t - 0.7) / 0.3);
}

void main(void) {
    vec2 ndc = vClipPos.xy / vClipPos.w;
    vec2 screenUv = ndc * 0.5 + 0.5;
    screenUv = clamp(screenUv, 0.0, 1.0);

    vec3 gradient = gradientStop(screenUv.x);
    gl_FragColor = vec4(gradient, 1.0);
}
