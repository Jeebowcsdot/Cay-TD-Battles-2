shader_type canvas_item;

uniform float edgeCutoff: hint_range(0.0, 0.71) = 0.67;

const vec2 M = vec2(0.5, 0.5);

void fragment() {
	COLOR = vec4(UV.x, 1.0 - UV.x, 0, 1);
	if (length(UV - M) >= edgeCutoff) {
		COLOR.a = 0.0;
	}
}
