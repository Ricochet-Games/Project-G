shader_type spatial;

render_mode blend_mix, depth_draw_never, cull_disabled, unshaded;

uniform vec4 valid_color : source_color = vec4(0.0, 0.8, 1.0, 0.4);
uniform vec4 invalid_color : source_color = vec4(1.0, 0.05, 0.05, 0.4);

uniform bool is_valid = true;

void fragment() {
	if (is_valid) {
		ALBEDO = valid_color.rgb;
		ALPHA = valid_color.a;
	} else {
		ALBEDO = invalid_color.rgb;
		ALPHA = invalid_color.a;
	}
}
