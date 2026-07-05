shader_type canvas_item;

// Grabs the rendered game screen behind this ColorRect
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

uniform float grain_amount : hint_range(0.0, 0.2) = 0.07;
uniform float aberration_amount : hint_range(0.0, 0.05) = 0.004;
uniform float scanline_intensity : hint_range(0.0, 0.2) = 0.06;

// Pseudo-random number generator for the analog static noise
float noise(vec2 uv) {
    return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
    vec2 uv = SCREEN_UV;
    
    // 1. Chromatic Aberration (Color bleeding on the edges)
    float r = texture(screen_texture, uv + vec2(aberration_amount, 0.0)).r;
    float g = texture(screen_texture, uv).g;
    float b = texture(screen_texture, uv - vec2(aberration_amount, 0.0)).b;
    vec3 color = vec3(r, g, b);
    
    // 2. Moving Film Grain / Зернистость
    float n = (noise(uv + TIME) - 0.5) * grain_amount;
    color += vec3(n);
    
    // 3. Scanlines
    float scanline = sin(uv.y * 240.0 * 2.0) * scanline_intensity;
    color -= vec3(scanline);
    
    COLOR = vec4(color, 1.0);
}