shader_type spatial;

uniform float time_scale : hint_range(0.1, 5.0) = 1.0;
uniform float wave_height : hint_range(0.0, 3.0) = 0.5;
uniform float wave_frequency : hint_range(0.1, 5.0) = 1.5;
uniform vec4 color_a : source_color = vec4(0.2, 0.8, 0.3, 1.0);
uniform vec4 color_b : source_color = vec4(0.8, 0.1, 0.6, 1.0);

void vertex() {
    float t = TIME * time_scale;
    
    // multiple sine waves at weird frequencies for non-repeating feel
    float wave1 = sin(VERTEX.x * wave_frequency + t * 1.7) * wave_height;
    float wave2 = sin(VERTEX.z * wave_frequency * 1.3 + t * 2.1) * wave_height * 0.6;
    float wave3 = sin((VERTEX.x + VERTEX.z) * wave_frequency * 0.7 + t * 0.9) * wave_height * 0.4;
    
    VERTEX.y += wave1 + wave2 + wave3;
}

void fragment() {
    float t = TIME * time_scale;
    
    // color shifts based on position and time
    float mix_factor = sin(UV.x * 5.0 + t) * 0.5 + 0.5;
    mix_factor *= sin(UV.y * 3.7 + t * 1.3) * 0.5 + 0.5;
    
    ALBEDO = mix(color_a.rgb, color_b.rgb, mix_factor);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
