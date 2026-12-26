shader_type canvas_item;
render_mode unshaded;
// The front of an old monitor: whatever's been drawn under it, bent a little, glowing a little, and in lines.
// How a dot of it moves has to match Porthole.bent(), or the pointer's beside what it looks like it's on.
uniform sampler2D under : hint_screen_texture, filter_linear_mipmap, repeat_disable;
uniform vec2 span = vec2(0.8125, 0.8); // how much of the window it covers
uniform float bend = 0.05;
uniform float glow = 0.5;

void fragment() {
	vec2 q = UV - 0.5;
	vec2 uv = UV + q * dot(q, q) * bend * 2.0 - q * bend * 0.5;
	vec3 c = textureLod(under, SCREEN_UV + (uv - UV) * span, 0.0).rgb;
	vec3 b = vec3(0.0);
	for (int i = -2; i <= 2; i++) {
		for (int j = -2; j <= 2; j++) {
			vec2 to = clamp(uv + vec2(float(i) / 1040.0, float(j) / 640.0) * 7.0, vec2(0.0), vec2(1.0));
			vec3 k = textureLod(under, SCREEN_UV + (to - UV) * span, 2.0).rgb;
			b += k * k;
		}
	}
	c = c * 0.92 + b / 25.0 * glow * 0.2;
	c *= 0.965 + 0.035 * sin(uv.y * 640.0 * 3.14159 / 1.5);
	c *= vec3(1.0, 1.0, 0.98);
	c *= mix(0.6, 1.0, smoothstep(0.8, 0.44, length(q * vec2(1.0, 0.98))));
	vec2 e = abs(uv - 0.5) - vec2(0.5) + 0.028 * vec2(1.0, 1.625);
	c *= smoothstep(0.029, 0.026, length(max(e / vec2(1.0, 1.625), 0.0)));
	c += vec3(0.05, 0.06, 0.06) * smoothstep(0.32, 0.0, length(UV - vec2(0.2, 0.12)));
	COLOR = vec4(c, 1.0);
}
