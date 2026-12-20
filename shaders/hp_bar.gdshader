shader_type canvas_item;

uniform float edgeCutoff: hint_range(0.0, 0.71) = 0.67;
uniform float s: hint_range(0.0, 1.0) = 0.1;
const vec2 M = vec2(0.5, 0.5);
uniform float c: hint_range(1.0, 20.0) = 13.75;

bool isDiscarded(float a, float b) {
	return (pow(c * a, 2.0) + pow(b, 2.0)) > pow(s, 2.0);
}

void fragment() {
	COLOR = vec4(UV.x, 1.0 - UV.x, 0, 1);
	
	float sx = s / c;
	float sy = s; 
	if (
		
		(UV.x <= sx && UV.y <= sy
		 && isDiscarded(UV.x - sx, UV.y - sy)) ||
		
		(UV.x <= sx && UV.y >= 1.0 - sy
		 && isDiscarded(UV.x - sx, UV.y - 1.0 + sy)) ||
		
		(UV.x >= 1.0 - sx && UV.y >= 1.0 - sy
		 && isDiscarded(UV.x - 1.0 + sx, UV.y - 1.0 + sy)) ||
		
		(UV.x >= 1.0 - sx && UV.y <= sy
		 && isDiscarded(UV.x - 1.0 + sx, UV.y - sy))
	)
	{
		discard;
	}
	//if (length(UV - M) >= edgeCutoff) {
	//	COLOR.a = 0.0;
	//}
}
