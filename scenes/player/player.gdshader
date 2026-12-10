shader_type canvas_item;

uniform vec4 tint : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	float d = distance(UV, vec2(0.5));
	float edge = smoothstep(0.25, 0.75, d);
	COLOR = vec4(tint.rgb, edge * intensity);
}