shader_type canvas_item;
// Where the head is, there's no hat. The head's been drawn in a color nobody would wear. A line of ink goes round the rest,
// because whoever painted him used one.
bool bare(vec4 c) {
	return c.a < 0.5 || (c.r > 0.97 && c.g < 0.03 && c.b > 0.97);
}

void fragment() {
	vec4 c = texture(TEXTURE, UV);
	vec2 d = TEXTURE_PIXEL_SIZE * 2.0;
	bool edge = bare(texture(TEXTURE, UV + vec2(d.x, 0.0))) || bare(texture(TEXTURE, UV - vec2(d.x, 0.0)))
		|| bare(texture(TEXTURE, UV + vec2(0.0, d.y))) || (UV.y > d.y && bare(texture(TEXTURE, UV - vec2(0.0, d.y))));
	COLOR = bare(c) ? vec4(0.0) : vec4(edge ? c.rgb * 0.12 : c.rgb, 1.0);
}
