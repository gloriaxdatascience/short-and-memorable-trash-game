shader_type canvas_item;

uniform float fill_progress : hint_range(0.0, 1.0) = 0.0;
uniform vec4 fill_color : source_color = vec4(0.0, 2.0, 0.0, 0.5);

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    if (tex_color.a == 0.0) {
        discard;
    }

    float threshold = 1.0 - fill_progress;

    if (UV.y >= threshold) {
        COLOR = mix(tex_color, fill_color, fill_color.a);
    } else {
        COLOR = tex_color;
    }
}
