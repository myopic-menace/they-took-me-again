shader_type spatial;
render_mode cull_back, specular_disabled;

#include "world.gdshaderinc"

// Paper pinned to a wall. It goes dark with the wall it's on: a magazine can't be read from a room he can't see into.
uniform sampler2D sheet : source_color, filter_linear_mipmap, hint_default_white;
uniform vec4 paint : source_color = vec4(1.0);
uniform float glow = 0.2; // a little light of its own, or it's only a dark patch on a dark wall

void vertex() {
	world_at = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_n = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

void fragment() {
	vec3 c = texture(sheet, UV).rgb * paint.rgb;
	float seen = sight((world_at.xz + world_n.xz * 0.35 - vision_rect.xy) / vision_rect.zw);
	float away = indoors > 0.0 ? indoors * (1.0 - at_home()) : 0.0;
	seen = mix(seen, away > 0.0 ? held_back(seen) : 1.0, away);
	ALBEDO = c * seen;
	EMISSION = c * glow * seen;
	fade_out(ALBEDO, EMISSION);
	ROUGHNESS = 1.0;
}
