// The resolve of Dots.qml, on the graphics card: a field of dots, each brightest in its middle,
// grows from `origin` until the dots close into the thing itself. A pixel shows once its value
// (how near it lies to the middle of its dot, weighted by the distance of that dot to the origin)
// reaches the threshold 1 - progress.
// Compiled with: qsb --qt6 -o dots.frag.qsb dots.frag
#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float progress;
    float pitch;
    float glow;
    vec2 origin;
    vec2 size;
};
layout(binding = 1) uniform sampler2D source;

void main() {
    vec4 colour = texture(source, qt_TexCoord0);
    vec2 p = qt_TexCoord0 * size;
    float far = max(1.0, length(max(origin, size - origin)));
    // The middle of the dot this pixel belongs to
    vec2 centre = (floor(p / pitch) + 0.5) * pitch;
    // Nearer dots are brighter, so they cross the threshold first
    float near = 1.0 - 0.7 * length(centre - origin) / far;
    float spot = max(0.0, 1.0 - length(p - centre) / (pitch * 0.72));
    // A faint ground, so the last gaps close before the resolve is over
    float ground = 0.25 * (1.0 - length(p - origin) / far) + 0.02;
    float value = max(ground, spot * near);
    float threshold = 1.0 - progress;
    float shown = smoothstep(threshold - 0.12, threshold, value);
    fragColor = vec4(colour.rgb + glow * colour.a, colour.a) * shown * qt_Opacity;
}
