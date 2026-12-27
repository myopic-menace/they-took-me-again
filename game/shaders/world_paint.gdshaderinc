// What world.gdshader and building.gdshader have in common, which is all of it but the going down.
#include "world.gdshaderinc"

void vertex() {
	own = hash(floor(MODEL_MATRIX[3].xz * 4.0));
	int k = int(UV2.x + 0.5);
	if (k == 28 && snow < 0.35) VERTEX = vec3(0.0); // a swept patch is only there when there's something to sweep
	if (k == 20 || k == 22) {
		float in_ = drawn_in(k);
		VERTEX -= NORMAL * COLOR.a * 2.0 * in_;
		if (in_ > 0.96 && COLOR.a > 0.15) VERTEX = vec3(0.0, 1.0, 0.0); // the last of it's come down: it's folded up inside the trunk
	}
	world_at = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	if ((k == 20 || k == 22) && world_at.y < 500.0) { // there's a wind in the trees and the bushes, and it comes and goes
		float gust = 0.55 + 0.45 * sin(TIME * 0.7 + MODEL_MATRIX[3].x * 0.12);
		vec3 by = vec3(sin(TIME * 1.9 + own * 6.0 + VERTEX.y), 0.35 * sin(TIME * 2.6 + VERTEX.x * 3.0), 0.6 * cos(TIME * 1.6 + own * 6.0)) * 0.125 * gust * smoothstep(0.5, 3.0, world_at.y);
		VERTEX += (inverse(MODEL_MATRIX) * vec4(by, 0.0)).xyz;
		world_at += by;
	}
	world_n = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
#ifdef BUILDING
	drawn_y = world_at.y;
	lit_y = world_at.y;
	if (!IN_SHADOW_PASS && see_round * parted > 0.0 && !beside(UV2.x)) {
		vec3 to = pressed(world_at, world_n, UV2.x);
		if (to != world_at) {
			VERTEX = (inverse(MODEL_MATRIX) * vec4(to, 1.0)).xyz;
			NORMAL = normalize((inverse(MODEL_MATRIX) * vec4(mix(world_n, vec3(0.0, 1.0, 0.0), parted), 0.0)).xyz);
			drawn_y = cut_at();
			lit_y = tall + 0.3; // or it's in the shadow of its own tower
		}
	}
#endif
}

void fragment() {
#ifdef BUILDING
	if (!IN_SHADOW_PASS && see_round * parted > 0.0 && !beside(UV2.x)) {
		if (drawn_y > cut_at() + 0.002 || gone(UV2.x)) discard;
		LIGHT_VERTEX = (VIEW_MATRIX * vec4(world_at.x, lit_y, world_at.z, 1.0)).xyz; // it's lit as it was, up there
	}
#endif
	int kind = int(UV2.x + 0.5);
	float over = world_at.z; // across the road
	if (kind == 24) { kind = 7; over = world_at.x; } // one that goes north to south
	vec3 paint = COLOR.rgb;
	if (world_at.y < 500.0 || in_season > 0.5) // a small game that's out of doors has the same time of year (scenery.gd)
		paint = kind == 20 ? leaf(paint) : kind == 6 && (world_at.y < 0.35 || world_at.y > 500.0) ? lawn(paint) : kind == 23 ? dried(paint) : paint;
	vec3 c = pattern(kind, paint, UV);
	vec2 at = (world_at.xz + world_n.xz * 0.35 - vision_rect.xy) / vision_rect.zw;
	if (snow > 0.0 && UV2.y < 0.01 && kind != 28) { // it lies on whatever faces up, out of doors
		float open = roofless();
		vec2 grit = floor(world_at.xz * 14.0);
		float up = kind == 3 ? world_n.y + 0.3 : world_n.y; // shingles hold it on a steep roof too, or half of it's bare and it's all speckle
		if (kind == 6 && world_at.y > 0.35 && world_n.y > 0.15) up = 0.52 + world_n.y * 0.14; // a pine's as white at the top, where it's steepest, as at the bottom
		float lie = smoothstep(0.42, 0.62, up + (hash(grit) - 0.5) * 0.22) * open * (1.0 - dry);
		if (kind == 7) { // roads get driven on
			float rut = smoothstep(0.18, 0.4, abs(fract(over * 0.5 + 0.25) - 0.5));
			lie *= mix(0.10 + 0.50 * rut * (0.6 + 0.4 * hash(floor(world_at.xz * 1.5))), 0.72 + 0.28 * rut, max(snow - 1.0, 0.0));
		}
		if (kind != 6 && kind != 7 && kind != 19 && world_at.y < 0.12) lie *= mix(trodden() * 0.55, 0.62 + 0.3 * trodden(), max(snow - 1.0, 0.0)); // so that he can see where the paths go
		vec3 white = mix(vec3(0.62, 0.70, 0.86), vec3(0.41, 0.48, 0.60), turf.w) * (0.93 + 0.09 * hash(floor(world_at.xz * 28.0)) + 0.05 * hash(floor(world_at.xz * 0.8)));
		if (kind == 6) white *= 1.12; // nobody's been on the lawn
		c = kind == 19 ? mix(c, ice(white), clamp(lie, 0.0, 1.0) * min(snow, 1.0)) : mix(c, white, clamp(lie, 0.0, 1.0) * patchy(kind == 3)); // some roofs come right down to the ground
	}
	if (wet > 0.01 && UV2.y < 0.01) c = rained_on(c, kind);
	float seen = sight(at);
	float away = indoors > 0.0 && world_at.y < 500.0 ? indoors * (1.0 - at_home()) : 0.0;
	float dim = away > 0.0 ? held_back(seen) : 1.0;
	if (kind == 6 || kind == 20 || kind == 22) seen = max(seen, open_sky * smoothstep(0.6, 3.4, world_at.y)); // a tree comes up out of the shade bit by bit, or it's two trees
	else if (world_at.y > 2.62) seen = max(seen, open_sky);
	seen = mix(seen, dim, away);
	if (world_at.y > 500.0) seen = 1.0; // portraits live far above the world
	c = mix(c, flash.rgb, flash.a);
	float grey = dot(c, vec3(0.3, 0.5, 0.2));
	ALBEDO = mix(vec3(grey), c, 0.35 + 0.65 * seen) * seen;
	float lit = UV2.y;
	float power = world_at.x > dead_block.x && world_at.z > dead_block.y && world_at.x < dead_block.z && world_at.z < dead_block.w ? 0.0 : mains;
	if (power < 1.0 && world_at.y < 500.0) lit *= mix(candle > 1.5 ? 1.0 : candle * (0.86 + 0.14 * sin(TIME * (5.0 + own * 4.0) + own * 40.0)), 1.0, power);
	if (power < 1.0 && world_at.y < 500.0 && UV2.y > 0.3) { // a bulb that's off is only glass, and a candle's redder than a lamp
		ALBEDO *= mix(candle > 1.5 ? 1.0 : 0.22, 1.0, power);
		if (candle < 1.5) c = mix(c, c * vec3(1.15, 0.62, 0.28), candle * (1.0 - power));
	}
	EMISSION = c * lit * seen + flash.rgb * flash.a * 0.35;
	if (mist > 0.01 && world_at.y < 500.0) {
		float thick = fogged();
		ALBEDO *= 1.0 - thick;
		EMISSION = mix(EMISSION, fog_colour.rgb * mix(0.35 + 0.65 * seen, seen, away), thick);
	}
	fade_out(ALBEDO, EMISSION);
	ROUGHNESS = 1.0;
}
