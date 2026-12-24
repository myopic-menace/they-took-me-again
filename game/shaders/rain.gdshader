shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_draw_never, skip_vertex_transform;
// Rain round whoever the camera's on. Every drop keeps its own spot on the map, and comes round again on the other side.
global uniform sampler2D snow_mask : filter_nearest, repeat_disable; // white where there's no roof
global uniform vec4 vision_rect;
global uniform float indoors;
global uniform vec4 home_rect;
uniform vec3 middle;
uniform float amount = 0.0;
uniform vec2 wind = vec2(0.6, 0.2);
uniform vec3 colour : source_color = vec3(0.72, 0.80, 0.95);
const float SPAN = 38.0;
const float HIGH = 11.0;
varying float fade;
varying vec3 world_at;
varying flat float splash;

void vertex() {
	vec4 r = INSTANCE_CUSTOM;
	float turn = TIME * (1.25 + r.w * 0.35) + r.z * 7.0;
	float gone = fract(turn);
	float lap = floor(turn);
	vec2 spot = vec2(fract(r.x + lap * 0.618), fract(r.y + lap * 0.414)) * SPAN;
	spot = middle.xz + mod(spot - middle.xz + SPAN * 0.5, vec2(SPAN)) - SPAN * 0.5;
	float open = textureLod(snow_mask, (spot - vision_rect.xy) / vision_rect.zw, 0.0).r;
	splash = step(0.88, gone);
	vec3 right = INV_VIEW_MATRIX[0].xyz;
	vec3 at;
	if (splash > 0.5) { // it's landed
		float k = (gone - 0.88) / 0.12;
		at = vec3(spot.x, 0.05, spot.y) + right * VERTEX.x * (0.10 + 0.26 * k) + INV_VIEW_MATRIX[1].xyz * (VERTEX.y + 0.5) * (0.12 + 0.10 * k);
		fade = 1.0 - k;
	} else {
		float left = (0.88 - gone) / 0.88;
		vec3 way = normalize(vec3(wind.x, -9.0, wind.y));
		at = vec3(spot.x, 0.0, spot.y) - way * (left * HIGH + (VERTEX.y + 0.5) * 0.62) + right * VERTEX.x * 0.030;
		fade = 0.75;
	}
	if (open < 0.5 || r.w > amount) at = vec3(0.0, -900.0, 0.0);
	world_at = at;
	VERTEX = (VIEW_MATRIX * vec4(at, 1.0)).xyz;
}

// Whether the house he's in is behind this bit of a drop: its floor, or its walls, up to the top.
float over_home(vec3 way) {
	float n = 0.0;
	for (int i = 0; i < 6; i++) {
		vec2 p = (world_at + way * max(0.0, (world_at.y - float(i) * 0.53) / -way.y)).xz;
		n = max(n, step(home_rect.x - 0.15, p.x) * step(home_rect.y - 0.15, p.y) * step(p.x, home_rect.z + 0.15) * step(p.y, home_rect.w + 0.15));
	}
	return n;
}

void fragment() {
	if (indoors > 0.0 && over_home(-INV_VIEW_MATRIX[2].xyz) > 0.5) discard;
	float a = fade * 0.5;
	if (splash > 0.5) { // a little crown
		vec2 q = floor(UV * vec2(5.0, 3.0));
		a *= (q.y > 1.5 && q.x > 0.5 && q.x < 3.5) || (q.y > 0.5 && q.y < 1.5 && (q.x < 0.5 || q.x > 3.5)) ? 1.0 : 0.0;
	}
	ALBEDO = colour;
	ALPHA = a * (1.0 - 0.86 * indoors);
}
