class_name Prints
## Things to read, pinned up all over town: magazines, ads, radio posters, tender cartons, hat catalogs and old evidence photos.
## The pictures were painted by ChatGPT and picked by Everett. art/src/build_art.py makes them ready for the game.

## At home there's only what he or his mom would have put up themselves. The rest hang where somebody would have hung them, and only in places
## he can go back to. tests/prints.tscn measures how well each one can be seen.
## Never two close together, and few near his house: they're a reason to go and see the rest of town. extras/putup.gd's robot checks that.
## Some only go up at a time of day, or later on in the story: extras/putup.gd.
## id: [name, place, which wall it's on ("n" or "w"), that wall's tile, where it is on the sheet of small ones, what he says]
const LIST := {
	"mag-below": ["Below magazine", "up_town", "w", 4, 9, Rect2(480, 256, 91, 128),
		"\"The exposed pipe returns.\" Mine never left. I'm fourteen years ahead of this magazine."],
	"poster-moon": ["Moon Rent poster", "pudding", "n", -6, 230, Rect2(576, 640, 96, 95),
		"\"$9.99 per month.\" For the moon. I pay nothing, and I do dishes. I've got the better deal."],
	"poster-corn": ["Check Your Corn poster", "pudding", "n", -93, 227, Rect2(0, 640, 96, 96),
		"I check my corn. Twice across, once down. In forty years it's blinked once."],
	"mag-the-single": ["The Single magazine", "pudding", "n", 196, 165, Rect2(864, 384, 91, 128),
		"A magazine about one sock. It's sad. I've read it four times. I subscribe."],
	"box-cluck": ["Tender carton, flattened", "basement", "n", 1, 1, Rect2(576, 128, 96, 97),
		"Cluck. Nine tenders to a box. I keep the boxes flat, in order. This one's number 212."],
	"mag-chairman": ["Chairman magazine", "ws_meet", "w", 2, 6, Rect2(576, 256, 91, 128),
		"\"The art of sitting perfectly still.\" Page one, the feet. I don't need page one."],
	"mag-on-hold": ["On Hold magazine", "pudding", "w", 263, 26, Rect2(384, 384, 91, 128),
		"They rate hold music out of ten. Nothing's ever got a ten. There was a four, once. In Dayton."],
	"mag-dip": ["Dip magazine", "pudding", "w", 12, 27, Rect2(768, 256, 96, 111),
		"\"Twelve new sauce ideas.\" It's Mom's. She's crossed out eleven of them. In pen."],
	"ad-gulp-plumbing": ["Gulp Plumbing ad", "pudding", "n", 138, 33, Rect2(384, 0, 91, 128),
		"\"We bring our own towel.\" That's what a man says when it's gone wrong before."],
	"mag-postmark": ["Postmark magazine", "pudding", "w", 141, 54, Rect2(480, 384, 91, 128),
		"\"Special delivery from the sky.\" Finally. Somebody in the mail is talking."],
	"ad-goose-works": ["Goose Works ad", "pudding", "n", -36, 105, Rect2(288, 0, 91, 128),
		"Concrete geese. \"Half the noise, twice the weight.\" So she's not buying them. She's keeping FILES on them."],
	"photo-silo": ["Evidence photo", "bk_woods", "n", 17, 12, Rect2(576, 512, 96, 95),
		"October 14, 1997, 9:26 PM. That's a saucer. Or a lid. I've got both on my list."],
	"photo-track": ["Evidence photo", "pudding", "n", 182, -48, Rect2(672, 512, 96, 95),
		"One bare foot. In the flower bed. 7:42 AM. That's not Bigfoot. That's a man who's locked himself out."],
	"ad-sofa-county": ["Sofa County ad", "ws_stor", "w", 4, 13, Rect2(288, 128, 91, 128),
		"\"Sits five. Six if nobody asks questions.\" I'd ask one. Who's number six?"],
	"ad-buzz-cuts": ["Buzz Cuts ad", "pudding", "n", -71, -23, Rect2(0, 0, 91, 128),
		"\"Your grass is too tall. We measured it last night.\" That's honest. They signed it. I'm calling the police."],
	"mag-mossback": ["Mossback magazine", "bk_woods", "n", 74, 57, Rect2(192, 384, 91, 128),
		"\"Why every trail ends at a snack bar.\" He's not a monster. He's a man with a routine."],
	"mag-nerve": ["Nerve magazine", "pudding", "w", 165, 142, Rect2(288, 384, 96, 112),
		"The opossum. Up all night, hates the light, faints when you talk to it. It's nice to be seen."],
	"poster-big-ears": ["Big Ears radio poster", "pudding", "w", 248, 112, Rect2(864, 512, 91, 128),
		"\"We heard that. We heard that too.\" It's a gossip show. It's Mrs. Hendershot with a budget."],
	"poster-tape-delay": ["Tape Delay radio poster", "pudding", "w", 129, 139, Rect2(96, 768, 91, 128),
		"Yesterday With Dale. He reads out yesterday's news. He's got through four yesterdays."],
	"ad-key-maybe": ["Key Maybe ad", "pudding", "w", 83, 28, Rect2(768, 0, 91, 128),
		"\"We open almost anything.\" It's stuck up INSIDE the cell. That's not an ad. That's hope."],
	"ad-hush-cases": ["Hush Cases ad", "pudding", "w", 163, 111, Rect2(672, 0, 91, 128),
		"\"What's in the case? None of our business.\" And it's on the side of the PAWN SHOP. Nobody's noticed. I've noticed."],
	"poster-warm-tubes": ["Warm Tubes radio poster", "school", "w", 19, 11, Rect2(288, 768, 91, 128),
		"\"If you can hear this, we fixed it.\" It's a perfect show. It can't be wrong."],
	"mag-static": ["Static magazine", "pudding", "n", 319, 283, Rect2(768, 384, 96, 112),
		"October, 1958. \"Build a better radio.\" I built a worse one. It works on Tuesdays."],
	"poster-moon-shift": ["Moon Shift radio poster", "ws_cave", "w", 11, 3, Rect2(672, 640, 91, 128),
		"Midnight With Lou. \"For everybody still up for no good reason.\" I've got a reason. It's laminated."],
	"poster-pan-signal": ["Pan Signal radio poster", "pudding", "n", -62, 62, Rect2(768, 640, 91, 128),
		"Breakfast With Wanda, 6:30 in the morning. I've heard there IS one."],
	"ad-wanda": ["Coffee ad", "pudding", "n", 18, 56, Rect2(480, 128, 96, 96),
		"\"Coffee all day.\" I tried it. By four o'clock I could hear the wallpaper."],
	"ad-stack-shack": ["Stack Shack ad", "up_town", "n", 62, 16, Rect2(384, 128, 91, 128),
		"\"Ladder deposit refunded at closing.\" Lunch shouldn't need a deposit. Or a permit."],
	"poster-pot-luck": ["Pot Luck radio poster", "pudding", "n", -119, 215, Rect2(0, 768, 91, 128),
		"\"One more cup and we'll solve everything.\" That's my whole method. Except I use soda."],
	"mag-saucer": ["Saucer magazine", "pudding", "w", 211, 55, Rect2(576, 384, 91, 128),
		"\"Five signs your cup is occupied.\" I've got three of them. I'm switching to a straw."],
	"box-dunk": ["Tender carton, on display", "pudding", "w", 153, 169, Rect2(768, 128, 96, 96),
		"Dunk Six. Six tenders. I've written to them. I've asked about seven."],
	"ad-dot": ["Dot's repairs ad", "pudding", "n", 338, 61, Rect2(192, 0, 96, 96),
		"\"Fixes, tunes, repairs. All of it.\" She fixed my shopping cart. It goes left now. It used to go left angrily."],
	"ad-slight-tow": ["Slight Tow ad", "pudding", "w", 133, 197, Rect2(192, 128, 91, 128),
		"\"We take your car places.\" So does my mother, and she stops for ice cream."],
	"mag-lane-fever": ["Lane Fever magazine", "pudding", "w", 223, 83, Rect2(96, 384, 91, 128),
		"\"Can your ball hold a grudge?\" Mom's does. She calls it Denise."],
	"poster-pin-drop": ["Pin Drop radio poster", "pudding", "n", 66, 63, Rect2(864, 640, 91, 128),
		"Bowling. On the radio. Forty minutes of a rumble, and then somebody says \"Oh.\""],
	"ad-second-smile": ["Second Smile ad", "under", "w", 48, 4, Rect2(96, 128, 91, 128),
		"\"Teeth to go.\" Try them on a corn cob, in the store. It's one cob. I asked. It's one cob."],
	"poster-tight-line": ["Tight Line radio poster", "bk_woods", "n", 48, 17, Rect2(192, 768, 91, 128),
		"You call in, with a can. On a string. It can't be tapped. It can be tripped over."],
	"ad-cat-rinse": ["Cat Rinse ad", "pudding", "n", 158, 200, Rect2(96, 0, 91, 128),
		"\"One wash only.\" The Commander's been. He came home clean. The van didn't come home."],
	"poster-barn-wave": ["Barn Wave radio poster", "farm", "n", 15, 5, Rect2(768, 512, 91, 128),
		"Gus On The Air. Weather, for the north end of one field. He's never been wrong. It's right there."],
	"ad-gus": ["Gus's milk ad", "pudding", "w", 197, 139, Rect2(480, 0, 96, 95),
		"\"Local milk from Gus.\" It ought to say cows. That sign's raised more questions than I have."],
	"photo-roof": ["Evidence photo", "farm", "n", 9, 17, Rect2(480, 512, 96, 95),
		"August 30, 1958. Cow. Roof. So it's been going on for YEARS, and they've always been this tidy."],
	"mag-husk": ["Husk magazine", "pudding", "w", 223, 111, Rect2(0, 384, 91, 128),
		"Formal wear, for corn. He looks better in that than I did at my prom. I didn't go to my prom."],
	"mag-silo": ["Silo magazine", "pudding", "n", 342, 243, Rect2(672, 384, 96, 113),
		"\"Silos for a stronger tomorrow.\" It's from 1958. It IS tomorrow. I don't feel stronger."],
	"ad-regal-rest": ["Regal Rest ad", "east", "n", 10, 13, Rect2(864, 0, 91, 128),
		"\"Someone else broke it in.\" Who? They never say who. It's always \"someone\"."],
	"mag-hitched": ["Hitched magazine", "pudding", "w", 276, 196, Rect2(864, 256, 91, 128),
		"Campgrounds with vertical parking. It's got a star rating. The ship gets two. That's fair."],
	"ad-rug-depot-9": ["Rug Depot 9 ad", "east", "n", 50, 19, Rect2(0, 128, 91, 128),
		"\"Hide a stain with a bigger one.\" There are eight other Rug Depots. Nobody's found them. Look down."],
	"poster-exit-static": ["Exit Static radio poster", "east", "n", 48, 59, Rect2(96, 640, 91, 128),
		"Traffic reports, for roads that aren't there. Clear on Route Eleven. There's no Route Eleven."],
	"photo-egg": ["Evidence photo", "east", "w", 5, 57, Rect2(384, 512, 96, 94),
		"May 2, 1958. It glows, it's the size of a dog, and they put it next to hole nine."],
	"catalog-drizzle": ["Hat catalog, The Drizzle", "mall", "w", 4, 13, Rect2(0, 256, 96, 98),
		"The Drizzle. Number 417. Wetproof. I've never been out in the rain. But now I could."],
	"catalog-formal": ["Hat catalog, The Formal", "mall", "n", 16, 5, Rect2(192, 256, 96, 99),
		"The Formal. $8.95. For special occasions. I'd have to start HAVING some."],
	"ad-hat": ["Hat repair ad", "pudding", "n", 174, 61, Rect2(576, 0, 96, 96),
		"\"Clean, block, reband. Since 1948.\" Seventy years. One man. No windows. That's a calling."],
	"box-crumb": ["Crumb Club carton", "mall", "w", 30, 8, Rect2(672, 128, 96, 97),
		"The Crumb Club. There's a salute. I know the salute. I've known it since I was six."],
	"catalog-dusk": ["Hat catalog, The Dusk", "mall", "w", 68, 8, Rect2(96, 256, 96, 99),
		"The Dusk. \"Feather trim, distinctive style.\" The feather's extra. The style's extra. I'm out of money at the brim."],
	"poster-lunar-line": ["Lunar Line radio poster", "hill", "w", 24, 17, Rect2(480, 640, 91, 128),
		"\"Tell us what you saw before it sees you.\" I called. I was on for three hours. It was a wrong number."],
	"catalog-gale": ["Hat catalog, The Gale", "hill", "n", 33, 21, Rect2(288, 256, 96, 98),
		"The Gale. It's got a chin strap. A hat with a seat belt. Somebody up here understands me."],
	"mag-crust": ["Crust magazine", "lake", "n", 48, 6, Rect2(672, 256, 91, 128),
		"A face in the toast. They interviewed the other slice. It said, \"I'm not surprised.\""],
	"poster-hoot-call": ["Hoot Call radio poster", "pudding", "n", 182, 232, Rect2(288, 640, 91, 128),
		"\"An entire hour of asking who.\" It's an owl. He's asked it nine hundred times. He's a reporter."],
	"photo-cart": ["Evidence photo", "lake", "n", 67, 24, Rect2(96, 512, 96, 96),
		"July 21, 1999. A shopping cart, underwater, going the speed limit."],
	"box-orbit": ["Orbit Bites carton", "moon", "n", 41, 4, Rect2(864, 128, 96, 97),
		"Orbit Bites. There's a chicken in a space suit. On the moon. So they've been. So she got here before I did."],
	"mag-bandit": ["Bandit magazine", "fair", "n", 24, 39, Rect2(384, 256, 91, 128),
		"\"Our investigator eats the evidence.\" So do I. You've got to. It's the only way to be sure."],
	"photo-beam": ["Evidence photo", "fair", "n", 8, 16, Rect2(0, 512, 96, 94),
		"November 7, 1958. A green light, over a road. I know that green. That's WAITING ROOM green."],
	"photo-drain": ["Evidence photo", "under", "n", 10, 12, Rect2(288, 512, 96, 96),
		"May 3, 1998. 1:17 AM. Two eyes. She looks tired. I'd look tired. It's one in the morning."],
	"poster-fog": ["Who Owns Fog? poster", "under", "w", 57, 26, Rect2(192, 640, 96, 96),
		"\"Who owns fog?\" The bank. It says so in the picture. They just let us walk IN it."],
	"photo-disk": ["Evidence photo", "moon", "n", 63, 3, Rect2(192, 512, 96, 94),
		"October 14, 1957. A saucer, crashed in the woods. It's in the lost property. Nobody's claimed it. I'd be embarrassed too."],
	"poster-lawn": ["Trust No Lawn poster", "pudding", "w", 37, 33, Rect2(384, 640, 96, 96),
		"\"Trust no lawn.\" And it's facing Steve's. So she knows. Mrs. Hendershot knows about the lawns."],
}

## Out in the open, where there's no wall: each of these has a board of its own to be pinned to.
const BOARDS := ["ad-goose-works", "ad-buzz-cuts", "poster-moon", "poster-corn", "mag-silo", "poster-hoot-call", "photo-track", "ad-dot", "poster-pan-signal"]

static var paper: ShaderMaterial
static var margin: ShaderMaterial


## Pins up whatever belongs in this place. Called just before it's finished.
static func hang(p: Place) -> void:
	for id: String in LIST:
		var q: Array = LIST[id]
		if q[1] != p.key:
			continue
		if id in BOARDS:
			p.edges[Vector3i(q[3], q[4], 0)] = {"kind": "board", "house": "", "shut": false}
			p.put("bk_board", q[3] + 0.5, q[4], 0, {}, {"free": true})
		var n := Node3D.new()
		var at := Vector3(q[3] + 0.5, 0, q[4] + 0.085) if q[2] == "n" else Vector3(q[3] + 0.085, 0, q[4] + 0.5)
		n.position = at
		n.rotation.y = 0.0 if q[2] == "n" else PI / 2
		n.set_meta("size", Vector3(0.7, 2.0, 0.05))
		n.set_meta("wall", true)
		n.add_child(_sheet(q[5]))
		p._still.add_child(n)
		p.add_thing("pr_" + id, n, q[0], q[6], 1.35)


static func _sheet(r: Rect2) -> MeshInstance3D:
	if paper == null:
		paper = ShaderMaterial.new()
		paper.shader = load("res://shaders/paper.gdshader")
		paper.set_shader_parameter("sheet", Art.pic("prints"))
		margin = ShaderMaterial.new()
		margin.shader = paper.shader
		margin.set_shader_parameter("paint", Color("e9e2cf"))
	var k := 0.82 / 128.0
	var w := r.size.x * k / 2
	var h := r.size.y * k / 2
	var all := Art.pic("prints").get_size()
	var a := r.position / all
	var b := r.end / all
	var s := SurfaceTool.new()
	s.begin(Mesh.PRIMITIVE_TRIANGLES)
	s.set_normal(Vector3(0, 0, 1))
	for c: Array in [[-w, h, a.x, a.y], [w, h, b.x, a.y], [w, -h, b.x, b.y], [-w, h, a.x, a.y], [w, -h, b.x, b.y], [-w, -h, a.x, b.y]]:
		s.set_uv(Vector2(c[2], c[3]))
		s.add_vertex(Vector3(c[0], 1.5 + c[1], 0.0))
	var m := MeshInstance3D.new()
	m.mesh = s.commit()
	m.material_override = paper
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var back := MeshInstance3D.new() # the white edge of the paper, so that it looks like paper on any wall
	var q := QuadMesh.new()
	q.size = Vector2(w, h) * 2.0 + Vector2.ONE * 0.1
	back.mesh = q
	back.position = Vector3(0, 1.5, -0.012)
	back.material_override = margin
	back.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	m.add_child(back)
	return m


static func found() -> int:
	return LIST.keys().filter(func(k: String) -> bool: return G.looked.has("pr_" + k)).size()


## A small one, for the coat.
static func small(c: CanvasItem, sheet: Texture2D, r: Rect2, id: String, have: bool) -> void:
	var from: Rect2 = LIST[id][5]
	var k := minf(r.size.x / from.size.x, r.size.y / from.size.y)
	var s := from.size * k
	var to := Rect2(r.get_center() - s / 2, s)
	if have: c.draw_texture_rect_region(sheet, to, from)
	else:
		c.draw_rect(to, Color("2a2e31"))
		c.draw_rect(to, Color(1, 1, 1, 0.12), false, 1.0)


## Where one he hasn't found is. The street, and which end of it. The wall would be telling.
static func rough(id: String) -> String:
	var not_yet := PutUp.not_yet(id)
	if not_yet != "": return not_yet
	return _where(id) + PutUp.hours(id)


static func _where(id: String) -> String:
	var q: Array = LIST[id]
	if q[1] == "pudding":
		if Rect2(8, 24, 12, 10).has_point(Vector2(q[3], q[4])): return "Upstairs, at home. Don't tell Mom."
		var on := Streets.ROWS.values().filter(func(r: Array) -> bool: return (q[3] >= 0 and q[3] < 118 and r[0] in ["Maple Street", "Gravy Boulevard"]) or r[2].any(func(part: Array) -> bool: return q[3] >= part[0] and q[3] < part[1]))
		var street: Array = on.reduce(func(a: Array, b: Array) -> Array: return b if absf(b[1] + 2.0 - q[4]) < absf(a[1] + 2.0 - q[4]) else a)
		var part := "way out west" if q[3] < -60 else "west of my house" if q[3] < 0 else "not far from my house" if q[3] < 40 else "over by the library" if q[3] < 80 else "over by Circuit Barn" if q[3] < 122 else "right over on the east side" if q[3] >= 300 else "up on the north side" if q[4] < 14 else "downtown"
		return "%s %s, %s." % ["By" if id in BOARDS else "On", street[0], "way down south" if q[4] > 206 and absi(q[3]) < 60 else part]
	return {"basement": "Very close to the chair.", "up_town": "In Upper Pudding. The turn's just past Circuit Barn.", "bk_woods": "In the woods. There's a gap in the trees, by the library.", "farm": "On a farm.", "east": "Out on Route 9.", "mall": "In a mall with no shops.", "hill": "Up a hill.", "lake": "By a lake.", "fair": "At a fair.", "under": "Underneath.", "moon": "Somewhere with no weather.",
		"school": "At the high school. It's only open after dark.", "ws_stor": "In the storage units, across from the bowling.", "ws_cave": "Behind a waterfall.", "ws_meet": "Behind the beige door, at the mall."}[q[1]]


## He reads it, there on the wall. The first time, it's one more for the collection.
static func read(s: Story, id: String) -> void:
	var k := id.substr(3)
	var fresh := not G.looked.has(id)
	G.looked[id] = true
	Sound.play("item" if fresh else "tick", -6.0)
	await s.g.play(Page.new({"id": k}))
	if fresh:
		G.save()
		var n := found()
		if n == 1:
			s.g.ui.toast("Something to read", "It's in the coat (%s), under Paper." % Controls.key("bag"), UI.AMBER)
		elif n == LIST.size():
			s.g.ui.toast("Read everything", "All %d. The library's asked for it back." % n, UI.AMBER)


## One of them, as large as it'll go.
class Page extends Mini:
	var im: Texture2D

	func begin() -> void:
		im = Art.pic(o.id)

	func auto() -> void:
		end()

	func _input(e: InputEvent) -> void:
		if ended or t < 0.25:
			return
		if e.is_action_pressed("g_use") or e.is_action_pressed("g_back") or e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			get_viewport().set_input_as_handled()
			end()

	func _draw() -> void:
		var q: Array = Prints.LIST[o.id]
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.78))
		var tall := minf(size.y - 80.0, 700.0)
		var k := minf(tall / im.get_height(), 620.0 / im.get_width())
		var s := im.get_size() * k
		var x := size.x / 2 - 480.0
		var on := 1.0 - pow(1.0 - clampf(t * 4.0, 0.0, 1.0), 3.0)
		var r := Rect2(Vector2(x + (560.0 - s.x) / 2, size.y / 2 - s.y / 2 + (1.0 - on) * 60.0), s)
		draw_set_transform(r.get_center(), -0.012)
		var c := Rect2(-r.size / 2, r.size)
		draw_rect(c.grow(9).grow_individual(0, 0, 6, 8), Color(0, 0, 0, 0.5))
		draw_rect(c.grow(8), Color("e9e2cf"))
		draw_texture_rect(im, c, false)
		draw_set_transform(Vector2.ZERO)
		var at := Vector2(x + 612.0, size.y / 2 - 130.0)
		draw_multiline_string(Kit.bold, at, q[0], HORIZONTAL_ALIGNMENT_LEFT, 380, 30, 2, UI.AMBER)
		draw_multiline_string(Kit.hand, at + Vector2(0, 92), q[6], HORIZONTAL_ALIGNMENT_LEFT, 380, 27, -1, UI.TEXT)
		text(Vector2(at.x, size.y / 2 + 250.0), "%d of %d found" % [Prints.found(), Prints.LIST.size()], 21, UI.DIM)
		text(Vector2(at.x, size.y / 2 + 282.0), "%s puts it back" % Controls.key("use"), 21, UI.DIM)
