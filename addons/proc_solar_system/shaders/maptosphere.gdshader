shader_type spatial;

uniform sampler2D planet_texture;
uniform float aspect_ratio : hint_range(1.0, 3.0) = 2.0;
uniform float rotation_speed : hint_range(0.0, 1.0) = 0.3;
uniform bool as_shadow = false;
uniform float time;

void fragment() {
    // Convert UV coordinates to spherical coordinates for seamless mapping
    float theta = UV.x * 2.0 * PI;  // Horizontal angle (0 to 2*PI)
    float phi = (UV.y - 0.5) * PI;  // Vertical angle (-PI/2 to PI/2)

    // Calculate spherical coordinates for seamless texture sampling
    float px = cos(phi) * cos(theta);
    float py = cos(phi) * sin(theta);
    float pz = sin(phi);

    // Apply time-based rotation to create a rotating effect
    float rotated_px = px * cos(time * rotation_speed) - py * sin(time * rotation_speed);
    float rotated_py = px * sin(time * rotation_speed) + py * cos(time * rotation_speed);

    // Map rotated spherical coordinates back to UVs
    vec2 spherical_uv = vec2(
        0.5 + atan(rotated_py, rotated_px) / (2.0 * PI) * aspect_ratio,
        0.5 - asin(pz) / PI
    );

    // Sample the texture
    vec4 tex_color = texture(planet_texture, spherical_uv);

    // Apply shadow or color based on as_shadow toggle
    if (as_shadow) {
        ALBEDO = vec3(0.0, 0.0, 0.0);
        ALPHA = tex_color.a * 0.9;
    } else {
        ALBEDO = tex_color.rgb;
        ALPHA = tex_color.a;
    }
}
