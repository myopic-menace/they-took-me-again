// The one material every solid thing in the game wears. Vertex colour gives the paint, UV gives
// metres across the surface, UV2.x picks a drawn pattern and UV2.y makes it glow.
global uniform sampler2D vision_a : filter_linear, repeat_disable;
global uniform sampler2D vision_b : filter_linear, repeat_disable;
global uniform float vision_mix;
global uniform vec4 vision_rect;
global uniform vec3 player_at;
global uniform float open_sky;
global uniform sampler2D snow_mask : filter_nearest, repeat_disable;
global uniform float snow;
global uniform float wet; // rained on
global uniform float mist;
global uniform float mains; // 0 when the power's out: nothing's lit that's plugged in (extras/bigday.gd)
global uniform vec4 dead_block; // x, z, and the far corner, of a block that's got no power (extras/storm.gd)
global uniform float indoors; // 1 while he's in a house, and in between on the way through the door
global uniform float daylight; // 1 with the sun up, 0 at night
global uniform vec4 home_rect; // that house: x, z, and the far corner
global uniform vec4 fog_colour;
global uniform vec4 far_off; // the dark past the edge of the map, and whether things fade into it
global uniform vec4 leaves; // the time of year (seasons.gd): turned, fallen, in blossom, and lying on the grass
global uniform vec4 turf; // and lower down: straw, small flowers, the flowers on the bushes, and how hard the sun's on the snow
instance uniform float dry = 0.0; // people shake it off
instance uniform float candle = 0.0; // how much of its glow is its own, whatever the power's doing. 2: it's got a battery, or a truck
instance uniform float in_season = 0.0; // 1 in a small game that's out of doors, and less if it's seen from too high up for leaves
instance uniform vec4 flash : source_color = vec4(0.0);
varying vec3 world_at;
varying vec3 world_n;
varying flat float own; // each tree goes in its own time, and its own colour

float hash(vec2 p) {
	p = fract(p * vec2(0.1031, 0.1030) + 0.137);
	p += dot(p, p.yx + 33.33);
	return fract((p.x + p.y) * p.y * 7.31);
}

// 1 for what's in the house he's in, however high up. The outside of its walls doesn't count.
float at_home() {
	vec2 p = world_at.xz + world_n.xz * 0.2;
	float edge = world_at.y > 0.03 ? 0.12 : 0.0; // the tops of the walls, but none of the lawn
	return step(home_rect.x - edge, p.x) * step(home_rect.y - edge, p.y) * step(p.x, home_rect.z + edge) * step(p.y, home_rect.w + edge);
}

// 1 where the weather gets in.
float roofless() {
	float open = world_at.y > 2.3 ? 1.0 : texture(snow_mask, (world_at.xz + world_n.xz * 0.2 - vision_rect.xy) / vision_rect.zw).r;
	if (world_at.y < 0.3 && open > 0.9) return 1.0; // the corner of a house that has no rooms in it, like the motel's pool
	return indoors > 0.0 ? open * (1.0 - indoors * at_home()) : open;
}

// From inside, the outside is held back: a little of it through the window, close by, and the rest only just there. By day there's more of it.
float held_back(float sees) {
	float near = 1.0 - smoothstep(3.5, 11.0, length(world_at.xz - player_at.xz));
	return mix(mix(0.10, 0.30, daylight), mix(0.46, 0.66, daylight), smoothstep(0.45, 1.0, sees) * near);
}

vec3 pattern(int k, vec3 c, vec2 uv) {
	c = pow(c, vec3(1.75)); // paint is picked by eye, light is not
	vec2 t = floor(uv * 28.0); // little squares, 28 to the metre
	float n = hash(t);
	float big = hash(floor(uv * 2.0));
	if (k == 1) { // floorboards
		float row = floor(uv.y * 5.0);
		float x = uv.x + hash(vec2(row, 3.0)) * 3.0;
		float board = hash(vec2(row, floor(x / 1.7)));
		c *= 0.86 + board * 0.22 + (hash(vec2(t.x * 0.13 + row, row * 7.0)) - 0.5) * 0.10;
		if (fract(uv.y * 5.0) < 0.12 || fract(x / 1.7) < 0.02) c *= 0.66;
	} else if (k == 2) { // bricks
		float row = floor(uv.y * 7.0);
		float x = uv.x * 3.0 + mod(row, 2.0) * 0.5;
		c *= 0.84 + hash(vec2(floor(x), row)) * 0.3;
		if (fract(uv.y * 7.0) < 0.16 || fract(x) < 0.07) c = mix(c, vec3(0.42, 0.40, 0.38), 0.6);
	} else if (k == 3) { // roof shingles
		float row = floor(uv.y * 4.0);
		float x = uv.x * 3.0 + mod(row, 2.0) * 0.5;
		c *= 0.80 + hash(vec2(floor(x), row)) * 0.3;
		c *= 0.72 + 0.42 * fract(uv.y * 4.0);
		if (fract(x) < 0.08) c *= 0.75;
	} else if (k == 4) { // carpet
		c *= 0.86 + n * 0.24;
		if (big > 0.93) c *= 0.9;
	} else if (k == 5) { // checked tiles
		vec2 q = floor(uv * 2.0);
		c = mod(q.x + q.y, 2.0) < 1.0 ? c : c * 0.62;
		vec2 f = fract(uv * 2.0);
		if (f.x < 0.05 || f.y < 0.05) c *= 0.8;
		c *= 0.95 + n * 0.08;
	} else if (k == 6 || k == 20) { // grass, and leaves (20) that fall
		float g = hash(floor(uv * 9.0));
		c *= 0.80 + n * 0.22 + g * 0.16;
		if (hash(floor(uv * 0.7)) > 0.6) c *= vec3(1.06, 1.0, 0.86);
		if (n > 0.985) c *= 1.35;
	} else if (k == 7) { // asphalt
		c *= 0.84 + n * 0.26;
		if (hash(floor(uv * 1.3)) > 0.86) c *= 0.88;
	} else if (k == 8) { // striped wallpaper
		float s = fract(uv.x * 3.0);
		if (s < 0.5) c *= 0.90;
		if (s < 0.06 || abs(s - 0.5) < 0.03) c *= 1.12;
		c *= 0.97 + n * 0.05;
		if (uv.y < 0.14) c = vec3(0.50, 0.44, 0.36) * (0.9 + n * 0.1);
	} else if (k == 9) { // house siding
		float f = fract(uv.y * 5.0);
		c *= 0.86 + f * 0.2;
		if (f < 0.12) c *= 0.7;
		c *= 0.95 + n * 0.07;
	} else if (k == 10) { // ship panels
		vec2 q = uv * vec2(1.0, 1.0);
		vec2 f = fract(q);
		c *= 0.90 + hash(floor(q)) * 0.14;
		if (f.x < 0.035 || f.y < 0.035) c *= 0.55;
		if (length(abs(f - 0.5) - 0.42) < 0.03) c *= 1.35;
	} else if (k == 11) { // living, squashy floor of the Vleem
		vec2 q = uv * 1.6;
		float d = 9.0; float d2 = 9.0;
		for (int i = -1; i <= 1; i++) for (int j = -1; j <= 1; j++) {
			vec2 g = floor(q) + vec2(float(i), float(j));
			float e = length(q - g - vec2(hash(g), hash(g + 7.7)));
			if (e < d) { d2 = d; d = e; } else if (e < d2) d2 = e;
		}
		c *= 0.78 + smoothstep(0.0, 0.25, d2 - d) * 0.3;
		c *= 0.95 + n * 0.08;
	} else if (k == 12) { // bare earth
		c *= 0.76 + n * 0.3 + hash(floor(uv * 5.0)) * 0.14;
		if (n > 0.97) c *= 1.3;
	} else if (k == 13) { // concrete, stained
		c *= 0.88 + n * 0.12 + (hash(floor(uv * 4.0)) - 0.5) * 0.06;
		if (big > 0.88) c *= 0.88;
	} else if (k == 14) { // small square tiles
		vec2 f = fract(uv * 4.0);
		c *= 0.93 + hash(floor(uv * 4.0)) * 0.12;
		if (f.x < 0.1 || f.y < 0.1) c *= 0.75;
	} else if (k == 15) { // cloth
		c *= 0.92 + (mod(t.x + t.y, 2.0)) * 0.07 + n * 0.05;
	} else if (k == 16) { // tartan
		vec2 f = fract(uv * 3.0);
		if (f.x < 0.3) c *= 0.72;
		if (f.y < 0.3) c *= 0.78;
		if (abs(f.x - 0.65) < 0.05 || abs(f.y - 0.65) < 0.05) c *= 1.5;
	} else if (k == 17) { // wood panelling, upright
		float x = floor(uv.x * 5.0);
		c *= 0.84 + hash(vec2(x, 4.0)) * 0.2 + (hash(vec2(x, floor(uv.y * 7.0))) - 0.5) * 0.08;
		if (fract(uv.x * 5.0) < 0.1) c *= 0.55;
	} else if (k == 18) { // cow
		vec2 q = uv * 1.7;
		float s = hash(floor(q)) * 0.5 + hash(floor(q * 2.0)) * 0.5;
		c = s > 0.56 ? vec3(0.13, 0.11, 0.11) : c;
	} else if (k == 19) { // water
		c *= 0.85 + 0.25 * hash(floor(uv * 6.0 + vec2(TIME * 0.7, sin(TIME) * 0.4)));
	} else if (k == 30) { // loose gravel (racket.gd): stones as big as a thumb, each with its own shade and a dark side
		vec2 q = uv * 7.0;
		vec2 row = vec2(0.5 * mod(floor(q.y), 2.0), 0.0);
		vec2 g = floor(q + row);
		vec2 f = fract(q + row) - 0.5 - (vec2(hash(g), hash(g + 3.1)) - 0.5) * 0.3;
		float shade = hash(g + 9.7);
		float stone = length(f * vec2(0.9 + 0.35 * hash(g + 5.3), 1.1));
		c *= stone < 0.40 ? 0.86 + shade * 0.46 - (f.y < -0.14 ? 0.16 : 0.0) + (f.y > 0.12 && f.x < 0.1 ? 0.14 : 0.0) : 0.42;
	} else {
		c *= 0.96 + n * 0.06;
	}
	return c;
}

// How far in a leaf or a petal has drawn. Its paint's alpha says how far there is to go, in half metres.
float drawn_in(int k) {
	return k == 22 ? 1.0 - turf.z : smoothstep(own * 0.4, own * 0.4 + 0.6, leaves.y);
}

vec3 leaf(vec3 c) {
	float l = dot(c, vec3(0.3, 0.5, 0.2)) / 0.37;
	float late = fract(own * 7.0);
	vec3 hue = late < 0.36 ? vec3(0.86, 0.62, 0.20) : late < 0.68 ? vec3(0.80, 0.42, 0.17) : late < 0.9 ? vec3(0.68, 0.24, 0.17) : vec3(0.56, 0.48, 0.24);
	c = mix(c, hue * l, smoothstep(own * 0.5, own * 0.5 + 0.5, leaves.x));
	c = mix(c, vec3(0.48, 0.36, 0.24) * l, leaves.y * 0.7 * step(0.01, leaves.x));
	if (leaves.z > 0.0) c = mix(c, (own > 0.72 ? (late < 0.5 ? vec3(0.94, 0.72, 0.79) : vec3(0.95, 0.92, 0.88)) : vec3(0.47, 0.62, 0.27)) * l, leaves.z * (own > 0.72 ? 0.92 : 0.6));
	return c;
}

// Corn (23) turns to straw, and stands there all winter.
vec3 dried(vec3 c) {
	float l = dot(c, vec3(0.3, 0.5, 0.2)) / 0.45;
	return mix(c, vec3(0.66, 0.53, 0.30) * l, max(turf.x, leaves.x));
}

vec3 lawn(vec3 c) {
	float l = dot(c, vec3(0.3, 0.5, 0.2)) / 0.40;
	c = mix(c, vec3(0.56, 0.50, 0.33) * l, turf.x * (c.g > c.r && c.g > c.b ? 1.0 : 0.0));
	if (leaves.w + turf.y < 0.01 || world_at.y > 500.0 && in_season < 0.9 || (world_at.y > 500.0 ? world_at.y - 1000.0 : world_at.y) > 0.05) return c; // small games are 1000 up (scenery.gd)
	vec2 bit = floor(world_at.xz * 9.0);
	float n = hash(bit);
	vec2 q = world_at.xz * 0.45; vec2 i = floor(q); vec2 f = fract(q); f = f * f * (3.0 - 2.0 * f);
	float drift = mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
	if (n > 1.0 - leaves.w * 0.5 * drift * drift) return mix(vec3(0.78, 0.50, 0.18), vec3(0.60, 0.27, 0.16), hash(bit + 3.0));
	if (fract(n * 57.0) > 1.0 - turf.y * 0.035 * smoothstep(0.4, 0.7, drift)) return n < 0.4 ? vec3(0.95, 0.93, 0.86) : n < 0.8 ? vec3(0.93, 0.80, 0.30) : vec3(0.70, 0.58, 0.82);
	return c;
}

// Snow doesn't come and go all at once. It lies in patches, and the patches meet.
float patchy(bool roof) {
	float deep = snow * (roof || world_at.y > 2.3 ? 1.15 : 1.0); // nobody walks on a roof: in the middle of winter it's white all over
	if (deep > 0.99) return 1.0;
	vec2 q = world_at.xz * 0.5; vec2 i = floor(q); vec2 f = fract(q); f = f * f * (3.0 - 2.0 * f);
	float lump = mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
	return step(lump * 0.8 + hash(floor(world_at.xz * 14.0)) * 0.2, deep * 1.02);
}

// Paths, sidewalks and flower beds get walked on and dug out: what's under the snow shows through.
float trodden() {
	return 0.34 + 0.36 * step(0.62, hash(floor(world_at.xz * 9.0))) * step(0.35, hash(floor(world_at.xz * 1.1) + 5.0));
}

// Water freezes over, and stays bare. There are skate marks on it.
vec3 ice(vec3 white) {
	vec2 g = floor(world_at.xz * 14.0) / 14.0;
	vec3 c = white * vec3(0.58, 0.76, 0.90) * (0.94 + 0.12 * hash(floor(g * 1.7)));
	float mark = abs(sin(g.x * 1.3 + sin(g.y * 0.9) * 1.7) * 1.4 + g.y * 0.55 - floor(g.y * 0.55 + 0.5));
	return mark < 0.03 && hash(floor(g * 2.3)) > 0.35 ? mix(c, white, 0.6) : c;
}

// Rain on whatever faces up, out of doors: darker, and lying about in the road.
vec3 rained_on(vec3 c, int k) {
	float open = roofless();
	float flat_ = smoothstep(0.5, 0.85, world_n.y) * open * (1.0 - dry) * wet;
	c *= 1.0 - 0.34 * flat_;
	if (flat_ > 0.05 && world_at.y < 0.2 && (k == 7 || k == 12 || k == 13)) {
		vec2 p = floor(world_at.xz * 12.0) / 12.0;
		vec2 i = floor(p * 0.55); vec2 f = fract(p * 0.55); f = f * f * (3.0 - 2.0 * f);
		float lump = mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
		if (lump + (hash(floor(p * 3.0)) - 0.5) * 0.12 > 1.0 - 0.34 * flat_) {
			vec2 cell = floor(world_at.xz * 1.6);
			float beat = TIME * 0.9 + hash(cell) * 9.0;
			vec2 mid = (cell + 0.25 + 0.5 * vec2(hash(cell + floor(beat)), hash(cell + floor(beat) + 5.0))) / 1.6;
			float ring = abs(length(world_at.xz - mid) - fract(beat) * 0.30);
			c = mix(c * 0.55, fog_colour.rgb * vec3(0.62, 0.72, 0.85), 0.5);
			c += vec3(0.16, 0.18, 0.20) * step(ring, 0.022) * (1.0 - fract(beat));
		}
	}
	return c;
}

// Fog: thicker the farther it is from him, and it drifts.
float fogged() {
	float open = roofless();
	vec2 q = world_at.xz * 0.16 + vec2(TIME * 0.05, TIME * 0.02);
	float drift = sin(q.x * 2.1 + sin(q.y * 1.7)) * 0.5 + sin(q.y * 3.3 + q.x) * 0.5;
	float far = length(world_at.xz - player_at.xz) + drift * 1.1;
	float thick = mist * open * clamp(smoothstep(2.0, 11.0, far) * 0.78 + 0.06, 0.0, 0.84) * (1.0 - 0.45 * smoothstep(1.5, 7.0, world_at.y));
	return clamp(floor(thick * 40.0 + hash(floor(world_at.xz * 14.0)) * 1.6 - 0.3) / 40.0, 0.0, 1.0);
}

// Past the edge of the map things go off into the dark.
void fade_out(inout vec3 paint, inout vec3 light) {
	if (world_at.y > 500.0) return; // a small game, with a world of its own
	vec2 past = max(vision_rect.xy - world_at.xz, world_at.xz - vision_rect.xy - vision_rect.zw);
	float left = 1.0 - clamp(length(max(past, vec2(0.0))) / 12.5, 0.0, 1.0);
	float gone = (1.0 - left * left) * far_off.a; // quick at first, so that the edge can be told
	paint *= 1.0 - gone;
	light = mix(light, far_off.rgb, gone);
}

// How well he can see a spot. Four looks a little apart, so that the edges don't come out as stairs.
float sight(vec2 at) {
	vec2 o = 0.22 / vision_rect.zw;
	float a = texture(vision_a, at + o).r + texture(vision_a, at - o).r + texture(vision_a, at + vec2(o.x, -o.y)).r + texture(vision_a, at + vec2(-o.x, o.y)).r;
	float b = texture(vision_b, at + o).r + texture(vision_b, at - o).r + texture(vision_b, at + vec2(o.x, -o.y)).r + texture(vision_b, at + vec2(-o.x, o.y)).r;
	return mix(a, b, vision_mix) * 0.25;
}

#ifdef BUILDING
global uniform float see_round; // 1 when he's out of doors
instance uniform vec4 stands = vec4(0.0); // the building: x, z, and the far corner
instance uniform float parted = 0.0; // 1 when it's down, and in between on the way
instance uniform float tall = 3.0; // how high it goes when it isn't
instance uniform float loose = 0.0; // 1 for what's been put on a roof
varying float drawn_y; // how high up this bit is just now. world_at is where it belongs
varying float lit_y; // and how high up the light finds it

const float LOW = 0.7; // Place.LOW

float cut_at() { return mix(tall, LOW, parted); }

// A building that's in the way goes down like a lift. Its walls end where the top of it has got to, and whatever faces up, its roof
// first of all, comes down and lies flat on them, so there's never a hole to look into. What was higher stays a hair higher, or it'd flicker.
// What only stands on the roof, a chimney or a clock tower, rides down on it and then isn't there: it'd be a patch in the middle of it.
bool gone(float pattern) { return parted > 0.97 && (loose > 0.5 || abs(fract(pattern) - 0.25) < 0.1); }
// What's in the yard beside it has nothing to do with it (Kit.Mesher.yard).
bool beside(float pattern) { return abs(fract(pattern) - 0.75) < 0.1; }

vec3 pressed(vec3 at, vec3 n, float pattern) {
	float cut = cut_at();
	if (at.y <= cut || n.y < 0.3 || gone(pattern)) return at;
	at.y = cut + (at.y - cut) * 0.004;
	vec2 in_ = clamp(at.xz, stands.xy - 0.08, stands.zw + 0.08); // the eaves and porch roofs go in, so that he can stand by the wall and doesn't see the front
	vec2 by = abs(at.xz - in_);
	if (max(by.x, by.y) < 9.0) at.xz = mix(at.xz, in_, parted);
	return at;
}
#endif
