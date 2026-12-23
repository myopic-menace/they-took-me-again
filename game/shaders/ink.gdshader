shader_type canvas_item;
// The picture as he tells it: black and white, but for what's red, and what's golden. And rain.
uniform float ink = 1.0;
uniform float rain = 0.0;
float hash(float p) { return fract(sin(p * 127.1) * 43758.5453); }
void fragment() {
	vec3 c = texture(TEXTURE, UV).rgb;
	float top = max(c.r, max(c.g, c.b));
	float low = min(c.r, min(c.g, c.b));
	float sat = top > 0.0 ? (top - low) / top : 0.0;
	float red = smoothstep(0.66, 0.8, sat) * smoothstep(0.22, 0.4, c.r) * step(c.b, c.r * 0.45) * step(c.g, c.r * 0.86);
	float l = dot(c, vec3(0.34, 0.5, 0.16));
	l = smoothstep(0.02, 0.86, l * 1.18); // hard light, hard shadows
	float r = 0.0;
	for (int i = 0; i < 2; i++) {
		vec2 q = UV * vec2(230.0 - float(i) * 80.0, 1.0) + vec2(UV.y * 14.0, 0.0);
		float col = floor(q.x);
		float y = fract(q.y * 1.7 - TIME * (2.4 + hash(col) * 1.2) + hash(col + 9.0) * 7.0);
		r += step(0.72, hash(col + 3.0)) * smoothstep(0.1, 0.0, y) * smoothstep(0.0, 0.02, y) * smoothstep(0.5, 0.2, abs(fract(q.x) - 0.5));
	}
	l += r * 0.22 * rain;
	COLOR = vec4(mix(c, mix(vec3(l) * vec3(0.98, 0.99, 1.02), c * 1.12, red), ink), 1.0);
}
