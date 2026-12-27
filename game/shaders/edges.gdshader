shader_type spatial;
render_mode unshaded, cull_disabled, depth_test_disabled, depth_draw_never, shadows_disabled, fog_disabled;
// Dark outlines and light creases on the small picture, so that models read like drawn sprites.
uniform sampler2D screen : hint_screen_texture, filter_nearest;
uniform sampler2D depths : hint_depth_texture, filter_nearest;
uniform sampler2D normals : hint_normal_roughness_texture, filter_nearest;
uniform float strength = 0.5;
global uniform vec3 player_at;
global uniform float mist;
uniform float lines = 1.0; // 0 without the outlines: then it's only here for the dark behind a building
// The buildings that are down so that he can be seen (Place._see_round). They're still in his way: what's on the far side is dark.
uniform int lows = 0;
uniform vec4 low[6]; // where each one stands: x, z, and the far corner
uniform float low_how[6];
uniform int low_of[6]; // which building it's a wing of
uniform float low_far[6]; // how far past it the dark goes (Place._reach)
uniform vec2 eye; // where he is
global uniform vec4 far_off;

// How dark a building makes that spot: by how many metres of it are in between, and how far past it the spot is (Place.dark is the same).
// Beyond a house it's soon light again, and other roofs and treetops stand out of the dark. Beyond a big building there's nothing to see.
float hides(vec2 to, float high, vec4 r, float reach) {
	vec2 d = to - eye;
	d += vec2(abs(d.x) < 0.001 ? 0.001 : 0.0, abs(d.y) < 0.001 ? 0.001 : 0.0);
	vec2 a = (r.xy - eye) / d; vec2 b = (r.zw - eye) / d;
	float in_ = max(max(min(a.x, b.x), min(a.y, b.y)), 0.0);
	float out_ = min(min(max(a.x, b.x), max(a.y, b.y)), 1.0);
	float dark = smoothstep(0.1, 1.8, max(out_ - in_, 0.0) * length(d));
	if (reach < 100.0) dark *= (1.0 - smoothstep(reach, reach * 2.6, (1.0 - out_) * length(d))) * (1.0 - smoothstep(1.2, 3.0, high));
	return dark;
}
void vertex() { POSITION = vec4(VERTEX.xy, 1.0, 1.0); }
float far(vec2 uv, mat4 inv) {
	vec4 v = inv * vec4(uv * 2.0 - 1.0, texture(depths, uv).r, 1.0);
	return -v.z / v.w;
}
void fragment() {
	vec2 p = 1.0 / VIEWPORT_SIZE;
	float d = far(SCREEN_UV, INV_PROJECTION_MATRIX);
	vec3 n = texture(normals, SCREEN_UV).xyz * 2.0 - 1.0;
	float edge = 0.0; float crease = 0.0;
	vec2 o[4] = {vec2(p.x, 0.0), vec2(-p.x, 0.0), vec2(0.0, p.y), vec2(0.0, -p.y)};
	for (int i = 0; i < 4; i++) {
		float e = far(SCREEN_UV + o[i], INV_PROJECTION_MATRIX) - d;
		edge += smoothstep(0.25, 0.6, e);
		vec3 m = texture(normals, SCREEN_UV + o[i]).xyz * 2.0 - 1.0;
		if (abs(e) < 0.15) crease += step(0.35, 1.0 - dot(n, m)) * step(dot(m, vec3(0.3, 0.8, 0.4)), dot(n, vec3(0.3, 0.8, 0.4)));
	}
	vec3 c = texture(screen, SCREEN_UV).rgb;
	vec4 v = INV_PROJECTION_MATRIX * vec4(SCREEN_UV * 2.0 - 1.0, texture(depths, SCREEN_UV).r, 1.0);
	vec3 at = (INV_VIEW_MATRIX * vec4(v.xyz / v.w, 1.0)).xyz;
	float show = lines;
	if (mist > 0.0 && at.y < 500.0) show *= 1.0 - mist * smoothstep(2.0, 11.0, length(at.xz - player_at.xz)) * 0.9; // the fog takes the outlines too, or the town's a pencil drawing
	c *= 1.0 - clamp(edge, 0.0, 1.0) * strength * show;
	c *= 1.0 + clamp(crease, 0.0, 1.0) * 0.16 * step(edge, 0.1) * lines;
	if (lows > 0 && at.y < 500.0) {
		vec3 out_ = (INV_VIEW_MATRIX * vec4(n, 0.0)).xyz; // a wall belongs to the side it faces
		float dark = 0.0;
		vec2 to = at.xz + out_.xz * 0.3;
		int on = -1; // the one it's on top of, which doesn't hide its own roof. Nor does a house take a bite out of the next one's
		for (int i = 0; i < lows; i++) if (at.y > 0.55 && all(greaterThan(to, low[i].xy - 0.12)) && all(lessThan(to, low[i].zw + 0.12))) on = low_of[i];
		for (int i = 0; i < lows; i++) if (low_of[i] != on && (on == -1 || low_far[i] > 100.0)) dark = max(dark, hides(to, at.y, low[i], low_far[i]) * low_how[i]);
		c = mix(c, far_off.rgb, dark);
	}
	ALBEDO = c;
}
