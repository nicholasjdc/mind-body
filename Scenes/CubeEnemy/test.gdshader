shader_type spatial;
render_mode cull_back, shadows_disabled;

// Primary color of this enemy type - swap this per enemy in the Inspector
uniform vec4 paper_color : source_color = vec4(0.85, 0.2, 0.2, 1.0);

// Crease lines will darken toward this - keep it dark for dramatic effect
uniform vec4 crease_color : source_color = vec4(0.12, 0.08, 0.08, 1.0);

// How zoomed in the crease pattern is on the mesh
uniform float crease_scale : hint_range(1.0, 20.0) = 8.0;

// How deep/dark the creases appear
uniform float crease_depth : hint_range(0.0, 2.0) = 1.6;

// Controls how sharp the crease edges are - high value = knife-sharp folds
uniform float crease_sharpness : hint_range(1.0, 20.0) = 12.0;

uniform float roughness_base : hint_range(0.0, 1.0) = 0.75;

// Hash and noise functions - same as dome shader
float hash(vec2 p) {
    p = fract(p * vec2(127.1, 311.7));
    p += dot(p, p + 43.821);
    return fract(p.x * p.y);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), u.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x),
        u.y
    );
}

// Ridged FBM - this is the key difference from the dome shader.
// Standard FBM produces soft rolling hills. Ridged FBM inverts the
// noise values (1.0 - abs(n)) which creates sharp valleys instead
// of smooth curves - exactly what a paper crease looks like in cross section.
float ridged_fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;
    float frequency = 1.0;
    float prev = 1.0;

    for (int i = 0; i < 5; i++) {
        // Get noise sample, center it at 0, take absolute value.
        // This turns smooth sine-like waves into sharp V-shapes (ridges/creases).
        float n = abs(noise(p * frequency) * 2.0 - 1.0);

        // Invert so creases are valleys not peaks, then sharpen with pow().
        // Higher crease_sharpness = thinner, more knife-like fold lines.
        float sharpened = pow(1.0 - n, crease_sharpness);

        // Multiply by previous octave value - this makes creases intersect
        // and branch realistically rather than just layering independently.
        value += amplitude * sharpened * prev;
        prev = sharpened;

        frequency *= 2.1;
        amplitude *= 0.5;
    }
    return clamp(value, 0.0, 1.0);
}

void fragment() {
    vec2 uv = UV * crease_scale;

    float crease_pattern = ridged_fbm(uv);

    // Mix paper color and crease color based on crease pattern.
    // Where crease_pattern is low (the sharp valleys) = dark crease color.
    // Where crease_pattern is high (flat paper faces) = full paper color.
    vec3 color = mix(crease_color.rgb, paper_color.rgb, crease_pattern);

    // Roughness is lower on flat faces (slightly shiny, like smooth paper)
    // and higher in creases (compressed/rough fiber at fold points).
    float roughness = roughness_base - (crease_pattern * 0.3);

    // Normal map derived from crease gradient - gives creases actual 3D depth
    // by telling the lighting system the surface is angled at fold lines.
    float nx = ridged_fbm(uv + vec2(0.01, 0.0)) - ridged_fbm(uv - vec2(0.01, 0.0));
    float ny = ridged_fbm(uv + vec2(0.0, 0.01)) - ridged_fbm(uv - vec2(0.0, 0.01));
    NORMAL_MAP = normalize(vec3(nx, ny, 1.0)) * 0.5 + 0.5;
    NORMAL_MAP_DEPTH = crease_depth;

    ALBEDO = color;
    ROUGHNESS = clamp(roughness, 0.0, 1.0);
    METALLIC = 0.0;
}