shader_type canvas_item;
// The picture when the town isn't finished: colours that don't line up, a torn row now and then, and fine lines.
uniform float glitch = 1.0;
float hash(float p) { return fract(sin(p * 127.1) * 43758.5453); }
void fragment() {
	float slow = floor(TIME * 7.0);
	float now = step(0.8, hash(slow * 0.37)); // mostly it holds still
	float row = floor(UV.y * 46.0);
	float torn = step(0.93, hash(row + slow * 3.1)) * now;
	vec2 uv = UV + vec2((hash(row + slow) - 0.5) * 0.05 * torn, 0.0) * glitch;
	float off = (0.0012 + 0.004 * now * hash(slow)) * glitch;
	vec3 c = vec3(texture(TEXTURE, uv + vec2(off, 0.0)).r, texture(TEXTURE, uv).g, texture(TEXTURE, uv - vec2(off, 0.0)).b);
	vec2 cell = floor(uv * vec2(32.0, 20.0));
	float bad = step(0.9975, hash(cell.x * 3.7 + cell.y * 71.3 + floor(TIME * 3.0) * 5.3)) * glitch;
	float chk = mod(floor(uv.x * 128.0) + floor(uv.y * 80.0), 2.0);
	c = mix(c, mix(vec3(0.05), vec3(1.0, 0.16, 0.88), chk), bad * 0.85);
	c = mix(c, floor(c * 9.0 + 0.5) / 9.0, 0.55 * glitch);
	c *= 1.0 - 0.07 * glitch * step(0.5, fract(UV.y * 200.0));
	COLOR = vec4(c, 1.0);
}
