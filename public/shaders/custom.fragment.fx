#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec4 color = texture(image, model_uv);
    float L = 0.299 * color.r + 0.587 * color.g + 0.114 * color.b;
    vec3 purple = vec3(0.3, 0.0, 0.5);
    vec3 orange = vec3(1.0, 0.5, 0.0);
    vec3 yellow = vec3(1.0, 1.0, 0.0);
    vec3 thermal;
    if (L < 0.5) {
        thermal = mix(purple, orange, L * 2.0);
    } else {
        thermal = mix(orange, yellow, (L - 0.5) * 2.0);
    }
    FragColor = vec4(thermal, color.a);
}
