shader_type spatial;
render_mode unshaded, cull_disabled;

// Auto-populated by Godot - no manual assignment needed
uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform sampler2D depth_tex : hint_depth_texture, repeat_disable, filter_nearest;

// Tweak these in the Inspector to tune your outlines
uniform float depth_threshold : hint_range(0.0, 2.0) = 0.2;
uniform vec4 edge_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float edge_width : hint_range(0.1, 5.0) = 1.0;

// Set these to match your Camera3D Near and Far plane values
const float NEAR = 0.2;
const float FAR = 500.0;

// Converts raw depth buffer value (non-linear 0-1) to linear view-space depth in world units.
// The depth buffer is stored non-linearly (more precision near camera) so without
// this conversion, the Sobel operator would see huge gradient differences near the
// camera and almost none in the distance, making thresholds impossible to tune.
float linearize_depth(float raw_d) {
    return NEAR * FAR / (FAR - raw_d * (FAR - NEAR));
}

void vertex() {
    // Bypass all world/view/projection transforms and write directly to clip space.
    // VERTEX.xy on a 2x2 QuadMesh are the corners at (-1,-1) and (1,1),
    // which map exactly to screen corners in clip space.
    POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

void fragment() {
    float raw_d_center = texture(depth_tex, SCREEN_UV).r;
    vec3 scene_color = texture(screen_tex, SCREEN_UV).rgb;

    if (raw_d_center <= 0.0001) {
        // Sky pixel - pass through unchanged
        ALBEDO = scene_color;
    } else {
        vec2 ps = (1.0 / VIEWPORT_SIZE) * edge_width;

        float d[9];
        int index = 0;
        for (int y = -1; y <= 1; y++) {
            for (int x = -1; x <= 1; x++) {
                vec2 uv = SCREEN_UV + vec2(float(x), float(y)) * ps;
                d[index] = linearize_depth(texture(depth_tex, uv).r);
                index++;
            }
        }

        float s_h = d[2] + (2.0 * d[5]) + d[8] - (d[0] + (2.0 * d[3]) + d[6]);
        float s_v = d[0] + (2.0 * d[1]) + d[2] - (d[6] + (2.0 * d[7]) + d[8]);
        float depth_mag = sqrt(s_h * s_h + s_v * s_v);
        float final_depth_mag = depth_mag / max(d[4], 0.1);

        if (final_depth_mag > depth_threshold) {
            ALBEDO = edge_color.rgb;
        } else {
            ALBEDO = scene_color;
        }
    }
}
